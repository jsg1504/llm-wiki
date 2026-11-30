---
title: Software Engineering
type: concept
created: 2026-11-30
updated: 2026-12-01
sources: [2026-02-04-pragmatic-engineer-third-golden-age-grady-booch, 2026-02-02-y-combinator-cursor-for-product-managers, 2026-01-28-pragmatic-engineer-openclaw-creator-ship-code, 2026-02-17-y-combinator-inside-claude-code-boris-cherny, 2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit, 2026-02-24-google-cloud-tech-live-getting-started-antigravity]
tags: [software-engineering, abstraction, history, automation]
status: draft
---

# Software Engineering

> 기술·사람·경제·윤리의 힘 사이에서 적절한 해를 만드는 일. 코드 작성은 그 수단 중 하나다.

## Definition

Grady Booch는 software engineering을 정적·동적 힘의 균형을 잡아 적절히 최적인 해를 만드는 일로 설명한다 ([[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]], [2:39](https://www.youtube.com/watch?v=OfMAtaocvJw&t=159s)). 이 페이지는 주로 **한 사람의 관점**을 기록한 것이다.

| 힘 | 예 | 근거 |
|---|---|---|
| 물리·알고리즘 | 빛의 속도, 하드웨어, 계산 가능한 구현 | [3:09](https://www.youtube.com/watch?v=OfMAtaocvJw&t=189s) |
| 사람 | 인력과 팀의 조직 | [3:41](https://www.youtube.com/watch?v=OfMAtaocvJw&t=221s) |
| 법·윤리 | 만들 수 있지만 만들어야 하는가 | [4:43](https://www.youtube.com/watch?v=OfMAtaocvJw&t=283s) |
| 경제 | 기계와 소프트웨어의 비용, 투자의 보존 | [5:46](https://www.youtube.com/watch?v=OfMAtaocvJw&t=346s), [6:18](https://www.youtube.com/watch?v=OfMAtaocvJw&t=378s), [9:56](https://www.youtube.com/watch?v=OfMAtaocvJw&t=596s) |

코드는 수단 중 하나이지 이 일을 이끄는 전부가 아니다 ([59:57](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3597s)). [[2026-02-02-y-combinator-cursor-for-product-managers|YC의 product management 제안 영상]]도 코드 작성은 제품을 만드는 일의 일부라고 말한다 ([0:00](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=0s)). YC는 무엇을 만들지의 문제를, Booch는 힘의 균형을 강조한다.

## 추상화의 역사

진행자는 software engineering의 역사가 추상화 수준이 올라온 과정이라는 Booch의 견해를 묻고 ([1:04](https://www.youtube.com/watch?v=OfMAtaocvJw&t=64s)), Booch는 세 황금기로 답한다.

| 황금기 | 시기 | 추상화 | 배경 |
|---|---|---|---|
| 첫 번째 | 1940년대 말 ~ 70년대 말 ([8:54](https://www.youtube.com/watch?v=OfMAtaocvJw&t=534s)) | 알고리즘 ([8:54](https://www.youtube.com/watch?v=OfMAtaocvJw&t=534s)) | 업무·수치 계산의 자동화 ([10:27](https://www.youtube.com/watch?v=OfMAtaocvJw&t=627s)) |
| 두 번째 | 주로 80~90년대 ([33:42](https://www.youtube.com/watch?v=OfMAtaocvJw&t=2022s)) | 객체 ([32:38](https://www.youtube.com/watch?v=OfMAtaocvJw&t=1958s)) | 복잡성, 만드는 속도와 규모, 분산 시스템 ([27:54](https://www.youtube.com/watch?v=OfMAtaocvJw&t=1674s)) |
| 세 번째 | 2000년 무렵부터 ([46:40](https://www.youtube.com/watch?v=OfMAtaocvJw&t=2800s)) | 라이브러리·패키지 ([47:11](https://www.youtube.com/watch?v=OfMAtaocvJw&t=2831s)) | 분산 시스템과 개인용 컴퓨터로 커진 수요 ([46:40](https://www.youtube.com/watch?v=OfMAtaocvJw&t=2800s)) |

- **시대마다 문제가 바뀐다.** software crisis는 품질, 규모, 속도, 수요의 문제였다 ([18:35](https://www.youtube.com/watch?v=OfMAtaocvJw&t=1115s), [19:06](https://www.youtube.com/watch?v=OfMAtaocvJw&t=1146s)). 지금은 소프트웨어의 관리, 안전과 보안 ([48:44](https://www.youtube.com/watch?v=OfMAtaocvJw&t=2924s)), 경제적 의존 ([49:15](https://www.youtube.com/watch?v=OfMAtaocvJw&t=2955s)), 윤리 ([49:46](https://www.youtube.com/watch?v=OfMAtaocvJw&t=2986s))를 든다.
- **AI 도구는 세 번째 시대의 연장이다.** 많아진 라이브러리를 더 빠르게 쓰려는 반응으로 본다 ([48:13](https://www.youtube.com/watch?v=OfMAtaocvJw&t=2893s)).

## AI를 추상화 한 단계로 보는 관점

- **위기감은 처음이 아니다.** 초기 compiler와 Fortran 때도 비슷한 우려가 있었다 ([53:00](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3180s)).
- **세부에서 풀려나도 기본기는 남는다** ([54:32](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3272s), [55:02](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3302s)). 오래갈 소프트웨어를 만들 때의 이야기이며, 버릴 것이라면 원하는 대로 해도 된다 ([55:02](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3302s)). [[vibe-coding]] 참조.
- **반복된 패턴에 강하다.** agent는 훈련에서 본 패턴의 생성을 자동화한다 ([1:02:02](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3722s), [1:02:33](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3753s)). 영어가 충분히 좋은 programming language가 되는 것은 domain이 잘 구조화되어 있을 때이며, 기본기를 아는 사람이 결과를 다듬는다 ([1:05:39](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3939s), [1:06:00](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3960s)).

## 열린 쟁점: 어디까지 자동화되는가

- **진행자가 전한 Dario Amodei의 전망:** software engineering이 12개월 안에 자동화될 수 있다 ([57:53](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3473s)). 원문과 대조하지 못했다.
- **Grady Booch:** 가속은 인정하지만 전망은 크게 틀렸다고 본다 ([59:26](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3566s)). software engineer의 결정 문제를 다루지 않고 가장 낮은 수준의 자동화에 집중하며 ([59:57](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3597s), [1:00:28](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3628s)), 컴퓨팅의 세계는 web 중심 시스템보다 훨씬 넓다고 한다 ([1:01:32](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3692s)). Amodei가 회사를 이끌며 이해관계자에게 말해야 하는 처지라는 점도 든다 ([58:55](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3535s)).
- **Peter Steinberger:** 제품 감각과 주도성을 가진 소수로 회사를 30% 규모로 줄일 수 있다고 전망한다 ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]], [1:07:52](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4072s), [1:35:26](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5726s), [1:35:56](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5756s)). 회사의 규모에 대한 말이라 특정 역량의 수요가 커진다는 Booch의 전망과 동시에 성립할 수 있다.
- **Boris Cherny:** 코딩은 모두에게 풀리고 software engineer라는 직함이 사라지기 시작한다고 전망한다. 그 일을 하는 사람은 spec을 쓰고 사용자와도 대화하게 된다고 본다 ([[2026-02-17-y-combinator-inside-claude-code-boris-cherny]], [44:47](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2687s)). Claude Code 제작자의 전망이다.
  > 💭 Claude의 해석: **직함과 코딩**에 대한 말이라, 코드보다 넓은 **일**이 남는다는 Booch의 주장과 동시에 성립할 수 있다.

이 영상들은 이 전망들을 뒷받침하는 측정 자료를 제시하지 않는다. Amodei의 발언을 직접 담은 소스가 나오면 모순 등록을 다시 판단한다.

## 옮겨 갈 역량

- **줄 수 있는 일:** delivery pipeline과 인프라의 복잡한 작업 ([1:07:01](https://www.youtube.com/watch?v=OfMAtaocvJw&t=4021s), [1:07:33](https://www.youtube.com/watch?v=OfMAtaocvJw&t=4053s)), 단순한 앱 제작 ([1:08:05](https://www.youtube.com/watch?v=OfMAtaocvJw&t=4085s)).
- **옮겨 갈 곳:** 프로그램과 앱에서 시스템으로 ([1:08:37](https://www.youtube.com/watch?v=OfMAtaocvJw&t=4117s)). 복잡성과 여러 힘을 다루는 역량은 수요가 더 커질 수 있다고 본다 ([1:08:37](https://www.youtube.com/watch?v=OfMAtaocvJw&t=4117s)).
- **공부할 것:** 시스템 이론 ([1:09:42](https://www.youtube.com/watch?v=OfMAtaocvJw&t=4182s)), 여러 agent를 다룬 기존 연구 ([1:11:47](https://www.youtube.com/watch?v=OfMAtaocvJw&t=4307s)). [[ai-agent]] 참조.

### 초심자와 기본기

[[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI Codex 팀 대담]]은 기본기가 여전히 매우 중요하다고 본다. 전체 architecture를 설계하고 code review를 하며 ([15:50](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=950s)), codebase의 구조와 guardrail이 맞으면 신입도 매우 생산적이라고 한다 ([16:22](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=982s)). 뛰어난 신입 한 사람의 사례를 들 뿐 ([14:46](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=886s)) 기본기를 실제로 얻었는지 잰 자료는 없다.

[[2026-02-24-google-cloud-tech-live-getting-started-antigravity|Antigravity 제작진 방송]]은 신입이 도구로 0에서 90%까지 갈 수 있고, 시니어는 마지막 5%를 다룰 줄 안다고 본다 ([51:33](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3093s), [52:03](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3123s)). 모든 경력에서 도구를 받아들이는 태도가 중요하다고 한다 ([52:03](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3123s)). 수치는 비유이며 측정된 것이 아니다.

### 역할의 경계

[[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI Codex 팀 대담]]에 따르면 디자이너 ([7:16](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=436s))와 product manager도 코드를 쓴다 ([18:55](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1135s)). 그래도 사람이 쓰는 제품을 만드는 한 사람 디자이너와 product manager가 필요하다고 본다 ([18:25](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1105s)).

> 💭 Claude의 해석: Boris Cherny는 software engineer라는 **직함**의 변화를, 이 대담은 사람 디자이너와 product manager의 **필요**를 말하므로 동시에 성립할 수 있다.

### 증상으로 디버깅하기

같은 대담은 추상화가 계속 올라간다고 보면서도 ([28:21](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1701s), [28:52](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1732s)), 복잡한 시스템은 디버깅하기 어려워 증상에 기대게 된다고 우려한다 ([28:52](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1732s)). 도구와 개발자가 이 일에 능해질 것이라고도 전망한다 ([29:25](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1765s)).

## 해석: 유추의 한계

> 💭 Claude의 해석이며 영상의 주장이 아니다.

- **compiler와 LLM은 다르다.** compiler는 정해진 의미를 보존하도록 설계되지만 LLM은 모호한 자연어를 해석한다. 추상화가 올라간 뒤에도 결과를 확인하는 [[closing-the-loop]]와 [[agent-evaluation]]이 필요한 이유로 읽을 수 있다.
- **과거는 예측의 증거로 약하다.** 살아남은 직업의 역사에서 고른 사례다.
- **기본기를 쌓는 길이 남은 질문이다.** 세부를 도구에 맡기면서 초심자가 기본기를 어떻게 얻을지는 Booch 인터뷰가 깊이 다루지 않는다. OpenAI Codex 팀 대담은 환경과 guardrail로 일부를 답하지만, 생산성과 기본기의 습득은 다르다.

## Related

- [[antigravity]] — 여러 agent의 감독을 앞세운 제품
- [[claude-code]] — 역할의 변화를 전망하는 제작자의 제품
- [[agentic-engineering]] — 사람이 시스템을 설계하고 agent가 구현하는 방식
- [[vibe-coding]] — 버릴 소프트웨어와 오래갈 소프트웨어의 구분
- [[ai-agent]] — 자동화를 맡는 시스템
- [[closing-the-loop]] — 생성된 결과를 확인하고 고치는 일
- [[agent-evaluation]] — 배포 전의 판정

## Sources

- [[wiki/sources/2026-02-04-pragmatic-engineer-third-golden-age-grady-booch|The third golden age of software engineering (2026-02-04)]]
- [[wiki/sources/2026-02-02-y-combinator-cursor-for-product-managers|Cursor for Product Managers (2026-02-02)]]
- [[wiki/sources/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code|The creator of OpenClaw (2026-01-28)]]
- [[wiki/sources/2026-02-17-y-combinator-inside-claude-code-boris-cherny|Inside Claude Code With Its Creator Boris Cherny (2026-02-17)]]
- [[wiki/sources/2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit|OpenAI: How AI is reshaping the craft (2026-02-23)]]
- [[wiki/sources/2026-02-24-google-cloud-tech-live-getting-started-antigravity|Google Cloud Live: Getting started with Antigravity (2026-02-24)]]
