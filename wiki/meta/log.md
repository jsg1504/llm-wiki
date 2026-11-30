# Wiki Log

> 이 위키에서 일어난 모든 작업의 시간순 기록. **append-only**: 절대 과거 항목을 수정하지 않는다. 각 항목은 `## [YYYY-MM-DD HH:MM] <op> | <title>` 형식이며, grep으로 빠르게 훑을 수 있다.

빠른 조회:
```bash
# 최근 5건
grep "^## \[" wiki/meta/log.md | tail -5

# 특정 날짜 이후
grep "^## \[2026-04" wiki/meta/log.md

# ingest 작업만
grep "^## \[.*\] ingest" wiki/meta/log.md
```

`<op>` ∈ {`ingest`, `query`, `lint`, `curate`, `manual`}

---

## [2026-04-28 00:00] manual | wiki bootstrap
- created: 프로젝트 스캐폴딩
- notes: CLAUDE.md, 4개 스킬 (source-ingest, wiki-page, wiki-link, wiki-lint), 3개 에이전트 (librarian, editor, linker), 4개 슬래시 커맨드 (/ingest, /lint, /wiki-status, /save-as-synthesis), 4개 hook (protect-raw, validate-frontmatter, session-start, log-tracker), 초기 meta 페이지(index, glossary).
- next: 첫 source를 raw/에 두고 /ingest로 시작.

## [2026-11-25 23:42] manual | pure 브랜치: 콘텐츠 초기화
- touched: [[index]], [[glossary]], [[log]]
- notes: agentic(2b67522)에서 분기. raw/ 소스와 wiki/ 콘텐츠 페이지·lint 리포트를 모두 제거하고, index·glossary는 bootstrap 템플릿으로 복원(index 사용 팁에 /query 추가). 도구(.claude/, CLAUDE.md, README, scripts, Obsidian 설정)는 agentic 최신 상태 유지. 이전 로그와 콘텐츠는 agentic 브랜치 이력에 보존됨.
- next: 첫 source를 raw/에 두고 /ingest로 시작.

## [2026-11-30 23:10] manual | agentic의 도구 변경을 pure로 이식
- touched: [[contradictions]], [[index]], [[log]], CLAUDE.md, .claude/hooks/session-start.sh, .claude/hooks/validate-frontmatter.sh, .claude/commands/wiki-status.md
- notes: agentic 1ab4fd1(모순 집계를 contradictions.md 기준으로), 435fee7(frontmatter 검사를 wiki/로 한정), 425d531 중 CLAUDE.md §1.3 frontmatter 예외만 가져옴. contradictions는 빈 템플릿으로 생성. 콘텐츠는 가져오지 않음.

## [2026-11-30 23:16] manual | 커밋 범위 규칙을 git hook으로 강제
- touched: [[log]], CLAUDE.md (§9·§10), README.md, .githooks/{pre-commit,pre-merge-commit,pre-push}, scripts/check-commit-scope.sh, scripts/bootstrap.sh
- notes: 기능·콘텐츠 혼합 커밋, pure의 콘텐츠, agentic으로의 pure merge를 거부. log.md 기록은 기능 커밋 다음의 별도 커밋으로 변경.

## [2026-11-30 23:26] manual | 영상 transcript 수집 도구 추가
- touched: [[log]], CLAUDE.md (§1.1), .claude/skills/source-ingest/SKILL.md (§1.1), .gitignore, scripts/fetch-video.py
- notes: pure 5d6cc66을 cherry-pick. fetch-video.py로 raw/videos/에 새 transcript 추가만 허용(덮어쓰기·수정·삭제는 계속 금지). repo가 public이므로 raw/videos/는 git에서 제외.

