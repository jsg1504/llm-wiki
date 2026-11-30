---
title: "Google Cloud Live: Getting started with Antigravity"
type: source
created: 2026-12-01
updated: 2026-12-01
source_file: ../../raw/videos/2026-02-24-google-cloud-tech-live-getting-started-antigravity.md
source_url: https://www.youtube.com/watch?v=9eesXjCHlOo
author: Google Cloud Tech
source_date: 2026-02-24
tags: [video, demo, antigravity, coding-agent, browser, planning]
status: mature
---

# Google Cloud Live: Getting started with Antigravity

> Antigravity 제작진이 agent 중심의 화면, artifact와 계획, browser 검증, 권한의 경계를 시연하고 설명하는 방송.

## Context

- Google Cloud Live 방송, 1:03:35. 진행자는 Stephanie Wong, 게스트는 제작진 Andy Zhang과 Kevin Hou다 (설명란).
- 게시자 제공 영어 자막이지만 화자 이름이 몇 곳에서 뒤바뀐 것으로 보인다. 게스트의 발언은 개인 이름 대신 "제작진"으로 쓴다.
- **이해관계:** Google의 방송에서 제작진이 자기 제품을 시연한다. 비슷한 도구보다 훨씬 낫다는 말은 시청자의 것이고 ([24:58](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1498s)) 비교 자료는 없다.
- **정리한 쪽의 이해관계:** 이 페이지를 쓴 Claude는 Anthropic이 만든 모델이다. 영상은 Antigravity가 Anthropic과 OpenAI의 모델도 지원한다고 말한다 ([55:22](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3322s)).
- **근거:** 시연 하나와 사용 경험이다. 성공률, 비용, 보안 시험은 없다. 화면의 내용은 말로 설명된 것만 썼다.

## Key Claims

