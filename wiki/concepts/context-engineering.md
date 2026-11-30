---
title: Context Engineering
type: concept
created: 2026-11-30
updated: 2026-11-30
sources: [2026-01-13-google-cloud-tech-gemini-cli-adk-agent, 2026-01-28-pragmatic-engineer-openclaw-creator-ship-code, 2026-02-17-y-combinator-inside-claude-code-boris-cherny]
tags: [context-engineering, guardrails, memory]
status: draft
---

# Context Engineering

> LLM에 여러 수준의 지침을 주어 출력을 최적화하는 일.

## Definition

[[2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Google Cloud 영상]]은 agent를 만들기 전에 guardrail을 주는 일을 context engineering이라 부르고, 세 수준으로 나눈다 ([8:40](https://www.youtube.com/watch?v=YXOipluh87g&t=520s), [9:12](https://www.youtube.com/watch?v=YXOipluh87g&t=552s)).

| 수준 | 담는 것 |
|---|---|
| system | 지시, prompt |
| 단기 메모리 | 대화 기록, 설계 문서 |
| 장기 메모리 | 정책, 스타일 가이드, guardrail |

## Key Points

- **설계 문서:** `agent_design.md`는 본격적인 개발 전에 목표와 기술 구현을 명확히 하는 청사진이다 ([9:12](https://www.youtube.com/watch?v=YXOipluh87g&t=552s)).
- **규칙 파일:** `GEMINI.md`는 프로젝트 루트에 두는 코딩 지침이다. Gemini CLI가 자동으로 찾아 working memory에 로드한다 ([9:44](https://www.youtube.com/watch?v=YXOipluh87g&t=584s)).
- **담은 내용:** 시연에서는 type hinting, docstring, naming convention, dependency 관리 같은 Python 모범 사례를 넣는다 ([9:44](https://www.youtube.com/watch?v=YXOipluh87g&t=584s)).

## 대화와 참조로 맥락을 주는 방법

Peter Steinberger는 context engineering이라는 말로 설명하지는 않지만, 모델에 맥락을 주는 방법을 말한다 ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]).

- **대화:** session마다 모델은 제품을 모르는 상태로 시작하므로 길잡이를 주고 선택지를 논의한다 ([47:45](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2865s)).
- **다른 프로젝트 참조:** 이미 문제를 해결한 폴더를 보게 한다. 다시 설명하다 생기는 실수를 줄인다 ([1:41:03](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=6063s), [1:41:33](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=6093s)).
- **agent에 맞춘 구조:** 사람이 좋아하는 방식보다 모델이 다루기 쉬운 codebase를 설계한다 ([1:36:30](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5790s)).

## 지침을 얼마나 둘 것인가

[[2026-02-17-y-combinator-inside-claude-code-boris-cherny|Claude Code 제작자 인터뷰]]는 모델을 궤도에 올리는 **최소한의 지침**을 권한다. CLAUDE.md가 너무 길어지면 지우고, 모델이 벗어날 때 조금씩 다시 더하라고 한다. 새 모델일수록 더할 것이 줄어든다고 본다 ([10:03](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=603s)). 팀에서는 막을 수 있던 실수를 보면 공유 파일에 더한다 ([9:31](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=571s)). Google Cloud 영상은 무엇을 담을지를, 이 영상은 얼마나 줄일지를 말하므로 강조점이 다르다.

여러 agent를 쓸 때는 서로의 내용이나 자기의 이전 내용에 오염되지 않은 새 context window를 주는 방법도 든다 ([21:51](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1311s)). [[ai-agent]] 참조.

## 해석: 지침과 강제의 구분

> 💭 Claude의 해석이며 영상의 주장이 아니다.

영상은 `GEMINI.md`를 agent가 "항상 따르는" 지침이라고 설명한다 ([9:44](https://www.youtube.com/watch?v=YXOipluh87g&t=584s)). 그러나 context에 로드되는 규칙은 지시일 뿐 위반을 막지는 못한다. 위반을 걸러내는 쪽은 [[agent-evaluation]]과 CI에 가깝다.

## Related

- [[claude-code]] — 최소한의 지침을 권하는 제작자의 제품
- [[ai-agent]] — 지침과 맥락을 받는 대상
- [[agentic-engineering]] — 사전 설계를 덜 하고 대화로 계획하는 방식
- [[vibe-coding]] — context engineering이 이탈을 줄이려는 대상
- [[agent-evaluation]] — 지침이 지켜졌는지 사후에 검사하는 수단

## Sources
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
- [[wiki/sources/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code|The creator of OpenClaw (2026-01-28)]]
- [[wiki/sources/2026-02-17-y-combinator-inside-claude-code-boris-cherny|Inside Claude Code With Its Creator Boris Cherny (2026-02-17)]]
