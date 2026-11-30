---
title: "What Is Vibe Coding? Building Software with Agentic AI"
type: source
created: 2026-11-30
updated: 2026-11-30
source_file: ../../raw/videos/2026-01-31-ibm-technology-what-is-vibe-coding.md
source_url: https://www.youtube.com/watch?v=Y68FF_nUSWE
author: IBM Technology
source_date: 2026-01-31
tags: [video, vibe-coding, tdd, spec-driven-development, code-review]
status: mature
---

# What Is Vibe Coding? Building Software with Agentic AI

> vibe coding의 정의와 맞는 일·피할 일을 설명하고, 설계·구현·검토 단계의 모범 사례를 권하는 입문 영상.

## Context

- IBM Technology 채널, 7:00. 설명란의 발표자는 Cedric Clyburn. 효과를 측정한 근거는 없다.
- 게시자 제공 영어 자막(`en`)이지만 오인식으로 보이는 이름이 있다. 자동 자막처럼 대조하고 표시했다.

## Key Claims

1. **vibe coding은 반복이다.** IDE 안의 agent에게 요청하고, 변경을 승인·거절하고, 실행해 고친다 ([0:33](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=33s), [1:07](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=67s)). 생성된 코드를 다 읽지 않을 수 있다 ([1:59](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=119s)).
2. **추론하고 행동하는 loop다.** 이해·추론한 뒤 도구로 행동하며, "React framework"에 바탕을 둔다고 말한다 ([2:34](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=154s)). ReAct로 보이지만 확정할 수 없다 (자막 확인 필요).
3. **demo에는 빠르지만 운영에는 까다롭다** ([1:27](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=87s)). demo 앱 scaffolding, codebase 질문 ([2:34](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=154s), [3:05](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=185s)), CLI·UI·script에 맞는다 ([3:05](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=185s)).
4. **피할 상황이 있다.** API key가 있는 작업을 예로 들고, hallucination과 테스트·리뷰·CI·문서화를 건너뛰는 문제를 지적한다 ([3:28](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=208s)).
5. **구현 전에 테스트와 spec을 둔다.** 테스트를 먼저 쓰거나 생성하는 test-driven development와 spec-driven development를 권한다 ([4:02](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=242s)).
6. **구현 중에는 도구와 버전 관리를 쓴다.** 최신 라이브러리·문서, 자동 테스트, MCP, Git을 든다 ([4:32](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=272s)).
7. **이해하는 데 작성보다 오래 걸릴 수 있다.** lint, type check, 의존성 취약점과 hardcode된 secret 검사를 권한다 ([5:13](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=313s)).
8. **별도 agent에게 검토를 맡길 수 있다** ([5:48](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=348s)).

## Connections

- [[2026-02-10-ibm-technology-securing-agents-zero-trust]] — secret 관리와 검사
- [[agent-security]] — hardcode된 secret 검사
- [[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]] — demo와 운영의 구분에 가까운 수명의 구분
- [[vibe-coding]] — 정의, 맞는 일과 피할 일, 단계별 안전장치
- [[agentic-engineering]] — 구분의 기준, spec 쟁점
- [[agent-evaluation]] — 별도 agent의 검토
- [[closing-the-loop]] — 테스트를 먼저 두는 반복
- [[ai-agent]] — 추론하고 행동하는 loop, MCP
- [[openclaw]] — API key 위험
- [[glossary]] — TDD, spec-driven development

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- **"deterministic"은 범위가 좁다.** 영상은 TDD를 결정적인 방법이라 하지만 ([4:02](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=242s)), 결정적인 것은 테스트의 판정이지 코드 생성이 아니다. 테스트에 없는 요구사항은 보장하지 않는다.
- **정의와 권고 사이에 긴장이 있다.** 다 읽지 않을 수 있다고 정의하면서 이해하고 검토하라고 한다. [[vibe-coding]] 참조.
- **검토 agent의 독립성이 불분명하다.** 같은 모델이나 맥락을 쓰면 같은 실수를 놓칠 수 있다.
- **spec은 모순으로 등록하지 않았다.** [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]의 비판은 "누군가에게는 맞을 수도 있다"는 단서가 있어 동시에 성립한다. [[agentic-engineering]]에 열린 쟁점으로 기록했다.

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=Y68FF_nUSWE)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-01-31-ibm-technology-what-is-vibe-coding.md)