1. **agent 중심의 화면을 만들었다.** IDE의 옆 panel에서 시간을 대부분 보낸다면 어떻게 할지 물은 결과라고 한다 ([4:54](https://www.youtube.com/watch?v=9eesXjCHlOo&t=294s)). Agent Manager에서는 글자를 고칠 수 없게 의도했고 ([32:41](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1961s)), 여러 agent의 감독으로 software engineer의 일이 바뀐다고 본다 ([33:12](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1992s)).
2. **artifact로 소통한다.** artifact는 정보나 의도를 전하려고 agent가 만드는 것이다 ([12:47](https://www.youtube.com/watch?v=9eesXjCHlOo&t=767s), [13:17](https://www.youtube.com/watch?v=9eesXjCHlOo&t=797s)). 문서에 댓글을 모아 남기는 방식은 GitHub과 Google Docs를 본떴고 ([17:00](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1020s)), 이미지의 일부에도 댓글을 단다 ([22:42](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1362s)).
3. **구현 전에 계획을 함께 고친다.** 기본 mode는 planning이다 ([59:36](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3576s)). 제작진 한 사람은 시간의 약 80%를 구현 계획을 다듬는 데 쓰며 ([58:33](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3513s), [59:04](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3544s)), 계획이 없으면 벗어나 작업을 버릴 가능성이 커진다고 본다 ([59:04](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3544s)). agent는 계획이 필요한지 판단하고 중요한 검토를 알린다 ([1:00:08](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3608s)).
4. **계획에는 검증 계획도 있다** ([19:35](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1175s)).
5. **browser로 확인하고 고친다.** 시연에서 agent는 사이트에 접속할 수 없음을 보고 스스로 고치려 한다 ([20:38](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1238s), [21:10](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1270s)). 과정보다 결과의 검증에 초점을 둔다고 한다 ([23:45](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1425s), [24:17](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1457s)).
6. **특화된 subagent가 browser를 쓴다.** 주 agent가 목표를 주고 ([25:29](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1529s)), Computer Use 모델을 쓰는 subagent가 화면을 보고 조작해 ([26:01](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1561s)) 보고한다 ([26:31](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1591s)).
7. **integration test를 대신하지 않는다.** 다른 페이지가 눈에 띄게 깨지지 않았는지 보는 정도라고 한다 ([27:35](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1655s)).
8. **로그인된 browser로 맥락을 준다.** Google Docs 등에 로그인해 두고 보고 있는 설계 문서를 구현하라고 한다 ([28:05](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1685s)).
9. **코딩 밖에도 쓴다.** 조사와 여행 계획 같은 일을 든다 ([7:21](https://www.youtube.com/watch?v=9eesXjCHlOo&t=441s), [39:08](https://www.youtube.com/watch?v=9eesXjCHlOo&t=2348s), [39:40](https://www.youtube.com/watch?v=9eesXjCHlOo&t=2380s)). 같은 일을 일주일에 세 번 넘게 하면 agent에게 맡기라고 한다 ([38:37](https://www.youtube.com/watch?v=9eesXjCHlOo&t=2317s)).
10. **되돌릴 수 있다.** Git과 함께 ([53:25](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3205s)) 메시지 단위로 변경을 되돌린다 ([53:58](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3238s), [54:28](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3268s)).
11. **권한에 경계를 둔다.** domain allow list와 terminal 명령의 지정 ([56:29](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3389s)), 기본적인 실행 전 확인, workspace 밖의 파일을 해치지 않게 하는 sandbox mode ([57:01](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3421s)), browser의 승인 ([21:42](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1302s))을 든다.
12. **숙련자는 마지막 5%를 안다.** 신입은 0에서 90%까지 갈 수 있고 시니어는 마지막 5%를 다룰 줄 안다고 본다 ([51:33](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3093s), [52:03](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3123s)). 모든 경력에서 도구를 받아들이는 태도가 중요하다고 한다 ([52:03](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3123s)).

## Connections

- [[antigravity]] — 제품의 구성과 방식
- [[agentic-engineering]] — 계획과 결과 확인
- [[closing-the-loop]] — browser 검증
- [[agent-security]] — 권한의 경계
- [[ai-agent]] — 특화 모델을 쓰는 subagent
- [[software-engineering]] — 초심자와 마지막 5%
- [[2026-01-13-google-cloud-tech-gemini-cli-adk-agent]] — 같은 조직의 앞선 영상
- [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]] — browser loop에 대한 다른 평가
- [[2026-02-17-y-combinator-inside-claude-code-boris-cherny]] — plan mode
- [[2026-02-19-ibm-technology-architect-secure-agents]] — sandbox와 허용할 자율성
- [[2026-02-23-pragmatic-engineer-openai-craft-pragmatic-summit]] — 코드 대신 결과를 보는 전망
- [[glossary]] — Antigravity, artifact

## My Notes

사용자와 takeaway를 합의하며 남긴 Claude의 해석이다. 영상의 주장이 아니다.

- **시연은 화면을 검증했지 데이터를 검증하지 않았다.** 메달 수를 출처와 대조하는 장면이 없고 계산도 해 줬다고 받아들인다 ([15:56](https://www.youtube.com/watch?v=9eesXjCHlOo&t=956s)). 구현 계획은 믿으니 넘겨도 된다고 한다 ([19:05](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1145s)). 보이는 것이 맞는지와 내용이 맞는지는 다른 검증이다.
- **두 80%는 다르다.** [[2026-02-17-y-combinator-inside-claude-code-boris-cherny]]는 session의 약 80%를 plan mode로 시작한다고 하고 ([26:45](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1605s)), 이 영상은 시간의 약 80%를 계획에 쓴다고 한다. 서로 확인해 주는 수치가 아니다.
- **로그인된 browser는 권한이 넓다.** domain allow list는 갈 곳을 제한하지만 그 안에서 할 일을 제한하지 않는다. agent가 문서를 읽으므로 간접 prompt injection과도 이어진다.
- **파일 접근 설명에 긴장이 있다.** 앞에서는 desktop이나 내려받은 파일을 쓸 때 좋다고 하고 ([40:23](https://www.youtube.com/watch?v=9eesXjCHlOo&t=2423s), [40:55](https://www.youtube.com/watch?v=9eesXjCHlOo&t=2455s)), 뒤에서는 sandbox mode의 설명에 이어 Downloads에 접근할 수 없다고 한다 ([57:01](https://www.youtube.com/watch?v=9eesXjCHlOo&t=3421s)). mode의 차이로 볼 수 있어 모순으로 등록하지 않았다.
- **browser loop의 평가도 모순이 아니다.** [[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]는 browser loop가 너무 느리다고 하지만 ([1:01:07](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3667s)) 시점, 도구, 목적이 다르다.

## Raw Source

- [YouTube 영상](https://www.youtube.com/watch?v=9eesXjCHlOo)
- 로컬 transcript (git 제외): [원본 파일](../../raw/videos/2026-02-24-google-cloud-tech-live-getting-started-antigravity.md)
