---
title: "OpenAI: How AI is reshaping the craft of building software - The Pragmatic Summit"
type: source
created: 2026-12-01
updated: 2026-12-01
source_file: ../../raw/videos/2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit.md
source_url: https://www.youtube.com/watch?v=Bo6Gtq3nMXc
author: The Pragmatic Engineer
source_date: 2026-02-23
tags: [video, interview, codex, openai, software-engineering, auto-caption]
status: mature
---

# OpenAI: How AI is reshaping the craft of building software

> OpenAI의 두 책임자가 Codex로 바뀐 일하는 방식, 옮겨 가는 병목, 신입과 역할, 앞으로의 전망을 말하는 무대 대담.

## Context

- The Pragmatic Summit 무대 대담, 30:34. 발표자는 Tibo Sottiaux(Head of Engineering, Codex)와 Vijaye Raji(CTO of Applications)다 (설명란).
- 자동 자막(`en-orig`)이며 화자 표시가 없다. 문맥으로 분명할 때만 이름을 쓰고, 그 밖에는 발표자라 쓴다.
- **이해관계:** 자기 제품과 회사를 말하며 반론이 적다. 비용 질문에도 사용을 너무 일찍 제한하지 말라고 답한다 ([24:55](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1495s), [25:28](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1528s)). 사용량이 늘면 이익을 얻는 쪽의 권고다.
- **정리한 쪽의 이해관계:** 이 페이지를 쓴 Claude는 OpenAI의 경쟁사인 Anthropic이 만든 모델이며 Claude Code에서 실행됐다.
- **진행자의 단서:** OpenAI의 모든 engineer가 코드를 100% Codex로 쓰는 것은 아니며 ([2:32](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=152s)), Codex 팀이 앞서 있다고 한다 ([3:02](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=182s)). OpenAI 안에서는 token이 무제한이다 ([22:52](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1372s)).
- **근거:** 결함, 비용, 생산성을 측정한 자료는 없다. token 사용량과 "5배", "50배"는 근거로 쓰지 않았다.

## Key Claims

1. **Codex를 도구에서 teammate로 본다.** 도구, extension, agent를 거쳐 왔다고 한다 ([0:57](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=57s)).
2. **병목이 옮겨 간다.** Codex 팀의 병목은 코드 생성에서 code review로, 이제는 사용자 필요를 더 빨리 이해하는 일로 옮겨 갔다고 한다 ([3:46](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=226s)). 앞으로 통합과 배포, CI/CD도 병목이 될 것으로 본다 ([8:19](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=499s), [8:49](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=529s)).
3. **여러 구현을 병렬로 비교한다.** 예전에는 설계 문서에서 대안을 논의하고 버렸지만 ([6:45](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=405s)), 이제 여러 구현을 만들어 더 나은 것으로 좁힌다 ([7:16](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=436s)).
4. **밤새 스스로 시험한다.** Codex가 자율적으로 시험할 환경과 skill을 갖추고, QA를 loop로 돌려 regression을 표시한다 ([9:20](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=560s)).
5. **회의와 장애 대응에 쓴다.** 분석 회의의 질문에 Codex thread를 띄워 20분쯤 뒤 답을 받는다 ([10:52](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=652s), [11:24](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=684s)). on-call에서는 원인과 가장 빠른 복구 경로를 찾게 한다 ([11:24](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=684s)).
6. **신입을 뽑는다.** AI native한 세대로 기대한다 ([12:41](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=761s)). Codex 자체와 최근에 합류한 사람이 onboarding을 맡는다 ([14:16](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=856s), [14:46](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=886s)).
7. **기본기가 중요하다.** 전체 codebase와 architecture를 설계하고 code review를 하며, Codex에 모두 맡기고 눈감지는 않는다고 한다 ([15:50](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=950s)). 구조와 guardrail이 맞으면 신입도 매우 생산적이라고 본다 ([16:22](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=982s)). Vijaye Raji는 기본기와 제품 감각, stack을 오르내리며 문제를 푸는 능력이 남는다고 본다 ([16:39](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=999s), [17:40](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1060s), [18:11](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1091s)).
8. **역할의 경계가 흐려진다.** 디자이너 ([7:16](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=436s))와 product manager ([18:55](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1135s))도 코드를 쓴다. 사람이 쓰는 제품을 만드는 한 사람 디자이너와 product manager가 필요하고, 제품·디자인 감각을 대신할 것은 모르겠다고 한다 ([18:25](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1105s), [18:55](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1135s)).
9. **변화의 속도가 다르다.** 25년 동안 이런 것을 본 적이 없다고 한다 ([26:00](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1560s), [26:32](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1592s)).
10. **코드를 보지 않게 될 것이라 전망한다.** 여러 agent가 큰 목표에 협업하고 ([27:21](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1641s)), 올바름을 증명하거나 안전하게 제약하는 guardrail을 두어 ([27:51](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1671s)) 입출력만 볼 수 있게 된다고 본다 ([28:21](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1701s)).
11. **증상으로 디버깅하게 되는 것을 우려한다.** 복잡한 시스템일수록 디버깅이 어렵다고 말한다 ([28:52](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1732s)). 도구와 개발자가 증상으로 문제를 찾는 데 능해질 것이라고도 본다 ([29:25](https://www.youtube.com/watch?v=Bo6Gtq3nMXc&t=1765s)).

## Connections

- [[2026-02-24-google-cloud-tech-live-getting-started-antigravity]] — 과정보다 결과를 확인하는 방식
- [[agentic-engineering]] — 병렬 구현, 병목, 지금의 review와 전망
- [[closing-the-loop]] — 밤샘 QA
- [[agent-evaluation]] — 검증의 독립성
- [[software-engineering]] — 기본기, 역할, 디버깅
- [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]] — 코드 읽기
- [[2026-02-02-y-combinator-cursor-for-product-managers]] — 만들 것을 이해하는 병목
- [[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]] — 기본기와 추상화
- [[2026-02-17-y-combinator-inside-claude-code-boris-cherny]] — 시제품과 역할에 대한 다른 회사의 견해
- [[glossary]] — Codex

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- **무제한 token이 숨은 조건이다.** 병렬 구현과 밤샘 QA는 비용 제약이 있는 조직에 그대로 옮기기 어렵다.
- **현재와 전망을 나눠야 한다.** 지금은 review와 사람의 설계가 있고, 코드를 보지 않는 것은 전망이다.
- **입출력만 보는 검증은 loop의 한계를 물려받는다.** 명세에 없는 요구사항과 장기 유지보수는 드러나지 않을 수 있다.
- **밤샘 QA의 독립성은 알 수 없다.** 시험 기준을 누가 쓰는지 나오지 않는다.
- **대표성이 낮다.** 자사 모델을 만드는 회사의 앞선 팀이며, 신입 사례도 한 사람이다.
- **모순으로 등록하지 않았다.** [[2026-02-17-y-combinator-inside-claude-code-boris-cherny]]의 전망은 software engineer라는 직함에 대한 것이고, 이 영상은 사람 디자이너와 product manager의 필요를 말한다. 본 적 없는 속도와 [[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]]가 말한 반복된 위기감도 함께 성립한다.

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=Bo6Gtq3nMXc)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit.md)
