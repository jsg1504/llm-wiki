---
title: Claude Code
type: entity
subtype: product
created: 2026-11-30
updated: 2026-11-30
sources: [2026-02-17-y-combinator-inside-claude-code-boris-cherny]
tags: [claude-code, coding-agent, anthropic]
status: draft
---

# Claude Code

> Anthropic의 coding agent 제품. terminal에서 시작했고, 미래의 모델에 맞춰 만들며 주변 장치를 계속 덜어내는 것을 원칙으로 든다.

> **이해관계:** 이 페이지는 제작자 Boris Cherny의 인터뷰 하나에 기댄다 ([[2026-02-17-y-combinator-inside-claude-code-boris-cherny]]). 페이지를 쓴 Claude도 Anthropic이 만든 모델이며 Claude Code에서 실행됐다. transcript에 없는 제품 지식은 더하지 않았다.

## Background

- API를 이해하려고 만든 terminal chat 앱에서 시작했다 ([3:39](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=219s)). terminal은 UI를 만들 필요가 없어 고른 것이다 ([4:09](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=249s)).
- 처음 준 도구는 bash다 ([4:40](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=280s)). 초기에는 git과 bash 명령의 자동화, Kubernetes 운영에 썼고, 코딩의 첫 용도는 unit test였다고 본다 ([7:09](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=429s), [7:40](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=460s)).
- web, desktop, mobile, Slack, GitHub, IDE extension에서도 쓴다 ([30:08](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1808s), [30:38](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1838s)).

## 구성

| 요소 | 설명 | 근거 |
|---|---|---|
| CLAUDE.md | 사용자가 모델에 읽히던 markdown 파일에서 나왔다 | [7:40](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=460s) |
| plan mode | 코딩하지 말라는 한 문장을 prompt에 더한다. 스스로 들어가기도 한다 | [25:12](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1512s) |
| subagent | 재귀적인 Claude Code이며 주 agent가 prompt한다 | [23:25](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1405s) |
| 출력의 상세함 | 파일 읽기와 검색을 요약했다가 불만을 듣고 verbose mode를 더했다 | [12:33](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=753s), [13:04](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=784s) |

## 만드는 원칙

- **미래의 모델에 맞춘다.** 지금이 아니라 6개월 뒤의 모델을 겨냥한다 ([2:15](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=135s), [37:36](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2256s)).
- **scaffolding을 오래갈 것으로 보지 않는다.** 얻은 이득은 다음 모델이 지운다고 본다 ([8:12](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=492s), [38:37](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2317s)). 코드는 계속 다시 쓴다 ([39:07](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2347s)).
- **latent demand를 따른다.** 사용자가 이미 하려는 일 ([28:40](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1720s))과 모델이 하려는 일 ([31:29](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1889s))을 쉽게 만든다.
- **많이 시험한다.** 시제품 20개를 연달아 만들어 고른다 ([37:06](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2226s)).

## 제작자의 사용법

- 개인 CLAUDE.md는 두 줄이다 ([9:01](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=541s)). 팀 지침은 codebase에 둔다 ([9:31](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=571s)). [[context-engineering]] 참조.
- session의 약 80%를 plan mode로 시작해 여러 개를 함께 돌린다 ([26:45](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1605s)). [[agentic-engineering]] 참조.
- 조사의 난도에 따라 subagent 수를 정한다 ([24:21](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1461s)). [[ai-agent]] 참조.

## 해석: 읽을 때 주의할 점

> 💭 Claude의 해석이며 영상의 주장이 아니다.

- **자체 집계다.** engineer당 생산성이 150% 늘었다는 수치는 ([41:02](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2462s)) PR 수를 기준으로 한 사내 집계다 ([40:31](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2431s)). 결함과 유지보수 비용은 나오지 않는다.
- **scaffolding과 통제 장치는 다르다.** 능력을 보태는 장치는 사라질 수 있어도 권한과 검증은 남을 수 있다. [[agent-security]] 참조.
- **plan mode의 수명은 전망이다.** 이후의 영상에서 확인한다.

## Related

- [[context-engineering]] — CLAUDE.md와 최소한의 지침
- [[agentic-engineering]] — plan mode와 spec
- [[ai-agent]] — subagent와 분리된 context
- [[closing-the-loop]] — agent에게 검증 도구를 주기
- [[software-engineering]] — 제작자의 전망
- [[agent-security]] — Cowork의 보호 장치

## Sources

- [[wiki/sources/2026-02-17-y-combinator-inside-claude-code-boris-cherny|Inside Claude Code With Its Creator Boris Cherny (2026-02-17)]]
