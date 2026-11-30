---
title: "Inside Claude Code With Its Creator Boris Cherny"
type: source
created: 2026-11-30
updated: 2026-12-01
source_file: ../../raw/videos/2026-02-17-y-combinator-inside-claude-code-boris-cherny.md
source_url: https://www.youtube.com/watch?v=PQU9o_5rHC4
author: Y Combinator
source_date: 2026-02-17
tags: [video, interview, claude-code, product, multi-agent, auto-caption]
status: mature
---

# Inside Claude Code With Its Creator Boris Cherny

> Claude Code 제작자가 제품의 유래, 미래의 모델에 맞춰 만드는 원칙, 최소한의 지침, 여러 agent의 사용, 코딩의 전망을 말하는 YC 인터뷰.

## Context

- Y Combinator의 Lightcone, 50:10. 게스트는 Boris Cherny다 (설명란).
- **이해관계:** 제작자가 자기 제품과 회사를 말한다. 진행자들도 사용자이며 ([1:00](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=60s)) 반론이 거의 없다. 중간의 YC 지원 광고는 쓰지 않았다.
- **정리한 쪽의 이해관계:** 이 페이지를 쓴 Claude는 Anthropic이 만든 모델이며 Claude Code에서 실행됐다. transcript에 없는 제품 지식은 더하지 않았다.
- **생산성 수치:** 한 해 동안 engineer당 약 70%, Claude Code가 나온 뒤 150% 늘었다고 한다 ([40:31](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2431s), [41:02](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2462s)). Anthropic의 자체 집계이고 PR 수가 기준이다. commit과 그 수명 등으로 대조했다고 하지만 자료는 제시하지 않는다.
- **쓰지 않은 수치:** 진행자가 전한 1,000배와 게스트가 전한 외부 통계(70%, 4%)는 원문을 확인하지 못해 근거로 쓰지 않는다.
- 자동 자막(`en-orig`)이다. "Quad Code"와 "Cloud Code"는 제목과 설명란으로 Claude Code를 확인했다. 모델 버전과 "Asauna"는 (자막 확인 필요)로 표시했다.

## Key Claims

1. **Claude Code는 우연히 시작됐다.** API를 이해하려고 terminal chat 앱을 만들었고 ([3:39](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=219s)), terminal을 고른 것은 UI를 만들 필요가 없어서였다 ([4:09](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=249s)). 처음 준 도구는 bash였고 ([4:40](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=280s)), 모델이 도구를 쓰고 싶어 한다고 느꼈다 ([5:10](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=310s)).
2. **6개월 뒤의 모델에 맞춰 만든다** ([2:15](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=135s), [37:36](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2256s)). 모델 주변의 scaffolding은 성능을 10~20%쯤 올릴 수 있지만 다음 모델이 그 이득을 지운다고 본다 ([8:12](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=492s), [38:37](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2317s)). 6개월 전의 코드는 남아 있지 않다고 말한다 ([39:07](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2347s), [39:38](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2378s)).
3. **latent demand를 따른다.** 사람들이 이미 하려는 일을 쉽게 만든다 ([28:40](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1720s), [29:11](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1751s)). 사용자가 모델에 읽히던 markdown 파일에서 CLAUDE.md가 나왔다 ([7:40](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=460s)). 모델이 하려는 일도 같은 방식으로 본다 ([30:58](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1858s), [31:29](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1889s)).
4. **지침은 최소로 둔다.** 개인 CLAUDE.md는 두 줄이다 ([9:01](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=541s)). 나머지는 codebase에 넣은 팀 파일에 두고, PR에서 막을 수 있던 실수를 보면 더한다 ([9:31](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=571s)). 팀 파일은 몇천 token쯤이며, 너무 길어지면 지우고 필요한 것만 다시 더하라고 한다 ([10:03](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=603s)).
5. **plan mode는 많이 쓰지만 수명이 짧다고 본다.** 코딩하지 말라는 한 문장을 prompt에 더하는 것이 전부다 ([25:12](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1512s)). session의 약 80%를 plan mode로 시작한다 ([26:45](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1605s)). 최근 모델(버전은 자막 확인 필요)은 계획이 좋으면 거의 그대로 실행해, 지켜볼 일이 계획 앞으로 옮겨갔다고 한다 ([27:16](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1636s)).
6. **여러 agent는 섞이지 않은 context를 쓴다.** 새 context window를 가진 agent를 알맞게 배치하면 더 큰 것을 만든다고 본다 ([21:51](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1311s), [22:22](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1342s)). plugins 기능은 agent 무리가 며칠 동안 사람의 개입이 거의 없이 만들었다고 한다 ([22:22](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1342s)). engineer가 spec을 주고 "Asauna" board(자막 확인 필요)를 쓰게 했다 ([22:54](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1374s)).
7. **subagent는 재귀적인 Claude Code다** ([23:25](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1405s)). 난도에 따라 3, 5, 10개로 병렬 조사를 시킨다 ([24:21](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1461s)).
8. **검증 도구를 먼저 준다.** 한 engineer는 기능을 넣기 전에 Claude Code가 임의의 도구를 시험할 수 있게 하는 PR을 먼저 올리고, 도구는 Claude가 쓰게 했다 ([19:27](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1167s), [19:59](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1199s)).
9. **개발의 거의 모든 부분을 자동화한다고 말한다.** code review, security review, issue 분류, 운영 배포까지의 과정을 든다 ([19:59](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1199s)).
10. **beginner mindset을 권한다.** 모델이 나아지면 오래된 의견이 맞지 않게 된다 ([15:44](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=944s), [16:14](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=974s)). agent가 할 수 있는 일은 모델마다 바뀐다 ([14:38](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=878s)).
11. **시제품을 많이 만든다.** 20개를 연달아 만들어 고르는 데 몇 시간이면 된다고 한다 ([37:06](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2226s)).
12. **코딩은 모두에게 풀리고 역할이 넓어진다고 전망한다.** software engineer라는 직함이 사라지기 시작하고 ([44:47](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2687s)), spec 작성과 사용자와의 대화도 맡는다고 본다 ([44:47](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2687s)). 더 나아간 경우의 재귀적 자기 개선과 악용 위험도 말한다 ([45:18](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2718s), [45:48](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2748s)).
13. **비개발자용 제품에는 보호 장치를 더했다.** Cowork는 Claude Code를 감싼 것이며 ([48:28](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2908s)), 코드를 VM에서 실행하고 삭제 방지와 권한 확인을 둔다 ([49:00](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2940s)).

