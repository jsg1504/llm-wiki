---
title: Agentic Engineering
type: concept
created: 2026-11-30
updated: 2026-12-01
sources: [2026-01-28-pragmatic-engineer-openclaw-creator-ship-code, 2026-01-13-google-cloud-tech-gemini-cli-adk-agent, 2026-01-31-ibm-technology-what-is-vibe-coding, 2026-02-02-y-combinator-cursor-for-product-managers, 2026-02-04-pragmatic-engineer-third-golden-age-grady-booch, 2026-02-07-y-combinator-openclaw-creator-80-percent-apps, 2026-02-17-y-combinator-inside-claude-code-boris-cherny, 2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit, 2026-02-24-google-cloud-tech-live-getting-started-antigravity]
tags: [agentic-engineering, coding-agent, workflow]
status: draft
---

# Agentic Engineering

> 사람이 구조와 방향을 설계하고 agent가 구현과 검증을 맡는 개발 방식. Peter Steinberger가 자신의 방식에 붙인 이름이다.

## Definition

그는 vibe coding이라는 말을 좋아하지 않으며 자신이 하는 일을 agentic engineering이라 부른다 ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]], [54:08](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3248s), [54:41](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3281s)). 이름과 아래 "작업 방식"은 **한 사람의 방식**이며 표준 정의가 아니다. 뒤의 절에는 이 말을 쓰지 않는 다른 소스의 비슷하거나 다른 방식도 함께 적는다.

## 작업 방식

- **구조를 본다.** 많은 코드는 plumbing이라 다 읽지 않지만 ([42:04](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2524s)), 구조에는 신경을 많이 쓴다 ([41:32](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2492s)). 줄 단위가 아니라 시스템을 이해하며 설계한다 ([48:47](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2927s)).
- **대화로 계획한다.** 선택지를 논의하고 "build"라고 할 때 만들게 한다 ([47:45](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2865s), [48:16](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2896s)).
- **병렬로 돌린다.** 5~10개 agent를 쓰고 ([46:11](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2771s)), 한 작업이 도는 동안 다른 작업으로 옮겨 다닌다 ([55:12](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3312s)).
- **worktree를 쓰지 않는다.** 모두 `main`인 저장소 사본을 여러 개 두고 `main`은 항상 출시할 수 있게 둔다. 여러 agent를 오가는 일이 이미 복잡하므로 branch 이름과 충돌 같은 다른 복잡성을 줄이려는 것이다 ([[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]], [19:23](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1163s), [19:54](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1194s)).
- **loop를 닫는다.** [[closing-the-loop]] 참조.
- **prompt를 검토한다.** PR의 코드보다 prompt를 더 많이 읽는다 ([1:47:55](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=6475s)). PR은 다시 쓰다시피 한다 ([1:37:31](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5851s)).
- **local gate를 쓴다.** lint, build, check, 전체 테스트를 local에서 통과하면 merge한다 ([1:39:09](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5949s)).

02-07 인터뷰에서도 코드를 다 볼 필요는 없다고 한다. 까다로운 부분은 보며, 설계를 이해하고 agent와 논의하는 것이 조건이다 ([20:09](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1209s)).

## 열린 쟁점: 사전 설계를 어디까지 하는가