## [2026-11-30 23:28] ingest | Build an AI agent with Gemini CLI and Agent Development Kit
- source: [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]]
- created: [[vibe-coding]], [[context-engineering]], [[agent-evaluation]]
- updated: [[index]], [[glossary]] (MCP, ADK, Gemini CLI), 2026_ai_agent_videos_monthly.md (1/232)
- contradictions: 없음 (첫 소스)
- notes: 과거→현재 순서의 첫 영상. MCP·Gemini CLI·ADK의 독립 페이지와 topic은 근거가 쌓일 때까지 보류. Claude의 해석은 concept 본문에서 영상의 주장과 분리해 표시.

## [2026-11-30 23:30] ingest | AI Agents vs. LLMs: Choosing the Right Tool for AI Tasks
- source: [[2026-01-26-ibm-technology-agents-vs-llms]]
- created: [[ai-agent]]
- updated: [[vibe-coding]], [[agent-evaluation]], [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]] (Connections), [[index]], [[glossary]] (LLM), 2026_ai_agent_videos_monthly.md (2/232)
- contradictions: 없음 (첫 영상의 agent 제작 안내와 이 영상의 필요 여부 질문은 서로 다른 질문)
- notes: Claude의 비판 3개(중간 선택지 부재, 비용·위험 누락, 비유의 불일치)를 해석으로 표시해 남김. workflow 독립 페이지는 다루는 소스가 나올 때까지 보류.

## [2026-11-30 23:34] ingest | The creator of OpenClaw: "I ship code I don't read"
- source: [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]
- created: [[closing-the-loop]], [[agentic-engineering]], [[openclaw]]
- updated: [[ai-agent]], [[vibe-coding]], [[context-engineering]] (지난 ingest의 역링크 포함), [[agent-evaluation]], [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]]·[[2026-01-26-ibm-technology-agents-vs-llms]] (Connections), [[index]], [[glossary]] (CLI), 2026_ai_agent_videos_monthly.md (3/232)
- contradictions: 없음. CLI 대 MCP는 첫 영상이 둘을 비교하지 않으므로 열린 쟁점으로, CI 위치와 사전 설계는 차이로 기록.
- notes: 자동 자막. 광고 속 주장은 제외. 조직 전망은 근거 데이터가 없어 source 페이지에만 기록. Peter Steinberger·Codex·Claude Code 독립 페이지는 보류.

## [2026-11-30 23:36] ingest | What Is Vibe Coding? Building Software with Agentic AI
- source: [[2026-01-31-ibm-technology-what-is-vibe-coding]]
- created: 없음 (source 페이지만)
- updated: [[vibe-coding]], [[agentic-engineering]], [[agent-evaluation]], [[closing-the-loop]], [[ai-agent]], [[openclaw]], [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]]·[[2026-01-26-ibm-technology-agents-vs-llms]]·[[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]] (Connections), [[index]], [[glossary]] (TDD, spec-driven development), 2026_ai_agent_videos_monthly.md (4/232)
- contradictions: 없음. 사전 설계(spec)는 동시에 성립하므로 [[agentic-engineering]]에 열린 쟁점으로 기록.
- notes: 게시자 제공 자막에도 오인식이 있어 앞으로 manual 자막도 대조. "React framework"는 원문대로 두고 확인 필요로 표시. spec-driven-development 독립 페이지는 전용 영상(02-28)까지 보류.

## [2026-11-30 23:41] ingest | Cursor for Product Managers
- source: [[2026-02-02-y-combinator-cursor-for-product-managers]]
- created: 없음 (source 페이지만)
- updated: [[agentic-engineering]], [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]] (Connections), [[index]], [[glossary]] (PRD, product discovery), 2026_ai_agent_videos_monthly.md (5/232)
- contradictions: 없음. 사전 설계 쟁점과 층위가 달라 앞 단계로 기록.
- notes: 자동 자막. "Cloud Code"는 원문대로 두고 확인 필요로 표시. YC가 창업자를 찾는 제안이며 사례나 측정값은 없음. product discovery·Cursor·Y Combinator 독립 페이지는 보류.

