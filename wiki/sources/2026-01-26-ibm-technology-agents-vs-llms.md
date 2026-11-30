---
title: "AI Agents vs. LLMs: Choosing the Right Tool for AI Tasks"
type: source
created: 2026-11-30
updated: 2026-11-30
source_file: ../../raw/videos/2026-01-26-ibm-technology-agents-vs-llms.md
source_url: https://www.youtube.com/watch?v=I9z-nrk9cw0
author: IBM Technology
source_date: 2026-01-26
tags: [video, ai-agent, llm]
status: mature
---

# AI Agents vs. LLMs: Choosing the Right Tool for AI Tasks

> 단일 단계의 단순한 작업에는 LLM을, 여러 단계·도구·자율성이 필요한 작업에는 agent를 쓰라는 입문 영상.

## Context

- IBM Technology 채널, 7:50. 설명란의 발표자는 Brianne Zavala. 게시자 제공 영어 자막(`en`)을 근거로 했다.
- 측정이나 실제 사례 데이터 없이 가상의 예시로 설명한다. 설명란에서 IBM 자격시험과 뉴스레터를 홍보한다.

## Key Claims

1. **LLM은 한 번에 답한다.** 질문에 답하고, 글을 생성하고, 요약·번역하는 일을 한 번에 처리한다 ([1:07](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=67s)).
2. **agent는 LLM에 계획, 도구 사용, 자율성을 더한다.** 여러 단계를 밟으며 웹 검색, 코드 실행, 도구 사용을 스스로 할 수 있다. 보통(typically) 내부에서 LLM을 쓴다 ([1:40](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=100s)).
3. **단순함이 기본값이다.** 단순한 prompt가 더 빠르고 깔끔하게 끝낼 일에 복잡한 agent를 만들 때가 있다 ([0:33](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=33s)). 먼저 정말 agent가 필요한지 묻는다 ([7:28](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=448s)).
4. **LLM을 고르는 기준:** 단일 단계, 낮은 복잡도, 속도 ([2:08](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=128s)).
5. **agent를 고르는 기준:** 여러 단계의 추론, 계획·의사결정, 도구 사용 ([2:41](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=161s)). 어떤 단계를 어떤 순서로 밟을지 시스템이 정해야 할 때 ([3:14](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=194s)).
6. **같은 분야에서도 작업에 따라 갈린다.** 글쓰기·조사·코드 ([3:52](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=232s), [4:25](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=265s)), 재무 예측 ([4:58](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=298s), [5:32](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=332s)), 장애 대응 ([6:20](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=380s), [6:53](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=413s))의 예를 든다.

## Notable Quotes

> "do I really need an agent? Or will a simple LLM do?" ([7:28](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=448s))

## Connections

- [[2026-01-31-ibm-technology-what-is-vibe-coding]] — 같은 채널의 vibe coding 설명, agent의 loop
- [[openclaw]] — 이 영상이 말하는 자율성의 실제 사례
- [[ai-agent]] — 정의와 LLM/agent 선택 기준
- [[vibe-coding]] — snippet 생성과 테스트·배포의 구분
- [[agent-evaluation]] — 도구를 스스로 고르는 시스템의 채점
- [[glossary]] — LLM

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- **중간 선택지가 없다.** 여러 단계라도 순서가 고정되어 있으면 코드로 짠 workflow에서 LLM을 호출할 수 있다. 자세한 내용은 [[ai-agent]].
- **비용과 위험이 빠져 있다.** 장애 해결이나 배포를 맡기는 예시에 권한, 승인, 평가에 대한 언급이 없다.
- **카페 비유가 정의와 어긋난다.** 되묻는 바리스타를 agent에 비유하지만 ([0:00](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=0s)), 되묻기는 영상이 정의한 계획·도구·자율성에 해당하지 않는다.

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=I9z-nrk9cw0)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-01-26-ibm-technology-agents-vs-llms.md)
