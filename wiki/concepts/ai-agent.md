---
title: AI Agent
type: concept
created: 2026-11-30
updated: 2026-11-30
sources: [2026-01-26-ibm-technology-agents-vs-llms, 2026-01-13-google-cloud-tech-gemini-cli-adk-agent]
tags: [ai-agent, llm, tool-use]
status: draft
---

# AI Agent

> 보통 LLM을 바탕으로 계획, 도구 사용, 자율성을 더해 여러 단계의 작업을 수행하는 시스템.

## Definition

[[2026-01-26-ibm-technology-agents-vs-llms|IBM 영상]]은 LLM과 agent를 이렇게 구분한다 ([1:07](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=67s), [1:40](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=100s)).

| | LLM | agent |
|---|---|---|
| 동작 | 물으면 한 번에 답함 | 계획·추론하며 여러 단계를 밟음 |
| 도구 | 외부 도구가 필요 없는 작업에 권함 ([2:08](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=128s)) | 웹 검색, 코드 실행, 도구 사용 |
| 자율성 | — | 스스로 수행 |
| 관계 | — | 보통 내부에서 LLM을 씀 |

## 언제 무엇을 쓰는가

단순함이 기본값이다. "정말 agent가 필요한가?"를 먼저 묻는다 ([7:28](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=448s)).

| LLM ([2:08](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=128s)) | agent ([2:41](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=161s), [3:14](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=194s)) |
|---|---|
| 단일 단계, 일회성 | 여러 단계의 추론 |
| 계획·외부 도구가 필요 없음 | 계획·의사결정, API·DB·외부 시스템 사용 |
| 속도가 중요함 | 단계와 순서를 시스템이 정해야 함 |

### 분야별 예시

| 분야 | LLM | agent | 근거 |
|---|---|---|---|
| 글·조사 | 블로그 글 작성 | 경쟁사 조사 → 데이터 정리 → 보고서 발송 | [3:52](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=232s) |
| 코드 | snippet 생성 | 디버깅 → 테스트 → GitHub 배포 | [3:52](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=232s), [4:25](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=265s) |
| 재무 예측 | 데이터의 추세 요약 | 데이터 수집 → 모델 실행 → 차트 → 이메일 | [4:58](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=298s), [5:32](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=332s) |
| 장애 대응 | 오류 코드의 뜻 설명 | 탐지 → 원인 파악 → 해결 → 알림(→ 보고서) | [6:20](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=380s), [6:53](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=413s) |

모두 가상의 예시이며 성능이나 비용을 비교한 데이터는 없다.

## 도구는 어떻게 연결하는가

[[2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Google Cloud 영상]]의 agent는 자체 MCP 서버에 정의된 도구를 `MCPToolset`으로 연결해 쓴다 ([10:18](https://www.youtube.com/watch?v=YXOipluh87g&t=618s)). MCP의 정의는 [[glossary]] 참조.

## 해석: LLM과 agent 사이

> 💭 Claude의 해석이며 영상의 주장이 아니다.

- **단계 수보다 순서의 결정권.** 여러 단계라도 순서가 고정되어 있으면 코드로 짠 workflow에서 LLM을 호출할 수 있다. 재무 예측 예시가 여기에 가까울 수 있다. 영상의 기준 중 "단계와 순서를 시스템이 정하는가"가 더 나은 판별 기준으로 보인다.
- **비용과 위험.** 장애 해결이나 배포를 맡기려면 권한과 승인, [[agent-evaluation]]이 필요한데 영상은 다루지 않는다.
- **비유의 한계.** 영상은 되묻는 바리스타를 agent에 비유한다 ([0:00](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=0s)). 되묻기는 위 정의의 계획·도구·자율성에 해당하지 않는다.

## Related

- [[agent-evaluation]] — agent가 올바른 도구를 골랐는지 채점
- [[context-engineering]] — agent에게 주는 지침
- [[vibe-coding]] — agent로 코드를 만드는 방식

## Sources

- [[wiki/sources/2026-01-26-ibm-technology-agents-vs-llms|AI Agents vs. LLMs (2026-01-26)]]
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
