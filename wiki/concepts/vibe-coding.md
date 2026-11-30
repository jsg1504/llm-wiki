---
title: Vibe Coding
type: concept
created: 2026-11-30
updated: 2026-11-30
sources: [2026-01-13-google-cloud-tech-gemini-cli-adk-agent, 2026-01-26-ibm-technology-agents-vs-llms]
tags: [vibe-coding, coding-agent]
status: draft
---

# Vibe Coding

> 자연어로 전한 의도를 AI가 바로 동작하는 앱으로 바꾸는 개발 방식. 되돌리고 검사할 장치가 함께 필요하다.

## Definition

[[2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Google Cloud 영상]]은 vibe coding을 "의도를 동작하는 애플리케이션으로 직접 바꾸는" 기술로 소개한다 ([0:30](https://www.youtube.com/watch?v=YXOipluh87g&t=30s)).

시연에서는 자연어 prompt로 `index.html`과 `styles.css`를 만들고 ([2:37](https://www.youtube.com/watch?v=YXOipluh87g&t=157s)), 저장소 생성과 commit ([5:56](https://www.youtube.com/watch?v=YXOipluh87g&t=356s)), issue 등록 ([6:15](https://www.youtube.com/watch?v=YXOipluh87g&t=375s))도 Gemini CLI에 맡긴다.

## Key Points

- **한 번에 되지 않는다.** 원하는 명령을 얻기까지 여러 번 prompt해야 할 수 있다 ([10:18](https://www.youtube.com/watch?v=YXOipluh87g&t=618s)).
- **범위를 넘을 수 있다.** LLM이 파일 하나 대신 세 개를 고칠 수 있어 guardrail이 필요하다 ([8:40](https://www.youtube.com/watch?v=YXOipluh87g&t=520s)).
- **자동 승인은 환경을 가린다.** 확인 없이 실행하는 `yolo` flag는 lab·비운영 환경에 적합하고, 그 밖에서는 주의해야 한다 ([2:06](https://www.youtube.com/watch?v=YXOipluh87g&t=126s)).

## 어디까지 LLM으로 충분한가

[[2026-01-26-ibm-technology-agents-vs-llms|IBM 영상]]은 특정 작업 하나를 하는 snippet 생성에는 LLM을 ([3:52](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=232s), [4:25](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=265s)), 디버깅·테스트·GitHub 배포에는 [[ai-agent]]를 권한다 ([4:25](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=265s)).

> 💭 Claude의 해석: 이 영상은 vibe coding을 언급하지 않는다. 다만 vibe coding의 범위를 코드 생성에서 배포까지 넓힐 때 agent가 필요해지는 지점으로 읽을 수 있다.

## Google Cloud 영상이 붙이는 안전장치

| 장치 | 역할 | 근거 |
|---|---|---|
| 버전 관리 | 잘못됐을 때 특정 시점으로 되돌림 | [3:50](https://www.youtube.com/watch?v=YXOipluh87g&t=230s) |
| [[context-engineering]] | 작업 전에 지침을 줌 | [8:40](https://www.youtube.com/watch?v=YXOipluh87g&t=520s) |
| 코드 확인 | 추가된 도구가 제대로 들어갔는지 봄 | [11:21](https://www.youtube.com/watch?v=YXOipluh87g&t=681s) |
| [[agent-evaluation]] | 결과를 시험함 | [11:37](https://www.youtube.com/watch?v=YXOipluh87g&t=697s) |

## Related

- [[ai-agent]] — LLM으로 충분한 작업과 agent가 필요한 작업의 구분
- [[context-engineering]] — vibe coding의 이탈을 줄이는 사전 지침
- [[agent-evaluation]] — 만든 agent를 배포 전에 검사하는 방법

## Sources
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
- [[wiki/sources/2026-01-26-ibm-technology-agents-vs-llms|AI Agents vs. LLMs (2026-01-26)]]
