---
title: "The creator of OpenClaw: \"I ship code I don't read\""
type: source
created: 2026-11-30
updated: 2026-12-01
source_file: ../../raw/videos/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code.md
source_url: https://www.youtube.com/watch?v=8lF7HmQ_RgY
author: The Pragmatic Engineer
source_date: 2026-01-28
tags: [video, interview, agentic-engineering, closing-the-loop, openclaw, auto-caption]
status: mature
---

# The creator of OpenClaw: "I ship code I don't read"

> OpenClaw(당시 Clawdbot) 제작자 Peter Steinberger가 코드를 다 읽는 대신 구조를 설계하고 agent가 스스로 검증하게 하는 작업 방식을 말하는 인터뷰.

## Context

- The Pragmatic Engineer 팟캐스트, 1:54:04. 자동 자막(`en-orig`)을 근거로 했다. 제품·모델 이름의 오인식이 많아, 설명란으로 확인되지 않는 이름은 쓰지 않거나 `(자막 확인 필요)`를 붙였다.
- 게스트는 PSPDFKit을 만들고 지분을 판 뒤 쉬다가 돌아와 OpenClaw를 만들었다. 자기 제품을 이야기하는 한 사람의 경험담이며 대조나 측정은 없다.
- 중간에 Statsig, WorkOS, Sonar 광고가 있다. 광고 속 수치와 주장은 쓰지 않았다.
- 초반 경력·창업 이야기([1:07](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=67s) ~ [34:54](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2094s))는 요약하지 않았다.

## Key Claims

1. **loop를 닫는 것이 핵심이다.** agent가 스스로 디버그하고 테스트할 수 있어야 한다 ([57:16](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3436s)). 코드는 compile, lint, 실행으로 검증할 수 있어 모델이 코딩을 잘한다 ([1:00:35](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3635s)).
2. **검증하기 쉬운 구조가 더 나은 설계로 이끈다** ([1:01:07](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3667s)). 기능마다 테스트 방법을 함께 정하고, 테스트와 문서는 모델이 쓴다 ([1:02:38](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3758s), [1:03:08](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3788s)).
3. **모든 줄 대신 구조를 본다.** 많은 코드는 데이터의 모양을 바꾸는 plumbing이라 다 읽지 않는다 ([42:04](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2524s)). 시스템은 직접 설계한다 ([48:16](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2896s), [48:47](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2927s)).
4. **자신의 방식을 agentic engineering이라 부른다** ([54:41](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3281s)). 5~10개 agent를 병렬로 쓰고 ([46:11](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2771s)), 정신적으로 더 힘들다 ([54:41](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3281s)).
5. **대화하며 만든다.** "build"라고 할 때까지 선택지를 논의한다 ([47:45](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2865s), [48:16](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2896s)). 계획은 하지만 비중이 줄었고 ([1:11:41](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4301s)), 긴 spec을 넘기고 기다리는 방식을 waterfall에 빗댄다 ([1:09:24](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4164s)).
6. **MCP보다 CLI를 선호한다** ([1:21:45](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4905s) ~ [1:23:21](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5001s)). MCP를 CLI로 변환하는 도구를 만들어 쓴다 ([1:24:25](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5065s)).
7. **PR은 prompt request에 가깝다** ([1:37:00](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5820s)). 코드보다 prompt를 더 높은 신호로 본다 ([1:47:55](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=6475s)). 원격 CI 대신 local에서 전체 검사("full gate")를 통과하면 merge한다 ([1:38:38](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5918s), [1:39:09](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5949s)).
8. **OpenClaw는 시키지 않은 해결책을 찾는다.** 만들지 않은 음성 메시지 처리를 스스로 해결하며 컴퓨터에 있던 API key를 썼다 ([1:19:04](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4744s)).
9. **조직도 바뀌어야 한다는 전망.** 제품 감각과 주도성을 가진 소수가 필요하고 회사를 30% 규모로 줄일 수 있다고 본다 ([1:07:52](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4072s), [1:35:26](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5726s), [1:35:56](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5756s)). 근거 데이터는 없는 개인의 예측이다.

## 진행자의 단서

OpenClaw는 대부분의 운영 앱보다 "YOLO project"에 가까우니 걸러 들으라고 한다. 운영 코드에서는 리뷰와 검증이 훨씬 더 중요한 단계가 될 것으로 본다 ([1:53:28](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=6808s)).

## Notable Quotes

> "the model always needs to be able to verify the work itself" ([1:03:08](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3788s), [1:03:39](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3819s))

## Connections

- [[2026-02-24-google-cloud-tech-live-getting-started-antigravity]] — browser loop에 대한 다른 평가
- [[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit]] — 지금의 review와 코드를 보지 않는다는 전망
- [[2026-02-19-ibm-technology-architect-secure-agents]] — API key 일화에 대입할 과도한 접근과 sandbox
- [[2026-02-17-y-combinator-inside-claude-code-boris-cherny]] — plan mode와 spec에 대한 다른 사례
- [[2026-02-10-ibm-technology-securing-agents-zero-trust]] — API key 일화와 공개 Discord에 대입할 원칙
- [[agent-security]] — API key 일화
- [[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]] — 같은 사람의 후속 인터뷰와 대조
- [[peter-steinberger]] — 게스트
- [[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]] — 줄 단위보다 시스템을 보는 관점
- [[2026-02-02-y-combinator-cursor-for-product-managers]] — 원하는 것을 언제 알 수 있는지에 대한 다른 강조점
- [[2026-01-31-ibm-technology-what-is-vibe-coding]] — spec과 코드 검토에 대한 다른 강조점
- [[closing-the-loop]] — 자기 검증 loop
- [[agentic-engineering]] — 작업 방식과 그 한계
- [[openclaw]] — 사례와 권한 문제
- [[ai-agent]] — 자율성, CLI 대 MCP
- [[vibe-coding]] — agentic engineering과의 구분
- [[context-engineering]] — 대화형 계획, 다른 프로젝트 참조
- [[agent-evaluation]] — local gate
- [[software-engineering]] — 회사 규모에 대한 전망
- [[glossary]] — CLI

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- **"읽지 않는다"가 "검토하지 않는다"는 아니다.** PR 검토에 시간을 많이 쓴다고 말한다 ([1:06:22](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3982s)). 검토가 줄 단위 읽기에서 설계 판단과 실행 검증으로 옮겨간 것에 가깝다.
- **loop는 측정하는 것만 보장한다.** 빠진 요구사항, 보안, 장기 유지보수는 통과할 수 있다. [[closing-the-loop]] 참조.
- **commit 수는 생산성의 근거로 약하다.** 하루 600 commit은 본인의 말이고, 품질의 근거로는 한 사람의 "slop이 아니다"라는 평을 든다 ([1:43:07](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=6187s), [1:43:39](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=6219s)).
- **숙련자 편향이 있다.** 제품과 팀을 오래 이끈 사람의 방식이라 일반화하기 어렵다.
- **CLI 대 MCP는 모순으로 등록하지 않았다.** [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]]는 둘을 비교하지 않으므로 서로 부정하지 않는다. [[ai-agent]]에 열린 쟁점으로 기록했다.

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=8lF7HmQ_RgY)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code.md)