## [2026-11-30 23:45] ingest | The third golden age of software engineering
- source: [[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]]
- created: [[software-engineering]]
- updated: [[agentic-engineering]], [[vibe-coding]], [[ai-agent]], [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]·[[2026-01-31-ibm-technology-what-is-vibe-coding]]·[[2026-02-02-y-combinator-cursor-for-product-managers]] (Connections), [[index]], [[glossary]] (levels of abstraction), 2026_ai_agent_videos_monthly.md (6/232)
- contradictions: 등록 없음. Amodei의 전망은 진행자가 전한 말뿐이므로 [[software-engineering]]에 열린 쟁점으로 기록.
- notes: 자동 자막. 광고 속 주장은 제외. 게스트가 IBM 소속이라 IBM Technology 영상들과 완전히 독립된 출처로 세지 않음. Grady Booch·multi-agent·Cursor·Claude 독립 페이지는 보류.

## [2026-11-30 23:49] ingest | OpenClaw Creator: Why 80% Of Apps Will Disappear
- source: [[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]]
- created: [[peter-steinberger]]
- updated: [[openclaw]], [[ai-agent]], [[agentic-engineering]], [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]] (Connections), [[index]], [[glossary]] (soul.md, worktree), 2026_ai_agent_videos_monthly.md (7/232)
- contradictions: 등록 없음. 음성 답변의 시간이 01-28과 어긋나지만 어림한 회상으로 보여 source 페이지와 [[peter-steinberger]]에 기록.
- notes: 자동 자막. 01-28과 같은 사람의 말이므로 독립된 확인으로 세지 않음. 광고는 제외. Codex·Claude Code·MCP·multi-agent 독립 페이지는 보류. 초반 경력은 08-10 영상에서 보강.

## [2026-11-30 23:51] ingest | Securing AI Agents with Zero Trust
- source: [[2026-02-10-ibm-technology-securing-agents-zero-trust]]
- created: [[agent-security]]
- updated: [[openclaw]], [[ai-agent]], [[vibe-coding]], [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]·[[2026-01-31-ibm-technology-what-is-vibe-coding]]·[[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]] (Connections), [[index]], [[glossary]] (NHI, prompt injection, zero trust), 2026_ai_agent_videos_monthly.md (8/232)
- contradictions: 없음. OpenClaw의 공개 Discord 연결은 권고와 어긋나는 행동이지 반대 주장이 아님.
- notes: 게시자 제공 자막. 위협과 방어의 짝은 위키에서 정리한 것이며 OpenClaw 대입은 해석으로 표시. zero trust·NHI·prompt injection·sandbox 독립 페이지는 이후 IBM 보안 영상까지 보류.

