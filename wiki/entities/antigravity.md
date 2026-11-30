---
title: Antigravity
type: entity
subtype: product
created: 2026-12-01
updated: 2026-12-01
sources: [2026-02-24-google-cloud-tech-live-getting-started-antigravity]
tags: [antigravity, coding-agent, google]
status: draft
---

# Antigravity

> Google의 agent 개발 도구. 편집기보다 여러 agent의 관리와 artifact, browser 검증을 앞세운다.

> **이해관계:** 이 페이지는 제작진이 자기 제품을 시연한 방송 하나에 기댄다 ([[2026-02-24-google-cloud-tech-live-getting-started-antigravity]]). 페이지를 쓴 Claude는 Anthropic이 만든 모델이다. transcript에 없는 제품 지식은 더하지 않았다.

## Background

- 제작진은 LLM과 agent가 좋아져 코드를 덜 보고 더 맡기는 제품을 만들 수 있다고 본 것을 계기로 든다 ([4:21](https://www.youtube.com/watch?v=9eesXjCHlOo&t=261s)).
- software engineer에서 시작해, 코드 편집기를 열어 보지 않은 사람까지 쓰는 쪽으로 넓어진다고 말한다 ([8:55](https://www.youtube.com/watch?v=9eesXjCHlOo&t=535s)).

## 구성

| 요소 | 설명 | 근거 |
|---|---|---|
| Agent Manager | 여러 대화와 workspace를 함께 다룬다. 글자를 직접 고칠 수 없다 | [20:06](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1206s), [32:41](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1961s) |
| editor | 특정 파일을 직접 손볼 때 쓴다 | [33:12](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1992s) |
| artifact | 정보나 의도를 전하려고 agent가 만드는 것 | [12:47](https://www.youtube.com/watch?v=9eesXjCHlOo&t=767s), [13:17](https://www.youtube.com/watch?v=9eesXjCHlOo&t=797s) |
| 댓글 | 문서와 이미지의 특정 부분에 단다 | [17:00](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1020s), [22:42](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1362s) |
| browser | Computer Use 모델을 쓰는 subagent가 조작한다 | [25:29](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1529s), [26:01](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1561s) |
| 되돌리기 | Git과 메시지 단위의 revert | [53:25](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3205s), [53:58](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3238s) |
| 모델 | Google, OpenAI, Anthropic의 모델을 지원한다 | [55:22](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3322s) |

## 일하는 방식

- **계획:** planning이 기본 mode이고 ([59:36](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3576s)), agent가 계획이 필요한지 판단한다 ([1:00:08](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3608s)). [[agentic-engineering]] 참조.
- **검증:** 계획에 검증 계획을 넣고 ([19:35](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1175s)) browser로 결과를 본다 ([23:45](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1425s)). integration test를 대신하지는 않는다 ([27:35](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1655s)). [[closing-the-loop]] 참조.
- **권한:** domain allow list, 명령 지정 ([56:29](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3389s)), 실행 전 확인, sandbox mode ([57:01](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3421s))를 둔다. [[agent-security]] 참조.

## 해석: 읽을 때 주의할 점

> 💭 Claude의 해석이며 영상의 주장이 아니다.

- **시연은 화면의 검증을 보여 준다.** agent가 모은 데이터를 출처와 대조하는 장면은 없다 ([15:56](https://www.youtube.com/watch?v=9eesXjCHlOo&t=956s)).
- **로그인된 browser는 사용자의 권한을 빌려준다.** Google Docs에 로그인해 쓰는 방식은 ([28:05](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1685s)) 편하지만 넓은 접근을 준다.
- **파일 접근의 범위는 확인이 필요하다.** 내려받은 파일을 쓸 때 좋다는 말과 ([40:55](https://www.youtube.com/watch?v=9eesXjCHlOo&t=2455s)) sandbox mode의 설명이 ([57:01](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3421s)) 어느 설정에 해당하는지 분명하지 않다.

## Related

- [[agentic-engineering]] — 계획과 여러 agent의 감독
- [[closing-the-loop]] — browser 검증
- [[agent-security]] — 권한의 경계와 로그인된 browser
- [[ai-agent]] — 특화 모델을 쓰는 subagent
- [[software-engineering]] — 감독으로 바뀌는 일

## Sources

- [[wiki/sources/2026-02-24-google-cloud-tech-live-getting-started-antigravity|Google Cloud Live: Getting started with Antigravity (2026-02-24)]]
