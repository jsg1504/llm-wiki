---
title: Closing the Loop
type: concept
created: 2026-11-30
updated: 2026-12-01
sources: [2026-01-28-pragmatic-engineer-openclaw-creator-ship-code, 2026-01-13-google-cloud-tech-gemini-cli-adk-agent, 2026-01-31-ibm-technology-what-is-vibe-coding, 2026-02-17-y-combinator-inside-claude-code-boris-cherny, 2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit]
tags: [closing-the-loop, verification, testing]
status: draft
---

# Closing the Loop

> agent가 자기 작업을 실행하고 검증한 결과로 스스로 고칠 수 있게 만드는 일.

## Definition

Peter Steinberger는 coding agent를 잘 쓰는 "큰 비결"로 loop를 닫는 것을 든다. agent가 스스로 디버그하고 테스트할 수 있어야 한다는 뜻이다 ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]], [57:16](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3436s)). 진행자는 이를 agent가 자기 작업을 검증할 방법을 갖는 것이라고 확인한다 ([1:00:03](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3603s)).

## 왜 코드에서 통하는가

코드는 compile, lint, 실행, 출력 확인이 가능하다. 그는 모델이 코딩은 잘하지만 글쓰기는 때로 평범한 이유를 쉬운 검증 방법의 유무로 설명한다 ([1:00:35](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3635s)).

## 만드는 방법

| 방법 | 사례 | 근거 |
|---|---|---|
| 디버깅용 CLI | Mac 앱과 같은 code path를 부르는 CLI를 만들어 agent가 반복하며 고침 | [58:17](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3497s), [58:48](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3528s) |
| live test | Docker container에 전체를 설치하고 실제 API key로 도구 호출까지 확인 | [59:33](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3573s), [1:00:03](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3603s) |
| 빠른 loop | 웹사이트도 core를 CLI로 실행. browser loop는 너무 느림 | [1:00:35](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3635s), [1:01:07](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3667s) |
| 테스트 요구 | 기능마다 테스트를 쓰고 실행하게 함 | [57:46](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3466s) |

## 설계에 주는 영향

- 검증하기 쉽도록 구조를 더 고민하게 된다 ([1:01:07](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3667s)).
- 기능을 만들 때 "어떻게 테스트할까"를 함께 묻고, 더 쉽게 테스트할 구조로 바꾼다 ([1:03:08](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3788s)).

## 테스트를 먼저 두기

[[2026-01-31-ibm-technology-what-is-vibe-coding|IBM vibe coding 영상]]은 구현 전에 테스트를 쓰거나 생성하는 test-driven development를 권하고 ([4:02](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=242s)), 자동 테스트를 도구로 실행하게 한다 ([4:32](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=272s)). Peter Steinberger는 기능마다 테스트 방법을 묻고 모델이 테스트를 쓰게 하지만 ([1:03:08](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3788s)), 테스트를 먼저 써야 한다고 말하지는 않는다.

## 검증 도구를 먼저 주기

[[2026-02-17-y-combinator-inside-claude-code-boris-cherny|Claude Code 제작자 인터뷰]]는 한 engineer의 사례를 든다. 기능을 넣기 전에 Claude Code가 임의의 도구를 시험하고 동작을 확인할 수 있게 하는 PR을 먼저 올렸고, 그다음 Claude가 도구를 쓰게 했다 ([19:27](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1167s), [19:59](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1199s)).

## 밤새 돌리는 QA

[[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI Codex 팀 대담]]은 Codex가 스스로 시험할 환경과 skill을 갖추고, 밤새 QA를 loop로 돌려 regression을 표시하게 한다고 말한다 ([9:20](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=560s)). 시험 기준을 누가 쓰는지와 찾아낸 결함의 수는 나오지 않는다.

## 평가와의 구분

> 💭 Claude의 해석이며 영상들의 주장이 아니다.

| | [[agent-evaluation]] | closing the loop |
|---|---|---|
| 쓰임 | 통과 여부를 **판정** | 결과를 보고 **반복 수정** |
| 예 | 미리 정한 사례로 배포 전에 검사 ([[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]]) | agent가 실행·확인·수정을 되풀이 |

둘 다 agent나 코드를 실제로 실행한다. 차이는 검증의 강도가 아니라 쓰임이다.

## 해석: 한계

> 💭 Claude의 해석이며 영상의 주장이 아니다.

loop는 측정하는 것만 보장한다. 테스트도 모델이 쓰므로 ([1:02:38](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3758s), [1:03:08](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3788s)) 빠진 요구사항, 보안, 장기 유지보수는 통과할 수 있다.

입출력만 보고 코드를 보지 않게 된다는 [[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI Codex 팀 대담]]의 전망도 ([28:21](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1701s)) 같은 한계를 물려받는다. 명세에 없는 요구사항과 장기 유지보수는 입출력에 드러나지 않을 수 있다.

## Related

- [[claude-code]] — 검증 도구를 먼저 준 사례
- [[vibe-coding]] — 실행하고 고치기를 되풀이하는 개발 방식
- [[agentic-engineering]] — 이 원칙을 중심에 둔 작업 방식
- [[agent-evaluation]] — 배포 전에 판정하는 검사
- [[openclaw]] — 이 방식으로 만든 제품

## Sources

- [[wiki/sources/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code|The creator of OpenClaw (2026-01-28)]]
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
- [[wiki/sources/2026-01-31-ibm-technology-what-is-vibe-coding|What Is Vibe Coding? (2026-01-31)]]
- [[wiki/sources/2026-02-17-y-combinator-inside-claude-code-boris-cherny|Inside Claude Code With Its Creator Boris Cherny (2026-02-17)]]
- [[wiki/sources/2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI: How AI is reshaping the craft (2026-02-23)]]
