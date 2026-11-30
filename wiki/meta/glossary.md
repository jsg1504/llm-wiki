---
title: Glossary
type: meta
created: 2026-04-28
updated: 2026-12-01
status: draft
---

# 📖 Glossary

> 이 위키 안에서 일관되게 쓰는 용어 정의. 너무 짧아서 자기 페이지를 가질 정도는 아닌 용어들의 모음. 어떤 용어가 자주 인용되기 시작하면 자기 페이지로 승격(`wiki/concepts/`).

## 위키 내부 용어

- **raw source** — `raw/` 아래의 원본 파일. 절대 수정 금지.
- **wiki page** — `wiki/` 아래의 LLM이 작성/유지하는 마크다운 파일. 5가지 type: entity, concept, topic, source, synthesis (+ meta).
- **wikilink** — `[[page-name]]` 형식의 위키 내부 참조.
- **stub** — frontmatter `status: stub`. 1~2 문장만 있는 미완성 페이지.
- **mature** — frontmatter `status: mature`. 다수 출처로 검증되어 안정적으로 인용 가능.
- **orphan** — 어떤 페이지로부터도 wikilink되지 않는 페이지. lint에서 식별.
- **hub** — inbound link가 많은 페이지. 위키의 "허브".
- **contradiction marker** — `> ⚠️ Contradiction:` blockquote. 페이지 간 모순을 명시할 때 사용.

## 작업 종류
- **ingest** — 새 raw source를 읽고 위키에 통합하는 작업.
- **query** — 위키에 질문하는 작업. 의미 있는 답변은 synthesis로 저장 가능.
- **lint** — 위키 건강 검진.
- **curate** — 위키를 더 좋게 정리하는 작업 (rename, merge, split 등).

## 도메인 용어

