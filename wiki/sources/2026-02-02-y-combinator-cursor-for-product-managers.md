---
title: "Cursor for Product Managers"
type: source
created: 2026-11-30
updated: 2026-12-01
source_file: ../../raw/videos/2026-02-02-y-combinator-cursor-for-product-managers.md
source_url: https://www.youtube.com/watch?v=iLP0YyNwpTc
author: Y Combinator
source_date: 2026-02-02
tags: [video, product-management, product-discovery, coding-agent, auto-caption]
status: mature
---

# Cursor for Product Managers

> 무엇을 만들지 정하는 과정을 돕는 AI-native 시스템에 기회가 있다고 보고, 이를 만드는 창업자를 찾는 YC의 제안 영상.

## Context

- Y Combinator 채널, 1:32. 자막과 설명란에 발표자 이름이 없다.
- **이해관계:** YC가 이 분야의 창업자를 찾는 영상이며, 설명란에서 YC Spring 2026 지원을 안내한다.
- **근거:** 사례와 측정값이 없고 제안하는 도구는 가상이다. 지원하는 시스템이 없다는 판단과 기회가 있다는 판단은 YC의 견해다.
- 자동 자막(`en-orig`). "Cloud Code"는 Claude Code로 보이지만 확정할 수 없다 (자막 확인 필요). 자막은 "hear from"에서 끝나 마지막 말이 빠진 것으로 보인다.

## Key Claims

1. **코드 작성은 제품 개발의 일부다.** Cursor와 "Cloud Code" (자막 확인 필요)는 만들 것이 분명해진 뒤에 도움이 된다. 가장 중요한 것은 무엇을 만들지 알아내는 일이라고 말한다 ([0:00](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=0s)).
2. **product management는 누가 하든 같은 활동이다.** 사용자와의 대화, 시장 이해, 피드백 종합, 풀 문제와 제품 동작의 결정을 든다. 창업자, engineer, product manager 중 누가 해도 활동은 같다고 본다 ([0:00](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=0s), [0:30](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=30s)).
3. **기존 산출물은 사람에게 의도를 전했다.** PRD, Figma mock, Jira ticket은 사람 engineer에게 의도를 전하려고 만든 것이다 ([0:30](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=30s)).
4. **전달 방식이 바뀌어야 한다고 본다.** agent가 구현의 첫 시도를 맡는 일이 늘수록 무엇을 만들지 정의하고 전달하는 방식이 바뀌어야 한다 ([1:02](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=62s)).
5. **product discovery의 전체 loop를 지원하는 시스템이 없다고 본다.** 팀들은 과정의 일부에서 따로따로 AI를 쓴다 ([0:30](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=30s)).
6. **가상의 도구를 제안한다.** 고객 인터뷰와 사용 데이터를 올리고 다음에 만들 것을 물으면, 기능 개요와 고객 피드백에 근거한 이유를 준다 ([0:30](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=30s)). UI·data model·workflow의 변경을 제안하고 coding agent가 처리할 수 있게 개발 작업을 나눈다 ([1:02](https://www.youtube.com/watch?v=iLP0YyNwpTc&t=62s)).

## Connections

- [[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit]] — 사용자 필요의 이해로 옮겨 간 병목
- [[2026-02-17-y-combinator-inside-claude-code-boris-cherny]] — 역할이 넓어진다는 전망
- [[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch]] — 코드 작성은 일의 일부라는 주장
- [[agentic-engineering]] — 구현에 앞서 무엇을 만들지 정하는 일
- [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]] — 원하는 것을 언제 알 수 있는지에 대한 다른 강조점
- [[software-engineering]] — 코드 작성보다 넓은 일
- [[glossary]] — PRD, product discovery

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- **spec 쟁점과 층위가 다르다.** 이 영상은 무엇을 왜 만들지를 다루고, [[agentic-engineering]]의 쟁점은 구현 전에 얼마나 설계할지를 다룬다. 둘은 작업 분해에서 만나지만, 영상이 상세한 spec을 먼저 쓰라고 주장하지는 않는다.
- **Peter Steinberger와는 강조점이 다르다.** Peter Steinberger는 만들기 전에는 무엇을 원하는지 알기 어렵다고 보고 ([1:13:15](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4395s)), 이 영상의 예시는 고객 데이터에서 출발한다. 프로토타입도 discovery의 수단일 수 있으므로 모순으로 등록하지 않았다.
- **제안한 흐름에 검증이 없다.** 고객 피드백을 이유로 드는 것과 그 기능이 맞았음을 확인하는 것은 다르다. "full loop"라고 하지만 예시에는 출시 결과를 다시 확인하는 단계가 없다.

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=iLP0YyNwpTc)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-02-02-y-combinator-cursor-for-product-managers.md)
