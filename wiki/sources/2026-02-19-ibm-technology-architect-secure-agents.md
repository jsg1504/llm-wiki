---
title: "Guide to Architect Secure AI Agents: Best Practices for Safety"
type: source
created: 2026-11-30
updated: 2026-12-01
source_file: ../../raw/videos/2026-02-19-ibm-technology-architect-secure-agents.md
source_url: https://www.youtube.com/watch?v=UMYtqHptYvA
author: IBM Technology
source_date: 2026-02-19
tags: [video, agent-security, devsecops, sandbox, rbac, mcp]
status: mature
---

# Guide to Architect Secure AI Agents: Best Practices for Safety

> agent의 위협을 정리하고 제약·권한·sandbox, 개발 주기 전체의 보안, gateway와 감시를 권하는 입문 영상.

## Context

- IBM Technology 채널, 13:44. 설명란의 발표자는 Jeff Crume이다.
- **이해관계:** IBM과 Anthropic이 낸 guide를 소개하며 ([0:30](https://www.youtube.com/watch?v=UMYtqHptYvA&t=30s), [1:06](https://www.youtube.com/watch?v=UMYtqHptYvA&t=66s)), 설명란에서 IBM watsonx 자격증을 안내한다. 이 페이지를 쓴 Claude는 Anthropic이 만든 모델이다.
- **독립성:** [[2026-02-10-ibm-technology-securing-agents-zero-trust]]와 발표자·조직이 같다. 겹치는 권고는 독립된 확인으로 세지 않는다.
- **근거:** 원칙의 설명이다. 사고 사례, 방어 효과, 비용을 측정한 자료는 없다. prompt injection이 "number one attack type"이라는 순위도 ([4:37](https://www.youtube.com/watch?v=UMYtqHptYvA&t=277s)) 출처를 밝히지 않는다. guide 원문은 확인하지 않았다.
- 게시자 제공 영어 자막(`en`)을 근거로 했다. 화면의 그림은 쓰지 않았다.

## Key Claims

1. **agent는 상황을 파악하고 목표와 제약을 추론해 도구로 행동한다.** "models, using tools in a loop"라는 정의도 소개하고, 사람의 개입 없이 자율적으로 할 수 있다고 한다 ([0:00](https://www.youtube.com/watch?v=UMYtqHptYvA&t=0s)).
2. **결정론에서 확률로 옮겨간다.** 같은 입력에도 다른 결정을 할 수 있고 ([1:22](https://www.youtube.com/watch?v=UMYtqHptYvA&t=82s)), 상호작용과 사람의 feedback으로 행동이 바뀐다고 본다 ([1:54](https://www.youtube.com/watch?v=UMYtqHptYvA&t=114s)).
3. **evaluation first로 바뀐다** ([1:54](https://www.youtube.com/watch?v=UMYtqHptYvA&t=114s)). 구현의 세부보다 결과를 재고 목표에 가까워지는지 본다 ([2:26](https://www.youtube.com/watch?v=UMYtqHptYvA&t=146s)).
4. **개발 주기 전체에 보안을 둔다.** 계획, 코딩, 테스트, 디버깅, 배포, 감시를 되풀이하고 ([2:44](https://www.youtube.com/watch?v=UMYtqHptYvA&t=164s)), 시작·중간·끝에 보안을 넣는 DevSecOps를 권한다 ([3:21](https://www.youtube.com/watch?v=UMYtqHptYvA&t=201s)).
5. **위협이 넓다.** AI와 MCP를 통한 공격 ([4:06](https://www.youtube.com/watch?v=UMYtqHptYvA&t=246s)), 과도한 접근과 자율성 ([4:06](https://www.youtube.com/watch?v=UMYtqHptYvA&t=246s), [4:37](https://www.youtube.com/watch?v=UMYtqHptYvA&t=277s)), 스스로 하는 권한 상승, 데이터 유출, prompt injection ([4:37](https://www.youtube.com/watch?v=UMYtqHptYvA&t=277s)), 공격 증폭과 규정 이탈 ([5:10](https://www.youtube.com/watch?v=UMYtqHptYvA&t=310s))을 든다.
6. **제약하고 권한을 두고 sandbox에서 실행한다** ([5:39](https://www.youtube.com/watch?v=UMYtqHptYvA&t=339s), [6:12](https://www.youtube.com/watch?v=UMYtqHptYvA&t=372s)). 역할에 따른 접근 통제와 함께 위험에 따른 접근 통제를 말한다 ([5:39](https://www.youtube.com/watch?v=UMYtqHptYvA&t=339s), [6:12](https://www.youtube.com/watch?v=UMYtqHptYvA&t=372s)).
7. **설계 원칙을 둔다.** 허용할 자율성 ([6:12](https://www.youtube.com/watch?v=UMYtqHptYvA&t=372s)), 도구의 상호운용과 위험의 파악, secure by design, 사업 목표와의 일치 ([6:47](https://www.youtube.com/watch?v=UMYtqHptYvA&t=407s)), 위험의 완화, 추론의 지속적인 관찰 ([7:20](https://www.youtube.com/watch?v=UMYtqHptYvA&t=440s)), 최소 권한과 human in the loop ([7:52](https://www.youtube.com/watch?v=UMYtqHptYvA&t=472s))를 든다.
8. **신원과 자격 증명을 공유하지 않는다.** agent마다 고유한 자격 증명을 두어 누가 잘못했는지 추적한다 ([8:24](https://www.youtube.com/watch?v=UMYtqHptYvA&t=504s), [8:55](https://www.youtube.com/watch?v=UMYtqHptYvA&t=535s)). 권한은 몇 분이나 몇 시간만 줄 수도 있다 ([8:55](https://www.youtube.com/watch?v=UMYtqHptYvA&t=535s)). 역할을 주고 감사한다 ([9:28](https://www.youtube.com/watch?v=UMYtqHptYvA&t=568s)).
9. **gateway를 모델 앞과 MCP 경로에 둔다.** 사용자 입력에서 정책과 prompt injection을 보고 ([10:01](https://www.youtube.com/watch?v=UMYtqHptYvA&t=601s)), MCP 호출로 나오는 데이터의 유출을 검사한다 ([10:32](https://www.youtube.com/watch?v=UMYtqHptYvA&t=632s)).
10. **감시하고 먼저 찾는다.** 실시간 감시와 이상 행동의 파악 ([11:03](https://www.youtube.com/watch?v=UMYtqHptYvA&t=663s)), 경보와 threat hunting ([11:34](https://www.youtube.com/watch?v=UMYtqHptYvA&t=694s)), 위험 평가 ([12:05](https://www.youtube.com/watch?v=UMYtqHptYvA&t=725s)), 모델·설정·접근 방식의 변화 ([12:38](https://www.youtube.com/watch?v=UMYtqHptYvA&t=758s))를 든다.

## Connections

- [[2026-02-24-google-cloud-tech-live-getting-started-antigravity]] — sandbox와 권한의 구현 사례
- [[agent-security]] — 위협, 통제, 개발 주기, 감시
- [[agent-evaluation]] — evaluation first
- [[ai-agent]] — 정의와 확률적 결정
- [[openclaw]] — 과도한 접근에 대입할 사례
- [[2026-02-10-ibm-technology-securing-agents-zero-trust]] — 같은 발표자의 앞선 영상
- [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]] — 도구 선택을 강조하는 평가
- [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]] — API key 일화
- [[glossary]] — DevSecOps, drift, RBAC, sandbox

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- **key 일화는 과도한 접근에 더 가깝다.** OpenClaw는 새 권한을 얻었다기보다 이미 닿을 수 있던 자격 증명을 썼다 ([1:19:04](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4744s)). sandbox와 최소 권한이 먼저 막을 지점이다.
- **sandbox도 안에 둔 것은 지키지 못한다.** key와 network 접근이 안에 있으면 유출될 수 있어, 격리와 자격 증명의 분리가 함께 필요해 보인다.
- **결과와 과정의 평가가 모두 필요하다.** 맞는 결과가 허용되지 않은 경로로 나올 수 있다. [[agent-evaluation]] 참조.
- **추론의 관찰에는 한계가 있다.** 드러난 추론이 실제 판단의 원인을 충실히 보여 준다는 보장은 없다.
- **적응은 모든 agent의 속성이 아니다.** 배포 뒤 학습하지 않는 agent도 있다.
- **모순은 없다.** 사람의 개입 없이 움직인다는 능력의 설명 ([0:00](https://www.youtube.com/watch?v=UMYtqHptYvA&t=0s))과 human in the loop의 권고 ([7:52](https://www.youtube.com/watch?v=UMYtqHptYvA&t=472s))는 함께 성립한다.

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=UMYtqHptYvA)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-02-19-ibm-technology-architect-secure-agents.md)