- **Peter Steinberger:** 여전히 계획하지만 비중이 줄었다. 시도하고 결과를 보는 비용이 낮아졌기 때문이다 ([1:11:41](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4301s)). 만들기 전에는 무엇을 원하는지 알기 어렵다고 본다 ([1:13:15](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4395s)).
- **비판:** 몇 시간 spec을 쓰고 하루 동안 만들게 하는 방식을 waterfall에 빗대며 자신에게는 맞지 않는다고 한다 ([1:09:24](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4164s), [1:09:55](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4195s)).
- **[[2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Google Cloud 영상]]:** 개발 전 설계 문서로 목표를 명확히 한다 ([9:12](https://www.youtube.com/watch?v=YXOipluh87g&t=552s)). [[context-engineering]] 참조. 서로 부정하는 주장은 아니며 **강조점이 다르다.**

- **[[2026-01-31-ibm-technology-what-is-vibe-coding|IBM vibe coding 영상]]:** agent가 따를 명확한 개요를 주고 원하는 결과를 하나씩 지워가는 spec-driven development를 권한다 ([4:02](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=242s)).

- **[[2026-02-17-y-combinator-inside-claude-code-boris-cherny|Claude Code 제작자 인터뷰]]:** session의 약 80%를 plan mode로 시작하고 ([26:45](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1605s)), 최근 모델은 계획이 좋으면 거의 그대로 실행한다고 한다 ([27:16](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1636s)). 그러면서도 plan mode의 수명은 길지 않다고 본다 ([24:52](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1492s)). plugins 기능은 engineer가 spec을 주고 ([22:54](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1374s)) agent 무리가 며칠 동안 사람의 개입이 거의 없이 만들었다고 한다 ([22:22](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1342s)). 제작자가 자기 제품에 대해 말한 **일화 하나**다.
  > 💭 Claude의 해석: 긴 spec을 넘기는 방식에 대한 비판의 반례가 될 수 있지만, 실패율과 비용이 없어 일반화할 수 없다.

- **[[2026-02-24-google-cloud-tech-live-getting-started-antigravity|Antigravity 제작진 방송]]:** planning이 기본 mode다 ([59:36](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3576s)). 제작진 한 사람은 시간의 약 80%를 구현 계획을 다듬는 데 쓰고 ([58:33](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3513s)), 계획이 없으면 작업을 버릴 가능성이 커진다고 본다 ([59:04](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3544s)).
  > 💭 Claude의 해석: Boris Cherny의 80%는 plan mode로 시작하는 **session**의 비율이고, 이쪽은 **시간**의 비율이다. 서로 확인해 주는 수치가 아니다.

Peter Steinberger는 이런 방식이 누군가에게는 맞을 수도 있다고 하므로 ([1:09:24](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4164s)) IBM의 권고와 동시에 성립한다. 실제 결과를 비교한 소스가 더 쌓이면 다시 판단한다.

### 설계 문서 대신 병렬 구현

[[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI Codex 팀 대담]]은 예전에는 설계 문서에서 대안을 논의했지만 ([6:45](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=405s)) 이제 여러 구현을 병렬로 만들어 더 나은 것으로 좁힌다고 한다 ([7:16](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=436s)).

> 💭 Claude의 해석: 시도하고 결과를 보는 Peter Steinberger ([1:11:41](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4301s)), 시제품 20개를 만드는 Boris Cherny ([37:06](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2226s))와 닮았다. 다만 모두 AI 도구에 깊이 관여한 쪽의 말이고, OpenAI 안에서는 token이 무제한이다 ([22:52](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1372s)). 비용 제약이 있는 조직에 그대로 옮기기 어렵다.

## 옮겨 가는 병목

[[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI Codex 팀 대담]]에 따르면 Codex 팀의 병목은 코드 생성에서 code review로, 다시 사용자 필요를 더 빨리 이해하는 일로 옮겨 갔다 ([3:46](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=226s)). 앞으로는 통합과 배포, CI/CD도 병목이 될 것으로 본다 ([8:49](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=529s)).

## 코드를 어디까지 보는가

Peter Steinberger는 코드를 다 읽지 않는다 ([42:04](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2524s)). [[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI Codex 팀 대담]]의 발언은 **지금의 방식과 앞으로의 전망**으로 나누어 읽어야 한다. 지금은 architecture를 설계하고 code review를 하며, Codex에 모두 맡기고 눈감지 않는다 ([15:50](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=950s)). 앞으로는 올바름을 증명하거나 안전하게 제약하는 guardrail로 ([27:51](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1671s)) 코드를 보지 않고 입출력만 볼 수 있게 된다고 전망한다 ([28:21](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1701s)).

[[2026-02-24-google-cloud-tech-live-getting-started-antigravity|Antigravity 제작진 방송]]도 과정보다 결과의 검증에 초점을 둔다고 한다 ([23:45](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1425s)). 여러 agent를 돌릴 때는 하나하나의 행동보다 동작하는지, 보기에 좋은지를 본다는 것이다 ([24:17](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1457s)). 다만 browser 확인이 integration test를 대신하지는 않는다고 한다 ([27:35](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1655s)).

## 앞 단계: 무엇을 만들지 정하는 일

[[2026-02-02-y-combinator-cursor-for-product-managers|YC의 product management 제안 영상]]은 무엇을 만들지 알아내는 일을 제품 개발에서 가장 중요한 부분으로 본다 ([0:00](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=0s)). PRD, Figma mock, Jira ticket은 사람 engineer에게 의도를 전하려고 만든 것인데 ([0:30](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=30s)), agent가 구현의 첫 시도를 맡는 일이 늘수록 정의하고 전달하는 방식이 바뀌어야 한다고 주장한다 ([1:02](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=62s)). 창업자를 찾는 제안이며 사례나 측정값은 없다.

> 💭 Claude의 해석: 이 영상은 **무엇을 왜 만들지**를, 위 쟁점은 **구현 전에 얼마나 설계할지**를 묻는다. 만들기 전에는 원하는 것을 알기 어렵다는 Peter Steinberger의 말과는 강조점이 다르다. 프로토타입도 무엇을 만들지 알아내는 수단일 수 있어 함께 성립한다.

## 시스템을 이해하는 일

Peter Steinberger는 줄 단위가 아니라 시스템을 이해하며 설계한다 ([48:47](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=2927s)). [[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch|Grady Booch 인터뷰]]도 초점을 프로그램과 앱에서 시스템으로 옮기라고 권한다 ([1:08:37](https://www.youtube.com/watch?v=OfMAtaocvJw&t=4117s)). Booch는 agentic engineering을 말하지 않으며, 코드를 읽지 않아도 된다고 하지도 않는다. [[software-engineering]] 참조.

## 비용과 조건

- 여러 agent를 오가는 일은 정신적으로 더 힘들다 ([54:41](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3281s)).
- 기술을 시험하며 배우는 시간이 필요하다. 하루쯤 써 보고 판단하는 것은 부족하다고 본다 ([1:05:51](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3951s)).
- 시스템에 대한 지식이 있어야 맞는 질문을 할 수 있다 ([51:46](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3106s) ~ [52:47](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3167s)).

## 진행자의 단서

OpenClaw는 대부분의 운영 앱보다 "YOLO project"에 가까우니 걸러 들으라고 한다. 이 방식이 운영 코드로 퍼질 수 있지만, 그때는 리뷰와 검증이 훨씬 더 중요해질 것으로 본다 ([1:53:28](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=6808s)).

## 해석: 일반화할 때 주의할 점

> 💭 Claude의 해석이며 영상의 주장이 아니다.

- **읽지 않는 것과 검토하지 않는 것은 다르다.** 본인도 PR 검토에 시간을 많이 쓴다 ([1:06:22](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3982s)). 검토가 설계 판단과 실행 검증으로 옮겨갔다.
- **검증 장치가 구분의 기준일 수 있다.** [[2026-01-31-ibm-technology-what-is-vibe-coding|IBM vibe coding 영상]]의 vibe coding도 코드를 다 읽지 않을 수 있다 ([1:59](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=119s)). 이 방식과의 차이는 읽는지보다 검증 장치가 있는지에 가까워 보인다. [[vibe-coding]] 참조.
- **commit 수는 약한 근거다.** 하루 600 commit은 본인의 말이고 ([1:43:07](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=6187s)), 측정된 품질 자료는 없다.
- **숙련자 편향이 있다.** 제품과 팀을 오래 이끈 사람의 경험이다.

## Related

- [[antigravity]] — 계획과 여러 agent의 관리를 앞세운 제품
- [[claude-code]] — plan mode와 여러 session을 함께 쓰는 제품
- [[peter-steinberger]] — 자신의 방식을 이 이름으로 부르는 사람
- [[software-engineering]] — 코드 작성보다 넓은 일과 시스템 역량
- [[ai-agent]] — 병렬로 다루는 대상의 정의와 권한 문제
- [[closing-the-loop]] — 이 방식의 핵심 원칙
- [[vibe-coding]] — 구분하려는 대상
- [[context-engineering]] — agent에게 지침과 맥락을 주는 일
- [[openclaw]] — 이 방식으로 만든 제품

## Sources

- [[wiki/sources/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code|The creator of OpenClaw (2026-01-28)]]
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
- [[wiki/sources/2026-01-31-ibm-technology-what-is-vibe-coding|What Is Vibe Coding? (2026-01-31)]]
- [[wiki/sources/2026-02-02-y-combinator-cursor-for-product-managers|Cursor for Product Managers (2026-02-02)]]
- [[wiki/sources/2026-02-04-pragmatic-engineer-third-golden-age-grady-booch|The third golden age of software engineering (2026-02-04)]]
- [[wiki/sources/2026-02-07-y-combinator-openclaw-creator-80-percent-apps|OpenClaw Creator: Why 80% Of Apps Will Disappear (2026-02-07)]]
- [[wiki/sources/2026-02-17-y-combinator-inside-claude-code-boris-cherny|Inside Claude Code With Its Creator Boris Cherny (2026-02-17)]]
- [[wiki/sources/2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI: How AI is reshaping the craft (2026-02-23)]]
- [[wiki/sources/2026-02-24-google-cloud-tech-live-getting-started-antigravity|Google Cloud Live: Getting started with Antigravity (2026-02-24)]]