## Connections

- [[2026-02-24-google-cloud-tech-live-getting-started-antigravity]] — planning을 기본으로 두는 다른 제품
- [[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit]] — 다른 회사의 병렬 구현과 역할
- [[2026-02-21-y-combinator-agent-economy]] — agent의 관점에서 만들라는 권고
- [[claude-code]] — 제품의 유래와 원칙
- [[context-engineering]] — 최소한의 지침, scaffolding
- [[agentic-engineering]] — plan mode와 spec
- [[ai-agent]] — 분리된 context와 subagent
- [[closing-the-loop]] — 검증 도구를 먼저 주기
- [[software-engineering]] — 코딩과 역할의 전망
- [[agent-security]] — Cowork의 보호 장치
- [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]] — 지침 파일에 담을 것
- [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]] — 사전 설계에 대한 다른 사례
- [[2026-02-02-y-combinator-cursor-for-product-managers]] — 만들 것을 정하는 일과 역할
- [[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]] — 자동화에 대한 다른 전망
- [[2026-02-10-ibm-technology-securing-agents-zero-trust]] — 실행 환경의 통제
- [[glossary]] — latent demand, plan mode, scaffolding, subagent

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- **90%가 맞았다는 말은 범위를 봐야 한다.** Anthropic 코드의 90%라는 전망이 맞았다고 한 뒤 ([43:39](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2619s)), 전체는 팀에 따라 70~90%쯤이라고 말한다 ([43:39](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2619s), [44:11](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=2651s)). [[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]]의 진행자는 "대부분의 코드"에 대한 전망으로 전했으므로 ([57:07](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3427s)) 대상도 다르다.
- **PR 수는 생산량이지 가치가 아니다.** PR을 쉽게 만드는 도구의 효과를 PR 수로 재면 부풀 수 있다. 결함과 유지보수 비용은 나오지 않는다.
- **scaffolding이 사라진다는 말에는 범위가 있다.** 권한, 검증, log 같은 통제 장치는 모델이 좋아져도 필요할 수 있다. Cowork에도 보호 장치를 더했다.
- **plugins는 성공 사례 하나다.** 실패율과 비용, 사람이 고친 양이 없다.
- **plan mode의 수명 전망은 검증할 수 있다.** 이후의 Boris Cherny 영상에서 확인한다.
- **모순으로 등록하지 않았다.** 직함이 사라진다는 전망과 software engineering의 일이 남는다는 Booch의 주장은 대상이 다르다. plugins 사례는 긴 spec에 회의적인 Steinberger에 대한 반례가 될 수 있지만, Steinberger는 누군가에게 맞을 수 있다고도 했다 ([1:09:24](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4164s)).

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=PQU9o_5rHC4)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-02-17-y-combinator-inside-claude-code-boris-cherny.md)
