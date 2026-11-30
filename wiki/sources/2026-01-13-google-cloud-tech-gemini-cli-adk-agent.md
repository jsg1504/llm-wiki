---
title: "Build an AI agent with Gemini CLI and Agent Development Kit"
type: source
created: 2026-11-30
updated: 2026-12-01
source_file: ../../raw/videos/2026-01-13-google-cloud-tech-gemini-cli-adk-agent.md
source_url: https://www.youtube.com/watch?v=YXOipluh87g
author: Google Cloud Tech
source_date: 2026-01-13
tags: [video, vibe-coding, context-engineering, agent-evaluation, mcp, adk, gemini-cli]
status: mature
---

# Build an AI agent with Gemini CLI and Agent Development Kit

> Gemini CLI로 웹사이트와 agent를 vibe coding하고, 버전 관리·context engineering·평가·CI를 붙여 Cloud Run에 배포하는 lab 안내 영상.

## Context

- Google Cloud Tech 채널, 15:18. 설명란의 발표자는 Debi Cabrera. 게시자 제공 영어 자막(`en-US`)을 근거로 했다.
- 자사 제품(Gemini CLI, ADK, Vertex AI, Cloud Run)의 홍보를 겸한다. 절차 시연이 중심이고 효과를 측정한 근거는 없다.
- 영상은 모든 단계를 보여주지 않으며 전체 과정은 lab에 있다고 밝힌다 ([1:01](https://www.youtube.com/watch?v=YXOipluh87g&t=61s)). 화면에만 나온 코드는 확인하지 않았다.

## Key Claims

1. **vibe coding에는 되돌릴 장치가 필요하다.** vibe coding을 의도를 바로 동작하는 앱으로 바꾸는 일로 소개한다 ([0:30](https://www.youtube.com/watch?v=YXOipluh87g&t=30s)). AI가 잘못 동작할 때 특정 시점으로 되돌리도록 버전 관리를 붙인다 ([3:50](https://www.youtube.com/watch?v=YXOipluh87g&t=230s)).
2. **`yolo` flag는 확인 없이 실행한다.** lab이나 비운영 환경에 적합하고, 그 밖에서는 주의해야 한다 ([2:06](https://www.youtube.com/watch?v=YXOipluh87g&t=126s)).
3. **MCP 서버는 agent가 외부 도구로 행동하게 하는 통로다.** 파일 관리, DB 조회, 이미지 생성 같은 작업이 가능해진다 ([4:21](https://www.youtube.com/watch?v=YXOipluh87g&t=261s)). 시연에서는 Gitea와 Imagen을 Gemini CLI에 연결하고 ([5:24](https://www.youtube.com/watch?v=YXOipluh87g&t=324s), [7:21](https://www.youtube.com/watch?v=YXOipluh87g&t=441s)), 만든 agent도 자체 MCP 서버의 도구를 쓴다 ([10:18](https://www.youtube.com/watch?v=YXOipluh87g&t=618s)).
4. **context engineering은 여러 수준에서 LLM에 지침을 주어 출력을 최적화하는 일이다.** system, 단기 메모리, 장기 메모리로 나눈다 ([8:40](https://www.youtube.com/watch?v=YXOipluh87g&t=520s), [9:12](https://www.youtube.com/watch?v=YXOipluh87g&t=552s)).
5. **설계 문서와 `GEMINI.md`의 역할이 다르다.** `agent_design.md`는 개발 전에 목표와 기술 구현을 명확히 하고 ([9:12](https://www.youtube.com/watch?v=YXOipluh87g&t=552s)), `GEMINI.md`는 CLI가 자동으로 로드하는 프로젝트 규칙이다 ([9:44](https://www.youtube.com/watch?v=YXOipluh87g&t=584s)).
6. **평가에서 가장 중요하게 보는 것은 올바른 도구의 사용이다.** `evalset.json`이 시험 사례를, `test_config.json`이 채점 방법을 정한다 ([11:37](https://www.youtube.com/watch?v=YXOipluh87g&t=697s), [12:10](https://www.youtube.com/watch?v=YXOipluh87g&t=730s)).
7. **평가를 CI에 넣는다.** 수동 `adk eval`을 pytest로 옮기고 ([12:41](https://www.youtube.com/watch?v=YXOipluh87g&t=761s)), 통과하면 container를 빌드해 Artifact Registry에 저장한다 ([13:11](https://www.youtube.com/watch?v=YXOipluh87g&t=791s)). 이후 Cloud Run에 배포한다 ([13:49](https://www.youtube.com/watch?v=YXOipluh87g&t=829s)).

## Notable Quotes

> "Vibe coding is all fun and games until the vibes are off." ([8:40](https://www.youtube.com/watch?v=YXOipluh87g&t=520s))

## Connections

- [[2026-02-24-google-cloud-tech-live-getting-started-antigravity]] — 같은 조직의 후속 영상, 편집기에서 agent 관리로
- [[2026-02-19-ibm-technology-architect-secure-agents]] — 결과의 측정을 강조하는 평가
- [[2026-02-17-y-combinator-inside-claude-code-boris-cherny]] — 지침 파일을 최소로 두는 관점
- [[2026-01-31-ibm-technology-what-is-vibe-coding]] — 버전 관리를 함께 권하는 vibe coding 설명
- [[agentic-engineering]] — 사전 설계에 대한 강조점의 비교
- [[closing-the-loop]] — 판정(평가)과 반복 수정의 비교
- [[ai-agent]] — 자체 MCP 서버의 도구를 쓰는 agent의 예
- [[vibe-coding]] — 정의, 시연, 되돌릴 장치
- [[context-engineering]] — 세 수준의 지침
- [[agent-evaluation]] — 도구 선택 검사와 CI
- [[glossary]] — MCP, ADK, Gemini CLI

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- 영상은 `GEMINI.md`를 "항상 따르는" guardrail이라 하지만, 이는 지시일 뿐 강제 장치가 아니다. 실제로 막는 것은 평가와 CI 쪽에 가깝다.
- 평가 시험 파일도 Gemini CLI가 작성한다. 만든 쪽이 시험도 쓰는 구조의 한계는 영상에서 다루지 않는다.

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=YXOipluh87g)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-01-13-google-cloud-tech-gemini-cli-adk-agent.md)
