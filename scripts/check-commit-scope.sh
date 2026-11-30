#!/usr/bin/env bash
# check-commit-scope.sh
# 기능 커밋과 콘텐츠 커밋의 분리를 검사한다 (CLAUDE.md §10). .githooks/의 hook들이 함께 쓴다.
#
#   규칙 A: 한 커밋에 기능 파일과 콘텐츠 파일(wiki/, raw/)을 섞지 않는다. merge·최초 커밋은 예외.
#   규칙 B: pure에는 템플릿 외의 콘텐츠를 넣지 않는다.
#   규칙 C: agentic에 pure를 merge하지 않는다 (콘텐츠 삭제 커밋이 함께 적용된다).
#
# 사용: check-commit-scope.sh pre-commit | pre-merge-commit | pre-push <remote>
# 경로는 -z로 읽는다 (한글 파일명이 따옴표로 감싸이는 것을 피함). macOS bash 3.2 호환.

set -euo pipefail

TEMPLATE_BRANCH="pure"
CONTENT_BRANCH="agentic"
FAILED=0

reject() {
  echo "⛔ $1" >&2
  FAILED=1
}

kind_of() {
  case "$1" in
    wiki/*|raw/*) echo content ;;
    .claude/*|.githooks/*|scripts/*|.obsidian/*|CLAUDE.md|README*|.gitignore) echo tooling ;;
    *) echo other ;;
  esac
}

is_template() {
  case "$1" in
    wiki/meta/index.md|wiki/meta/log.md|wiki/meta/glossary.md|wiki/meta/contradictions.md) return 0 ;;
    wiki/*/.gitkeep|raw/*/.gitkeep) return 0 ;;
    *) return 1 ;;
  esac
}

# stdin: NUL로 구분한 경로 / $1: 표시할 이름
rule_a() {
  local path tooling="" content=""
  while IFS= read -r -d '' path; do
    case "$(kind_of "$path")" in
      tooling) tooling="$path" ;;
      content) content="$path" ;;
    esac
  done
  if [ -n "$tooling" ] && [ -n "$content" ]; then
    reject "[규칙 A] $1: 기능과 콘텐츠가 섞였습니다 (예: $tooling + $content)"
    echo "   커밋을 나누세요. log.md 기록은 기능 커밋 다음의 별도 커밋입니다." >&2
  fi
}

rule_b() {
  local path
  while IFS= read -r -d '' path; do
    if [ "$(kind_of "$path")" = content ] && ! is_template "$path"; then
      reject "[규칙 B] $1: $TEMPLATE_BRANCH에는 템플릿 외의 콘텐츠를 넣을 수 없습니다 ($path)"
    fi
  done
}

# $1: 병합 전 커밋, $2: 병합되는 커밋, $3: 표시할 이름
rule_c() {
  local ref all rest
  for ref in "refs/heads/$TEMPLATE_BRANCH" "refs/remotes/origin/$TEMPLATE_BRANCH"; do
    git rev-parse -q --verify "$ref" >/dev/null || continue
    # 새로 들어오는 커밋 중 pure에도 있는 것이 하나라도 있으면 거부
    all=$(git rev-list --count "$2" "^$1")
    rest=$(git rev-list --count "$2" "^$1" "^$ref")
    if [ "$all" -ne "$rest" ]; then
      reject "[규칙 C] $3: $TEMPLATE_BRANCH를 $CONTENT_BRANCH에 merge할 수 없습니다. 기능 커밋만 cherry-pick하세요."
      return 0
    fi
  done
}

current_branch() { git symbolic-ref -q --short HEAD || true; }

check_merge_in_progress() {
  local sha
  [ "$(current_branch)" = "$CONTENT_BRANCH" ] || return 0
  # clean merge의 hook 시점에는 MERGE_HEAD가 없고 GITHEAD_<sha> 환경 변수만 있다.
  for sha in $(env | sed -n 's/^GITHEAD_\([0-9a-f]\{40,64\}\)=.*/\1/p'); do
    rule_c HEAD "$sha" "이번 merge"
  done
  if [ -f "$(git rev-parse --git-path MERGE_HEAD)" ]; then
    while IFS= read -r sha; do
      rule_c HEAD "$sha" "이번 merge"
    done < "$(git rev-parse --git-path MERGE_HEAD)"
  fi
}

check_staged() {
  if [ -f "$(git rev-parse --git-path MERGE_HEAD)" ]; then
    check_merge_in_progress
  elif git rev-parse -q --verify HEAD >/dev/null; then
    rule_a "staged 변경" < <(git diff --cached --name-only --no-renames -z)
  fi
  if [ "$(current_branch)" = "$TEMPLATE_BRANCH" ]; then
    rule_b "staged 변경" < <(git ls-files -z)
  fi
}

# stdin: pre-push 형식 (<local ref> <local oid> <remote ref> <remote oid>)
check_push() {
  local remote="$1" lref loid rref roid known c parents first p range
  while read -r lref loid rref roid; do
    case "$loid" in *[!0]*) ;; *) continue ;; esac            # 원격 branch 삭제
    case "$rref" in refs/heads/*) ;; *) continue ;; esac      # tag 등

    # 원격 커밋을 모르면(새 branch, fetch 안 됨) 원격 추적 branch를 기준으로 삼는다
    known=0
    case "$roid" in
      *[!0]*) if git cat-file -e "$roid^{commit}" 2>/dev/null; then known=1; fi ;;
    esac

    range=$(git rev-list --no-merges --min-parents=1 "$loid" --not "--remotes=$remote")
    for c in $range; do
      rule_a "$(git log -1 --format='%h %s' "$c")" \
        < <(git diff-tree --no-commit-id --name-only --no-renames -r -z "$c")
    done

    # 규칙 B·C는 다른 branch에 이미 push된 커밋이라도 이 branch에 들어오면 검사한다
    if [ "$known" = 1 ]; then set -- "$loid" "^$roid"; else set -- "$loid" --not "--remotes=$remote"; fi

    if [ "$rref" = "refs/heads/$TEMPLATE_BRANCH" ]; then
      rule_b "$TEMPLATE_BRANCH 최종 상태" < <(git ls-tree -r --name-only -z "$loid")
      # 추가했다가 지운 파일도 이력에 남으므로 커밋별로도 본다
      range=$(git rev-list --no-merges --min-parents=1 "$@")
      for c in $range; do
        rule_b "$(git log -1 --format='%h %s' "$c")" \
          < <(git diff-tree --no-commit-id --name-only --no-renames --diff-filter=d -r -z "$c")
      done
    fi

    if [ "$rref" = "refs/heads/$CONTENT_BRANCH" ]; then
      range=$(git rev-list --merges "$@")
      for c in $range; do
        parents=$(git rev-list --parents -n 1 "$c" | cut -d' ' -f2-)
        first=${parents%% *}
        for p in ${parents#* }; do
          rule_c "$first" "$p" "$(git log -1 --format='%h %s' "$c")"
        done
      done
    fi
  done
}

case "${1:-}" in
  pre-commit)       check_staged ;;
  pre-merge-commit) check_merge_in_progress
                    if [ "$(current_branch)" = "$TEMPLATE_BRANCH" ]; then
                      rule_b "이번 merge" < <(git ls-files -z)
                    fi ;;
  pre-push)         check_push "${2:-origin}" ;;
  *) echo "사용: $0 pre-commit | pre-merge-commit | pre-push <remote>" >&2; exit 64 ;;
esac

if [ "$FAILED" -ne 0 ]; then
  echo "   규칙: CLAUDE.md §10 (--no-verify로 우회하지 마세요)" >&2
  exit 1
fi