## [2026-11-30 23:54] ingest | Inside Claude Code With Its Creator Boris Cherny
- source: [[2026-02-17-y-combinator-inside-claude-code-boris-cherny]]
- created: [[claude-code]]
- updated: [[context-engineering]], [[agentic-engineering]], [[ai-agent]], [[closing-the-loop]], [[software-engineering]], [[agent-security]], [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]]·[[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]·[[2026-02-02-y-combinator-cursor-for-product-managers]]·[[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]]·[[2026-02-10-ibm-technology-securing-agents-zero-trust]] (Connections), [[index]], [[glossary]] (latent demand, plan mode, scaffolding, subagent), 2026_ai_agent_videos_monthly.md (9/232)
- contradictions: 등록 없음. 직함의 전망과 plugins 사례는 [[software-engineering]]과 [[agentic-engineering]]의 열린 쟁점에 기록.
- notes: 자동 자막. 제작자와 정리한 Claude의 이해관계를 명시. 사내 자체 집계 수치는 source 페이지와 [[claude-code]]의 주의점에만 기록. Boris Cherny·Anthropic·Cowork·subagent·MCP 독립 페이지는 보류.

## [2026-11-30 23:57] ingest | Guide to Architect Secure AI Agents
- source: [[2026-02-19-ibm-technology-architect-secure-agents]]
- created: 없음 (source 페이지만)
- updated: [[agent-security]], [[agent-evaluation]], [[ai-agent]], [[openclaw]], [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]]·[[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]·[[2026-02-10-ibm-technology-securing-agents-zero-trust]] (Connections), [[index]], [[glossary]] (DevSecOps, drift, RBAC, sandbox), 2026_ai_agent_videos_monthly.md (10/232)
- contradictions: 없음. 평가의 강조점 차이는 [[agent-evaluation]]에 기록.
- notes: 02-10과 발표자·조직이 같아 독립된 확인으로 세지 않음. IBM과 Anthropic의 guide를 소개하는 영상이라 Claude의 이해관계도 명시. sandbox·NHI·IAM·MCP 독립 페이지는 보류.

## [2026-12-01 00:00] ingest | The AI Agent Economy Is Here
- source: [[2026-02-21-y-combinator-agent-economy]]
- created: 없음 (source 페이지만)
- updated: [[ai-agent]], [[agent-security]], [[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]]·[[2026-02-17-y-combinator-inside-claude-code-boris-cherny]]·[[2026-02-10-ibm-technology-securing-agents-zero-trust]] (Connections), [[index]], [[glossary]] (MoltBook, swarm intelligence), 2026_ai_agent_videos_monthly.md (11/232)
- contradictions: 없음. 사람의 도구와 agent용 도구는 [[ai-agent]]에 강조점의 차이로 기록.
- notes: 자동 자막. YC 회사의 사례가 중심이라 이해관계를 명시. swarm과 AGI 전망은 source 페이지에만 기록. "Netlify"·"LLM.text"는 원문대로 두고 확인 필요로 표시. agent economy·agent experience·MoltBook·swarm intelligence 독립 페이지는 보류.

## [2026-12-01 00:02] ingest | OpenAI: How AI is reshaping the craft of building software
- source: [[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit]]
- created: 없음 (source 페이지만)
- updated: [[agentic-engineering]], [[closing-the-loop]], [[agent-evaluation]], [[software-engineering]], [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]·[[2026-02-02-y-combinator-cursor-for-product-managers]]·[[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]]·[[2026-02-17-y-combinator-inside-claude-code-boris-cherny]] (Connections), [[index]], [[glossary]] (Codex), 2026_ai_agent_videos_monthly.md (12/232)
- contradictions: 등록 없음. 코드 읽기와 역할, 변화의 속도는 시점과 대상이 달라 동시에 성립.
- notes: 자동 자막. 화자가 분명하지 않은 발언은 발표자로 표기. OpenAI와 정리한 Claude의 이해관계를 명시. 측정되지 않은 수치는 쓰지 않음. Codex 독립 페이지는 09-09 전용 영상까지 보류.

## [2026-12-01 00:05] ingest | Google Cloud Live: Getting started with Antigravity
- source: [[2026-02-24-google-cloud-tech-live-getting-started-antigravity]]
- created: [[antigravity]]
- updated: [[agentic-engineering]], [[closing-the-loop]], [[agent-security]], [[ai-agent]], [[software-engineering]], [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]]·[[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]·[[2026-02-17-y-combinator-inside-claude-code-boris-cherny]]·[[2026-02-19-ibm-technology-architect-secure-agents]]·[[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit]] (Connections), [[index]], [[glossary]] (Antigravity, artifact), 2026_ai_agent_videos_monthly.md (13/232)
- contradictions: 등록 없음. browser loop의 평가는 강조점의 차이로, 파일 접근의 설명은 확인할 점으로 기록.
- notes: 게시자 제공 자막이지만 화자 이름이 몇 곳에서 뒤바뀐 것으로 보여 제작진으로 표기. Google과 정리한 Claude의 이해관계를 명시. Computer Use·Gemini·Agent Manager·sandbox 독립 페이지는 보류.
