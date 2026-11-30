---
title: Agent Evaluation
type: concept
created: 2026-11-30
updated: 2026-11-30
sources: [2026-01-13-google-cloud-tech-gemini-cli-adk-agent, 2026-01-26-ibm-technology-agents-vs-llms]
tags: [agent-evaluation, testing, ci]
status: draft
---

# Agent Evaluation

> agent를 미리 정한 사례로 실행해 응답과 도구 사용을 채점하는 일. CI에 넣으면 배포 전 관문이 된다.

## Definition

[[2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Google Cloud 영상]]의 `adk eval`은 golden dataset과 합성 데이터로 agent를 실행해 올바르게 응답하는지 본다 ([11:37](https://www.youtube.com/watch?v=YXOipluh87g&t=697s)).

| 파일 | 역할 | 근거 |
|---|---|---|
| `evalset.json` | 시험 사례 정의 | [11:37](https://www.youtube.com/watch?v=YXOipluh87g&t=697s) |
| `test_config.json` | 성능을 채점하는 방법 | [12:10](https://www.youtube.com/watch?v=YXOipluh87g&t=730s) |

## Key Points

- **도구 선택이 핵심이다.** 영상은 올바른 도구를 쓰는지 확인하는 것을 "most importantly"라고 강조한다 ([12:10](https://www.youtube.com/watch?v=YXOipluh87g&t=730s)).
- **수동에서 자동으로 옮긴다.** `adk eval`은 수동 확인에 좋고, CI에는 pytest로 자동화한다. 둘은 같은 `AgentEvaluator` 라이브러리를 쓴다 ([12:41](https://www.youtube.com/watch?v=YXOipluh87g&t=761s)).
- **통과해야 빌드한다.** Cloud Build가 pytest를 실행하고, 통과하면 container를 빌드해 Artifact Registry에 저장한다 ([13:11](https://www.youtube.com/watch?v=YXOipluh87g&t=791s)).

## 해석: 왜 도구 선택을 채점하는가

> 💭 Claude의 해석이며 영상들의 주장이 아니다.

[[2026-01-26-ibm-technology-agents-vs-llms|IBM 영상]]은 [[ai-agent]]를 어떤 단계를 어떤 순서로 밟을지 스스로 정해야 할 때 쓰라고 한다 ([3:14](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=194s)). 경로를 시스템이 정한다면 최종 답만으로는 과정의 잘못을 놓칠 수 있다. 위의 도구 선택 검사는 그 과정을 보는 방법으로 읽을 수 있다.

## 해석: 누가 시험을 쓰는가

> 💭 Claude의 해석이며 영상의 주장이 아니다.

시연에서는 Gemini CLI가 시험 파일을 작성한다 ([12:41](https://www.youtube.com/watch?v=YXOipluh87g&t=761s)). 만든 쪽이 시험도 쓰면 같은 오해가 양쪽에 들어갈 수 있다. 영상은 이 한계를 다루지 않는다.

## Related

- [[ai-agent]] — 평가 대상의 정의와 선택 기준
- [[vibe-coding]] — 평가가 필요한 개발 방식
- [[context-engineering]] — 평가 전에 주는 지침

## Sources
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
- [[wiki/sources/2026-01-26-ibm-technology-agents-vs-llms|AI Agents vs. LLMs (2026-01-26)]]
