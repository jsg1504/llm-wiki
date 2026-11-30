---
title: Agent Security
type: concept
created: 2026-11-30
updated: 2026-12-01
sources: [2026-02-10-ibm-technology-securing-agents-zero-trust, 2026-01-28-pragmatic-engineer-openclaw-creator-ship-code, 2026-01-31-ibm-technology-what-is-vibe-coding, 2026-02-07-y-combinator-openclaw-creator-80-percent-apps, 2026-02-17-y-combinator-inside-claude-code-boris-cherny, 2026-02-19-ibm-technology-architect-secure-agents, 2026-02-21-y-combinator-agent-economy, 2026-02-24-google-cloud-tech-live-getting-started-antigravity]
tags: [agent-security, zero-trust, credentials, prompt-injection]
status: draft
---

# Agent Security

> 스스로 행동하는 agent가 공격받거나 잘못 움직일 때를 대비해 신원, 권한, 도구, 행동을 통제하는 일.

## Overview

[[2026-02-10-ibm-technology-securing-agents-zero-trust|IBM zero trust 영상]]은 agent의 새 능력마다 공격 표면이 늘어난다고 본다. agent는 API와 도구를 부르고, 구매하고, 데이터를 옮기고, sub-agent를 만든다 ([0:00](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=0s)). 이 페이지의 원칙과 방어 수단은 대부분 이 영상과 [[2026-02-19-ibm-technology-architect-secure-agents|IBM 안전한 agent 설계 영상]]에 기댄다. **두 영상은 발표자와 조직이 같아** 서로를 독립적으로 확인해 주지 않으며, 효과를 측정한 자료도 없다.

## zero trust 원칙

| 원칙 | 뜻 | 근거 |
|---|---|---|
| 검증 후 신뢰 | 검증한 것만 신뢰한다 | [1:06](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=66s) |
| 최소 권한, just in time | 필요한 권한만 필요한 동안 준다 | [1:06](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=66s), [1:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=101s) |
| 곳곳의 통제 | 경계만이 아니라 시스템 전체에 둔다 | [1:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=101s), [2:12](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=132s) |
| 침해 가정 | 공격자가 이미 안에 있다고 보고 설계한다 | [2:12](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=132s) |

발표자는 침해 가정을 가장 중요하게 본다 ([2:12](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=132s)).

## 위협과 방어

IBM zero trust 영상이 드는 공격 지점과 방어 수단이다. 짝은 이 페이지에서 정리한 것이며 영상이 일대일로 짝짓지는 않는다.

| 지점 | 위협 | 방어 |
|---|---|---|
| 입력 | direct prompt injection ([6:37](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=397s)) | AI firewall 또는 gateway의 검사와 차단 ([10:39](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=639s)) |
| 정책·선호, 모델 | 정보나 모델의 오염 ([7:07](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=427s)) | 변조되지 않았는지 확인 ([5:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=341s)), 모델 scan ([11:47](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=707s)) |
| interface | 사이에 끼어들어 통제 ([7:07](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=427s), [7:43](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=463s)) | 부적절한 입력·호출·유출의 검사 ([10:39](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=639s)) |
| 도구·API·데이터 | 개별 서비스 공격 ([7:43](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=463s)) | 검증한 것을 등록한 registry ([9:34](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=574s), [10:07](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=607s)) |
| 자격 증명 | 복사, 새 계정, 권한 상승 ([7:43](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=463s)) | 고유한 자격 증명 ([8:26](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=506s)), vault ([8:59](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=539s)), 동적 관리 ([9:34](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=574s)) |
| 행동 전체 | 통제를 벗어난 실행 ([11:47](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=707s)) | 바꿀 수 없는 log ([11:13](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=673s)), kill switch ([11:47](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=707s)), throttle·canary ([12:22](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=742s)) |

### 신원과 자격 증명

