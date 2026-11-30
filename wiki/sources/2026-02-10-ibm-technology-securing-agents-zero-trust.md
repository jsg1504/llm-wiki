---
title: "Securing AI Agents with Zero Trust"
type: source
created: 2026-11-30
updated: 2026-12-01
source_file: ../../raw/videos/2026-02-10-ibm-technology-securing-agents-zero-trust.md
source_url: https://www.youtube.com/watch?v=d8d9EZHU7fw
author: IBM Technology
source_date: 2026-02-10
tags: [video, agent-security, zero-trust, non-human-identity, prompt-injection]
status: mature
---

# Securing AI Agents with Zero Trust

> zero trust 원칙을 agent에 적용해 위협 지점과 방어 수단을 설명하는 입문 영상.

## Context

- IBM Technology 채널, 13:32. 설명란의 발표자는 Jeff Crume이며, 본인을 cybersecurity architect라고 소개한다 ([0:33](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=33s)).
- **이해관계:** 설명란에서 IBM의 보안 제품이 포함된 자격증과 zero trust 자료를 안내한다. 본문은 특정 제품을 권하지 않으며, zero trust라는 말이 판매에 남용됐다고 인정한다 ([0:33](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=33s)).
- **근거:** 원칙과 구조의 설명이다. 사고 사례, 방어 효과, 비용을 측정한 자료는 없다.
- 게시자 제공 영어 자막(`en`)을 근거로 했다. 화면의 그림은 쓰지 않았다.

## Key Claims

1. **능력이 늘면 공격 표면도 는다.** agent는 API와 도구를 부르고, 구매하고, 데이터를 옮기고, sub-agent를 만든다 ([0:00](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=0s)).
2. **검증한 뒤에 신뢰한다** ([1:06](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=66s)). 접근 권한은 필요한 것만, 필요할 때만, 필요한 동안만 준다 ([1:06](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=66s), [1:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=101s)).
3. **통제를 경계에만 두지 않는다** ([1:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=101s), [2:12](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=132s)).
4. **이미 침해됐다고 가정한다.** 발표자가 가장 중요하게 보는 원칙이다 ([2:12](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=132s)).
5. **agent에는 기존 통제에 더할 것이 있다.** agent는 여러 non-human identity(NHI)를 쓸 수 있고 ([4:39](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=279s)), 사람과 같거나 그 이상의 통제와 가시성이 필요하다고 본다 ([5:11](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=311s)). 도구와 데이터를 보호하고 ([5:11](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=311s), [5:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=341s)), agent의 의도가 사용자의 의도와 맞는지 봐야 한다 ([5:41](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=341s)).
6. **공격 지점이 많다.** direct prompt injection ([6:37](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=397s)), 정책·선호 정보나 모델의 오염과 interface에 끼어들기 ([7:07](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=427s)), API·데이터·도구·agent 공격과 자격 증명의 복사·권한 상승 ([7:43](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=463s))을 든다.
7. **자격 증명은 동적으로 관리한다.** 사용자와 agent, agent가 만든 agent마다 고유한 자격 증명을 준다 ([8:26](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=506s)). password와 API key를 코드에 넣지 않고 vault에 둔다 ([8:59](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=539s)). 정적 자격 증명을 쓰지 않는다 ([9:34](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=574s)).
8. **검증한 도구를 registry에 둔다** ([9:34](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=574s), [10:07](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=607s)).
9. **AI firewall 또는 gateway로 검사하고 막는다.** 부적절한 입력, prompt injection, 정보 유출, 부적절한 호출을 본다 ([10:39](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=639s)).
10. **추적하고 scan한다.** 바꿀 수 없는 log를 남기고 환경 전체를 살핀다 ([11:13](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=673s)). network, endpoint, AI 모델의 scan 도구를 든다 ([11:47](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=707s)).
11. **사람이 멈출 수 있어야 한다.** human in the loop와 kill switch ([11:47](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=707s)), throttle과 canary deployment ([12:22](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=742s))를 든다.

## Connections

- [[2026-02-21-y-combinator-agent-economy]] — agent 전용 계정의 사례
- [[2026-02-19-ibm-technology-architect-secure-agents]] — 같은 발표자의 후속 영상
- [[2026-02-17-y-combinator-inside-claude-code-boris-cherny]] — 실행 환경의 보호 장치 사례
- [[agent-security]] — 원칙, 위협, 방어 수단
- [[ai-agent]] — 자율성과 권한
- [[openclaw]] — 자격 증명과 접근 범위의 사례
- [[vibe-coding]] — API key를 코드에 넣지 않기
- [[2026-01-31-ibm-technology-what-is-vibe-coding]] — secret 검사
- [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]] — API key 일화, 공개 Discord
- [[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]] — 주인의 말만 듣게 하기
- [[glossary]] — NHI, prompt injection, zero trust

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- **OpenClaw에 대입하면 빈틈이 보인다.** 컴퓨터에 있던 key를 찾아 쓴 일은 공격이 없어도 일어났다. vault와 just in time으로 줄일 수 있지만, agent가 vault를 자유롭게 열 수 있다면 같은 문제가 남는다.
- **누구의 말을 듣는가와 무엇을 할 수 있는가는 다르다.** 주인 구분은 앞의 문제를, 최소 권한은 뒤의 문제를 다룬다.
- **탐지와 강제는 다르다.** prompt injection 검사는 놓칠 수 있고, 권한 제한은 통과한 공격의 피해를 줄인다. 영상은 둘을 비교하지 않는다.
- **의도 확인의 방법이 비어 있다.** 의도를 어떻게 판정하는지 설명하지 않는다.
- **간접 prompt injection은 이름으로 다루지 않는다.** 외부 내용에 숨은 지시는 direct injection과 경로가 다르다.
- **모순은 없다.** OpenClaw의 공개 Discord 연결은 권고와 어긋나는 행동이지, 안전하다는 주장이 아니다. 제작자도 "absolutely insane"이라고 했다 ([1:26:00](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5160s)).

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=d8d9EZHU7fw)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-02-10-ibm-technology-securing-agents-zero-trust.md)
