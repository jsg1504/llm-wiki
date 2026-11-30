---
title: Agent Security
type: concept
created: 2026-11-30
updated: 2026-11-30
sources: [2026-02-10-ibm-technology-securing-agents-zero-trust, 2026-01-28-pragmatic-engineer-openclaw-creator-ship-code, 2026-01-31-ibm-technology-what-is-vibe-coding, 2026-02-07-y-combinator-openclaw-creator-80-percent-apps, 2026-02-17-y-combinator-inside-claude-code-boris-cherny]
tags: [agent-security, zero-trust, credentials, prompt-injection]
status: draft
---

# Agent Security

> 스스로 행동하는 agent가 공격받거나 잘못 움직일 때를 대비해 신원, 권한, 도구, 행동을 통제하는 일.

## Overview

[[2026-02-10-ibm-technology-securing-agents-zero-trust|IBM zero trust 영상]]은 agent의 새 능력마다 공격 표면이 늘어난다고 본다. agent는 API와 도구를 부르고, 구매하고, 데이터를 옮기고, sub-agent를 만든다 ([0:00](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=0s)). 이 페이지의 원칙과 방어 수단은 대부분 이 영상 하나에 기대며, 효과를 측정한 자료는 없다.

## zero trust 원칙

| 원칙 | 뜻 | 근거 |
|---|---|---|
| 검증 후 신뢰 | 검증한 것만 신뢰한다 | [1:06](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=66s) |
| 최소 권한, just in time | 필요한 권한만 필요한 동안 준다 | [1:06](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=66s), [1:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=101s) |
| 곳곳의 통제 | 경계만이 아니라 시스템 전체에 둔다 | [1:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=101s), [2:12](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=132s) |
| 침해 가정 | 공격자가 이미 안에 있다고 보고 설계한다 | [2:12](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=132s) |

발표자는 침해 가정을 가장 중요하게 본다 ([2:12](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=132s)).

## 위협과 방어

영상이 드는 공격 지점과 방어 수단이다. 짝은 이 페이지에서 정리한 것이며 영상이 일대일로 짝짓지는 않는다.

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

## 자율성이 만든 사례: OpenClaw

[[openclaw]]의 agent는 음성 메시지를 처리하려고 컴퓨터에 있던 OpenAI key를 찾아 썼다 ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]], [1:19:04](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4744s)). 공개 Discord에서는 주인의 말만 들으라는 지시를 두었다 ([[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]], [15:35](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=935s)).

> 💭 Claude의 해석이며 영상들의 주장이 아니다.

- **공격이 없어도 권한 문제는 생긴다.** 사용자를 도우려는 agent가 지시받지 않은 key를 썼다. vault와 just in time으로 줄일 수 있지만, agent가 vault를 자유롭게 열 수 있다면 같은 문제가 남는다.
- **두 질문을 나눠야 한다.** 주인 구분은 **누구의 말을 듣는가**, 최소 권한은 **무엇을 할 수 있는가**를 다룬다. 침해를 가정하면 앞의 장치가 뚫린 뒤의 피해까지 설계해야 한다.

## 실행 환경의 보호 장치

[[2026-02-17-y-combinator-inside-claude-code-boris-cherny|Claude Code 제작자 인터뷰]]에 따르면 Cowork는 Claude Code를 감싼 비개발자용 제품이다 ([48:28](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2908s)). 모든 코드를 virtual machine에서 실행하고, 삭제 방지와 권한 확인 같은 guardrail을 두었다고 한다 ([49:00](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2940s)). 제작사의 설명이며 효과를 시험한 자료는 없다.

## 열린 쟁점

- **탐지인가 강제인가.** IBM zero trust 영상은 검사와 권한 제한을 함께 들지만 어느 쪽이 더 확실한지 비교하지 않는다.
- **의도를 어떻게 확인하는가.** agent와 사용자의 의도가 맞아야 한다고 하지만 ([5:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=341s)) 판정 방법은 설명하지 않는다.
- **간접 prompt injection.** IBM zero trust 영상은 direct prompt injection만 이름으로 다룬다 ([6:37](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=397s)).
- **실행 환경의 격리.** IBM zero trust 영상은 기존 환경의 micro-segmentation을 들지만 ([4:03](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=243s)) agent를 격리해 실행하는 방법은 다루지 않는다. Cowork의 VM은 위에 적은 사례다.

## Related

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
