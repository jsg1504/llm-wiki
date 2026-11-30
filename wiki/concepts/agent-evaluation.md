---
title: Agent Evaluation
type: concept
created: 2026-11-30
updated: 2026-12-01
sources: [2026-01-13-google-cloud-tech-gemini-cli-adk-agent, 2026-01-26-ibm-technology-agents-vs-llms, 2026-01-28-pragmatic-engineer-openclaw-creator-ship-code, 2026-01-31-ibm-technology-what-is-vibe-coding, 2026-02-19-ibm-technology-architect-secure-agents, 2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit]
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

## 관문을 어디에 두는가

| | Google Cloud 영상 | Peter Steinberger ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]) |
|---|---|---|
| 장소 | Cloud Build | local |
| 검사 | pytest로 agent 평가 ([12:41](https://www.youtube.com/watch?v=YXOipluh87g&t=761s)) | lint, build, check, 전체 테스트 ([1:39:09](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5949s)) |
| 통과하면 | container 빌드 ([13:11](https://www.youtube.com/watch?v=YXOipluh87g&t=791s)) | merge ([1:39:09](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5949s)) |

둘 다 테스트를 관문으로 쓰고 장소가 다르다. Peter Steinberger는 원격 CI를 기다리는 시간을 피하려 하며, main이 가끔 어긋나는 것을 감수한다 ([1:38:38](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5918s), [1:39:09](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5949s)). 검사 대상도 달라서, 앞은 **agent의 행동**이고 뒤는 **agent가 만든 코드**다.

## 결과를 먼저 재기

[[2026-02-19-ibm-technology-architect-secure-agents|IBM 안전한 agent 설계 영상]]은 agent에서 일어나는 변화로 결정론에서 확률로의 이동 ([1:22](https://www.youtube.com/watch?v=UMYtqHptYvA&t=82s))과 code first에서 evaluation first로의 이동을 나란히 든다 ([1:54](https://www.youtube.com/watch?v=UMYtqHptYvA&t=114s)). 구현의 세부보다 결과가 목표에 가까워지는지를 잰다 ([2:26](https://www.youtube.com/watch?v=UMYtqHptYvA&t=146s)). Google Cloud 영상은 올바른 도구의 선택을 가장 중요하게 강조하므로 ([12:10](https://www.youtube.com/watch?v=YXOipluh87g&t=730s)) **강조점이 다르다.**

> 💭 Claude의 해석: 둘 다 필요하다. 맞는 결과가 허용되지 않은 경로로 나올 수 있고, 올바른 도구를 써도 결과가 틀릴 수 있다. 확률적이라면 같은 사례를 여러 번 실행할 필요도 있어 보이지만 영상은 횟수를 말하지 않는다. [[agent-security]] 참조.

## 해석: 판정과 반복 수정

> 💭 Claude의 해석이며 영상들의 주장이 아니다.

평가는 통과 여부를 **판정**하고, [[closing-the-loop]]는 결과를 보고 **스스로 고치게** 한다. 차이는 검증의 강도가 아니라 쓰임이다.

## 해석: 왜 도구 선택을 채점하는가

> 💭 Claude의 해석이며 영상들의 주장이 아니다.

[[2026-01-26-ibm-technology-agents-vs-llms|IBM 영상]]은 [[ai-agent]]를 어떤 단계를 어떤 순서로 밟을지 스스로 정해야 할 때 쓰라고 한다 ([3:14](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=194s)). 경로를 시스템이 정한다면 최종 답만으로는 과정의 잘못을 놓칠 수 있다. 위의 도구 선택 검사는 그 과정을 보는 방법으로 읽을 수 있다.

## 해석: 누가 시험을 쓰는가

> 💭 Claude의 해석이며 영상의 주장이 아니다.

시연에서는 Gemini CLI가 시험 파일을 작성한다 ([12:41](https://www.youtube.com/watch?v=YXOipluh87g&t=761s)). 만든 쪽이 시험도 쓰면 같은 오해가 양쪽에 들어갈 수 있다. 영상은 이 한계를 다루지 않는다.

[[2026-01-31-ibm-technology-what-is-vibe-coding|IBM vibe coding 영상]]은 만든 agent와 **다른 agent**에게 바깥의 관점으로 코드를 보게 할 수 있다고 한다 ([5:48](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=348s)). 이는 코드 검토이며 시험 작성을 분리하라는 말은 아니다. 같은 모델이나 맥락을 쓰면 같은 실수를 놓칠 수 있어, 얼마나 독립적인지가 남은 질문이다.

[[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI Codex 팀 대담]]의 밤샘 QA에서도 Codex가 시험을 맡는다 ([9:20](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=560s)). 시험 기준을 누가 쓰는지 나오지 않아 독립성은 알 수 없다.

## Related

- [[agent-security]] — 허용된 경로와 권한의 통제
- [[closing-the-loop]] — 결과를 보고 스스로 고치는 반복
- [[ai-agent]] — 평가 대상의 정의와 선택 기준
- [[vibe-coding]] — 평가가 필요한 개발 방식
- [[context-engineering]] — 평가 전에 주는 지침

## Sources
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
- [[wiki/sources/2026-01-26-ibm-technology-agents-vs-llms|AI Agents vs. LLMs (2026-01-26)]]
- [[wiki/sources/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code|The creator of OpenClaw (2026-01-28)]]
- [[wiki/sources/2026-01-31-ibm-technology-what-is-vibe-coding|What Is Vibe Coding? (2026-01-31)]]
- [[wiki/sources/2026-02-19-ibm-technology-architect-secure-agents|Guide to Architect Secure AI Agents (2026-02-19)]]
- [[wiki/sources/2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI: How AI is reshaping the craft (2026-02-23)]]