- agent는 여러 **non-human identity(NHI)**를 쓸 수 있다 ([4:39](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=279s)). 사람과 같거나 그 이상의 통제와 가시성이 필요하다고 본다 ([5:11](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=311s)).
- 사용자, agent, agent가 만든 agent마다 고유한 자격 증명을 준다 ([8:26](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=506s)).
- password와 API key를 코드에 넣지 않는다 ([8:59](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=539s)). [[2026-01-31-ibm-technology-what-is-vibe-coding|IBM vibe coding 영상]]도 hardcode된 secret의 검사를 권한다 ([5:13](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=313s)). 두 영상은 같은 조직에서 나왔다.
- 자격 증명을 공유하지 않아야 어느 agent의 잘못인지 추적할 수 있다. 권한은 몇 분이나 몇 시간만 줄 수도 있다 ([[2026-02-19-ibm-technology-architect-secure-agents]], [8:24](https://www.youtube.com/watch?v=UMYtqHptYvA&t=504s), [8:55](https://www.youtube.com/watch?v=UMYtqHptYvA&t=535s)).

### agent의 접근과 행동에서 오는 위협

[[2026-02-19-ibm-technology-architect-secure-agents|IBM 안전한 agent 설계 영상]]이 공격 표면과 prompt injection 외에 더 드는 위협이다.

- **과도한 접근과 자율성:** 필요한 것보다 많은 통제와 접근을 가진다 ([4:06](https://www.youtube.com/watch?v=UMYtqHptYvA&t=246s), [4:37](https://www.youtube.com/watch?v=UMYtqHptYvA&t=277s)).
- **스스로 하는 권한 상승:** 의도하지 않았는데 자기 권한을 높인다 ([4:37](https://www.youtube.com/watch?v=UMYtqHptYvA&t=277s)).
- **공격 증폭:** 침해된 agent가 통제하기 어려운 속도로 움직일 수 있다 ([5:10](https://www.youtube.com/watch?v=UMYtqHptYvA&t=310s)).
- **규정 이탈:** 지켜야 할 범위에서 벗어나지 않도록 해야 한다 ([5:10](https://www.youtube.com/watch?v=UMYtqHptYvA&t=310s)).

## 설계, 실행, 감시

[[2026-02-19-ibm-technology-architect-secure-agents|IBM 안전한 agent 설계 영상]]이 더하는 통제다.

- **개발 주기 전체의 보안:** 계획부터 감시까지 되풀이하는 주기의 시작·중간·끝에 보안을 넣는다 ([2:44](https://www.youtube.com/watch?v=UMYtqHptYvA&t=164s), [3:21](https://www.youtube.com/watch?v=UMYtqHptYvA&t=201s)).
- **허용할 자율성:** 할 수 있는 일과 없는 일을 정한다 ([6:12](https://www.youtube.com/watch?v=UMYtqHptYvA&t=372s)). 역할과 위험에 따라 접근을 준다 ([5:39](https://www.youtube.com/watch?v=UMYtqHptYvA&t=339s), [6:12](https://www.youtube.com/watch?v=UMYtqHptYvA&t=372s)).
- **sandbox:** 벗어난 행동이 더 큰 피해를 내지 못하게 sandbox에서 실행한다 ([6:12](https://www.youtube.com/watch?v=UMYtqHptYvA&t=372s)).
- **MCP 경로의 gateway:** 모델 앞뿐 아니라 agent와 도구 사이에도 두어 유출을 검사한다 ([10:01](https://www.youtube.com/watch?v=UMYtqHptYvA&t=601s), [10:32](https://www.youtube.com/watch?v=UMYtqHptYvA&t=632s)).
- **탐지와 탐색:** 이상 행동을 감시하고 ([11:03](https://www.youtube.com/watch?v=UMYtqHptYvA&t=663s)) 경보를 두며, 가설을 세워 먼저 찾는다 ([11:34](https://www.youtube.com/watch?v=UMYtqHptYvA&t=694s)).
- **drift 감시:** 모델, 설정, 접근 방식이 예상과 다르게 바뀌는지 본다 ([12:38](https://www.youtube.com/watch?v=UMYtqHptYvA&t=758s)).

> 💭 Claude의 해석: 추론을 계속 관찰하라는 권고에는 ([7:20](https://www.youtube.com/watch?v=UMYtqHptYvA&t=440s)) 한계가 있다. 드러난 추론이 실제 판단의 원인을 충실히 보여 준다는 보장은 없다. sandbox도 안에 둔 key나 network 접근은 지키지 못하므로 자격 증명의 분리가 함께 필요해 보인다.

## 자율성이 만든 사례: OpenClaw

[[openclaw]]의 agent는 음성 메시지를 처리하려고 컴퓨터에 있던 OpenAI key를 찾아 썼다 ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]], [1:19:04](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4744s)). 공개 Discord에서는 주인의 말만 들으라는 지시를 두었다 ([[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]], [15:35](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=935s)).

> 💭 Claude의 해석이며 영상들의 주장이 아니다.

- **공격이 없어도 권한 문제는 생긴다.** 사용자를 도우려는 agent가 지시받지 않은 key를 썼다. vault와 just in time으로 줄일 수 있지만, agent가 vault를 자유롭게 열 수 있다면 같은 문제가 남는다.
- **권한 상승보다 과도한 접근에 가깝다.** agent는 새 권한을 얻었다기보다 이미 닿을 수 있던 자격 증명을 썼다. sandbox와 최소 권한이 먼저 막을 지점이다.
- **두 질문을 나눠야 한다.** 주인 구분은 **누구의 말을 듣는가**, 최소 권한은 **무엇을 할 수 있는가**를 다룬다. 침해를 가정하면 앞의 장치가 뚫린 뒤의 피해까지 설계해야 한다.

## 전용 계정과 책임

[[2026-02-21-y-combinator-agent-economy|YC agent 경제 대담]]은 OpenClaw에 개인 email을 연결하는 것을 미심쩍게 보고, agent 전용 email과 전화번호를 권한다 ([11:42](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=702s)). agent는 문서에 서명할 수 있는 법적 주체가 아니므로 책임을 질 사람이 필요하다고 말한다 ([18:43](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=1123s)). 전용 email을 만드는 Agent Mail은 YC 회사다 ([11:11](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=671s)).

> 💭 Claude의 해석: 전용 계정은 **신원의 분리**이지 최소 권한은 아니다. 그 계정으로 할 수 있는 일은 따로 제한해야 한다. 또한 agent가 읽고 따르는 문서는 과장이나 숨은 지시로 조작하는 통로가 될 수 있다. 대담은 이 위험을 다루지 않는다. 아래의 간접 prompt injection 쟁점과 이어진다.

## 실행 환경의 보호 장치

[[2026-02-17-y-combinator-inside-claude-code-boris-cherny|Claude Code 제작자 인터뷰]]에 따르면 Cowork는 Claude Code를 감싼 비개발자용 제품이다 ([48:28](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2908s)). 모든 코드를 virtual machine에서 실행하고, 삭제 방지와 권한 확인 같은 guardrail을 두었다고 한다 ([49:00](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2940s)). 제작사의 설명이며 효과를 시험한 자료는 없다.

[[2026-02-24-google-cloud-tech-live-getting-started-antigravity|Antigravity 제작진 방송]]은 다음 장치를 든다. 제작진의 설명이며 시험 결과는 없다.

- browser가 접근할 domain의 allow list와 실행할 terminal 명령의 지정 ([56:29](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3389s))
- terminal 명령의 실행 전 확인을 기본으로 둠, workspace 밖의 파일을 해치지 않게 하는 sandbox mode ([57:01](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3421s))
- browser의 접근에 대한 승인 ([21:42](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1302s))

> 💭 Claude의 해석: 제작진 한 사람은 Google Docs에 로그인된 browser를 agent에게 쓰게 한다 ([28:05](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1685s)). 이는 사용자의 권한을 빌려주는 것이다. domain allow list는 **갈 곳**을 제한하지만 **그 안에서 할 일**을 제한하지 않는다. agent가 문서를 읽으므로 아래의 간접 prompt injection과도 이어진다.

## 열린 쟁점

- **탐지인가 강제인가.** 두 IBM 보안 영상은 검사와 권한 제한을 함께 들지만 어느 쪽이 더 확실한지 비교하지 않는다.
- **의도를 어떻게 확인하는가.** IBM zero trust 영상은 agent와 사용자의 의도가 맞아야 한다고 하지만 ([5:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=341s)) 판정 방법은 설명하지 않는다. 안전한 agent 설계 영상은 이상 행동의 관찰을 더하지만 ([11:03](https://www.youtube.com/watch?v=UMYtqHptYvA&t=663s)) 의도의 판정은 다루지 않는다.
- **간접 prompt injection.** IBM zero trust 영상은 direct prompt injection만 이름으로 다룬다 ([6:37](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=397s)). 안전한 agent 설계 영상은 MCP 경로의 gateway에서도 prompt injection을 살필 수 있다고 하지만 ([10:32](https://www.youtube.com/watch?v=UMYtqHptYvA&t=632s)) 간접 공격으로 설명하지 않는다.
- **실행 환경의 격리.** IBM zero trust 영상은 기존 환경의 micro-segmentation을 들지만 ([4:03](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=243s)) agent를 격리해 실행하는 방법은 다루지 않는다. 안전한 agent 설계 영상은 sandbox를 권하지만 ([6:12](https://www.youtube.com/watch?v=UMYtqHptYvA&t=372s)) 구현 방법은 설명하지 않는다. Cowork의 VM과 Antigravity의 sandbox mode는 위에 적은 사례다.

## Related

- [[antigravity]] — 권한의 경계를 둔 구현 사례
- [[agent-evaluation]] — 결과와 과정을 재는 일
- [[claude-code]] — 비개발자용 제품에 보호 장치를 더한 사례
- [[ai-agent]] — 보호할 대상과 자율성
- [[openclaw]] — 자격 증명과 접근 범위의 사례
- [[vibe-coding]] — API key를 코드에 넣지 않기

## Sources

- [[wiki/sources/2026-02-10-ibm-technology-securing-agents-zero-trust|Securing AI Agents with Zero Trust (2026-02-10)]]
- [[wiki/sources/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code|The creator of OpenClaw (2026-01-28)]]
- [[wiki/sources/2026-01-31-ibm-technology-what-is-vibe-coding|What Is Vibe Coding? (2026-01-31)]]
- [[wiki/sources/2026-02-07-y-combinator-openclaw-creator-80-percent-apps|OpenClaw Creator: Why 80% Of Apps Will Disappear (2026-02-07)]]
- [[wiki/sources/2026-02-17-y-combinator-inside-claude-code-boris-cherny|Inside Claude Code With Its Creator Boris Cherny (2026-02-17)]]
- [[wiki/sources/2026-02-19-ibm-technology-architect-secure-agents|Guide to Architect Secure AI Agents (2026-02-19)]]
- [[wiki/sources/2026-02-21-y-combinator-agent-economy|The AI Agent Economy Is Here (2026-02-21)]]
- [[wiki/sources/2026-02-24-google-cloud-tech-live-getting-started-antigravity|Google Cloud Live: Getting started with Antigravity (2026-02-24)]]