- **ADK (Agent Development Kit)** — agent 제작 도구. 영상에서는 MCP 도구 정의와 `adk eval` 평가에 쓴다 ([[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]], [10:18](https://www.youtube.com/watch?v=YXOipluh87g&t=618s), [11:37](https://www.youtube.com/watch?v=YXOipluh87g&t=697s)). [[agent-evaluation]] 참조.
- **CLI (Command Line Interface)** — 터미널에서 명령으로 쓰는 도구. 영상에서는 agent가 bash로 쓰는 도구 형태로 MCP와 비교한다 ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]], [1:22:19](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4939s), [1:22:49](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4969s)). [[ai-agent]] 참조.
- **Antigravity** — Google의 agent 개발 도구 ([[2026-02-24-google-cloud-tech-live-getting-started-antigravity]], [4:54](https://www.youtube.com/watch?v=9eesXjCHlOo&t=294s)). [[antigravity]] 참조.
- **artifact** — Antigravity에서 정보나 의도를 사용자에게 전하려고 agent가 만드는 것 ([[2026-02-24-google-cloud-tech-live-getting-started-antigravity]], [12:47](https://www.youtube.com/watch?v=9eesXjCHlOo&t=767s), [13:17](https://www.youtube.com/watch?v=9eesXjCHlOo&t=797s)). [[antigravity]] 참조.
- **Codex** — OpenAI의 coding agent. 발표자들은 도구와 extension, agent를 거쳐 teammate가 되었다고 본다 ([[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit]], [0:57](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=57s)). [[agentic-engineering]] 참조.
- **DevSecOps** — 개발과 운영을 통합한 흐름의 시작·중간·끝에 보안을 넣는 방식 ([[2026-02-19-ibm-technology-architect-secure-agents]], [3:21](https://www.youtube.com/watch?v=UMYtqHptYvA&t=201s)). [[agent-security]] 참조.
- **drift** — 영상에서는 모델이나 시스템 설정이 시간이 지나며 예상과 다르게 바뀌는 것을 가리킨다 ([[2026-02-19-ibm-technology-architect-secure-agents]], [12:38](https://www.youtube.com/watch?v=UMYtqHptYvA&t=758s)). [[agent-security]] 참조.
- **Gemini CLI** — Gemini 모델을 터미널에서 자연어로 쓰는 AI 도구 ([[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]], [1:35](https://www.youtube.com/watch?v=YXOipluh87g&t=95s)). [[vibe-coding]] 참조.
- **latent demand** — 사람들이 이미 하려는 일에 있는 수요. 그 일을 쉽게 만들라고 한다 ([[2026-02-17-y-combinator-inside-claude-code-boris-cherny]], [28:40](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1720s)). [[claude-code]] 참조.
- **levels of abstraction (추상화 수준)** — 영상에서는 기계어에서 assembly, 고급 언어, 라이브러리로 올라온 단계를 가리키며 AI 도구도 같은 변화로 본다 ([[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]], [54:32](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3272s)). [[software-engineering]] 참조.
- **LLM (Large Language Model)** — 질문 답변, 글 생성, 요약, 번역을 한 번에 처리하는 모델 ([[2026-01-26-ibm-technology-agents-vs-llms]], [1:07](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=67s)). agent와의 구분은 [[ai-agent]] 참조.
- **MCP (Model Context Protocol)** — MCP 서버를 통해 agent가 외부 도구·서비스와 상호작용하게 한다 ([[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]], [4:21](https://www.youtube.com/watch?v=YXOipluh87g&t=261s)).
- **MoltBook** — agent들이 글을 올리고 서로 대화하는 온라인 커뮤니티로 소개된다 ([[2026-02-21-y-combinator-agent-economy]], [0:00](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=0s), [1:32](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=92s)).
- **NHI (non-human identity)** — agent 같은 소프트웨어가 쓰는 신원. agent 하나가 여러 개를 쓸 수 있다 ([[2026-02-10-ibm-technology-securing-agents-zero-trust]], [4:39](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=279s)). [[agent-security]] 참조.
- **plan mode** — Claude Code에서 코딩하지 말고 계획하게 하는 방식 ([[2026-02-17-y-combinator-inside-claude-code-boris-cherny]], [25:12](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1512s)). [[claude-code]] 참조.
- **PRD (product requirements document)** — 영상에서는 Figma mock, Jira ticket과 함께 사람 engineer에게 의도를 전하는 산출물로 든다 ([[2026-02-02-y-combinator-cursor-for-product-managers]], [0:30](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=30s)). [[agentic-engineering]] 참조.
- **product discovery** — 영상은 따로 정의하지 않는다. 사용자와의 대화, 시장 이해, 피드백 종합으로 무엇을 만들지 정하는 과정을 설명하며 이 말을 쓴다 ([[2026-02-02-y-combinator-cursor-for-product-managers]], [0:00](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=0s), [0:30](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=30s)). [[agentic-engineering]] 참조.
- **prompt injection** — 영상은 direct prompt injection을, prompt를 보내 시스템의 context를 깨고 하지 말아야 할 일을 하게 하는 공격으로 설명한다 ([[2026-02-10-ibm-technology-securing-agents-zero-trust]], [6:37](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=397s), [7:07](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=427s)). [[agent-security]] 참조.
- **RBAC (roles-based access control)** — 역할을 주고 그에 따라 접근을 통제하는 방식. 발표자는 위험에 따른 접근 통제라는 뜻으로도 쓴다 ([[2026-02-19-ibm-technology-architect-secure-agents]], [5:39](https://www.youtube.com/watch?v=UMYtqHptYvA&t=339s)). [[agent-security]] 참조.
- **sandbox** — agent가 벗어난 행동을 해도 더 큰 피해를 내지 못하게 그 안에서 실행하는 환경 ([[2026-02-19-ibm-technology-architect-secure-agents]], [6:12](https://www.youtube.com/watch?v=UMYtqHptYvA&t=372s)). [[agent-security]] 참조.
- **scaffolding** — 영상에서는 성능을 올리려고 모델 주변에 만드는 코드, 곧 모델 자체가 아닌 코드를 가리킨다 ([[2026-02-17-y-combinator-inside-claude-code-boris-cherny]], [8:12](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=492s), [38:37](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2317s)). [[claude-code]] 참조.
- **`soul.md`** — OpenClaw에서 핵심 가치를 담는 파일. 제작자는 모델의 반응을 자연스럽게 하는 데 가치가 있다고 본다 ([[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]], [17:56](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1076s), [18:20](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1100s)). [[openclaw]] 참조.
- **spec-driven development** — coding agent가 따를 명확한 개요를 주고 원하는 결과를 하나씩 확인하는 방식 ([[2026-01-31-ibm-technology-what-is-vibe-coding]], [4:02](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=242s)). 쟁점은 [[agentic-engineering]] 참조.
- **subagent** — 영상에서는 주 agent가 prompt하는 재귀적인 Claude Code ([[2026-02-17-y-combinator-inside-claude-code-boris-cherny]], [23:25](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1405s)). [[ai-agent]] 참조.
- **swarm intelligence** — 영상은 따로 정의하지 않는다. 하나의 거대한 모델과 대비해, 싼 모델 여럿이 함께 문제를 푸는 모습을 상상하며 쓴다 ([[2026-02-21-y-combinator-agent-economy]], [15:36](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=936s), [16:40](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=1000s), [17:10](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=1030s)).
- **TDD (test-driven development)** — 구현 전에 테스트를 먼저 쓰는 방식. 영상은 테스트를 생성하게 하는 것도 포함한다 ([[2026-01-31-ibm-technology-what-is-vibe-coding]], [4:02](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=242s)). [[closing-the-loop]] 참조.
- **worktree** — 영상은 따로 정의하지 않는다. 병렬 작업에 이를 쓰지 않고 저장소 사본을 여러 개 두는 방식만 말한다 ([[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]], [18:20](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1100s), [19:54](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1194s)). [[agentic-engineering]] 참조.
- **zero trust** — 검증한 뒤 신뢰하고, 최소 권한을 필요할 때만 주며, 곳곳에서 통제하고, 침해를 가정하는 보안 원칙 ([[2026-02-10-ibm-technology-securing-agents-zero-trust]], [1:06](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=66s), [1:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=101s), [2:12](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=132s)). [[agent-security]] 참조.

---

이 글로사리는 시간이 지나며 늘어난다. 새 용어가 쓰이기 시작하면 추가.
