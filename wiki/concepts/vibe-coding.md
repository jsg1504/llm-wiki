---
title: Vibe Coding
type: concept
created: 2026-11-30
updated: 2026-11-30
sources: [2026-01-13-google-cloud-tech-gemini-cli-adk-agent]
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

## 영상이 붙이는 안전장치

| 장치 | 역할 | 근거 |
|---|---|---|
| 버전 관리 | 잘못됐을 때 특정 시점으로 되돌림 | [3:50](https://www.youtube.com/watch?v=YXOipluh87g&t=230s) |
| [[context-engineering]] | 작업 전에 지침을 줌 | [8:40](https://www.youtube.com/watch?v=YXOipluh87g&t=520s) |
| 코드 확인 | 추가된 도구가 제대로 들어갔는지 봄 | [11:21](https://www.youtube.com/watch?v=YXOipluh87g&t=681s) |
| [[agent-evaluation]] | 결과를 시험함 | [11:37](https://www.youtube.com/watch?v=YXOipluh87g&t=697s) |

## Related

- [[context-engineering]] — vibe coding의 이탈을 줄이는 사전 지침
- [[agent-evaluation]] — 만든 agent를 배포 전에 검사하는 방법

## Sources
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
