---
title: Vibe Coding
type: concept
created: 2026-11-30
updated: 2026-11-30
sources: [2026-01-13-google-cloud-tech-gemini-cli-adk-agent, 2026-01-26-ibm-technology-agents-vs-llms, 2026-01-28-pragmatic-engineer-openclaw-creator-ship-code, 2026-01-31-ibm-technology-what-is-vibe-coding, 2026-02-04-pragmatic-engineer-third-golden-age-grady-booch, 2026-02-10-ibm-technology-securing-agents-zero-trust]
tags: [vibe-coding, coding-agent]
status: draft
---

# Vibe Coding

> 자연어로 전한 의도를 AI가 바로 동작하는 앱으로 바꾸는 개발 방식. 되돌리고 검사할 장치가 함께 필요하다.

## Definition

[[2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Google Cloud 영상]]은 vibe coding을 "의도를 동작하는 애플리케이션으로 직접 바꾸는" 기술로 소개한다 ([0:30](https://www.youtube.com/watch?v=YXOipluh87g&t=30s)).

시연에서는 자연어 prompt로 `index.html`과 `styles.css`를 만들고 ([2:37](https://www.youtube.com/watch?v=YXOipluh87g&t=157s)), 저장소 생성과 commit ([5:56](https://www.youtube.com/watch?v=YXOipluh87g&t=356s)), issue 등록 ([6:15](https://www.youtube.com/watch?v=YXOipluh87g&t=375s))도 Gemini CLI에 맡긴다.

[[2026-01-31-ibm-technology-what-is-vibe-coding|IBM vibe coding 영상]]은 과정과 읽기에 초점을 둔다. LLM으로 코드를 만들고 변경을 승인·거절하며, 실행해 고치기를 되풀이한다. 이때 **생성된 코드를 다 읽지 않을 수 있다** ([1:59](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=119s)).

## 맞는 일과 피할 일

[[2026-01-31-ibm-technology-what-is-vibe-coding|IBM vibe coding 영상]]의 구분이다. demo에는 빠르지만 운영에는 까다롭다 ([1:27](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=87s)).

| 맞는 일 | 피하거나 조심할 것 |
|---|---|
| demo 앱 scaffolding ([2:34](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=154s)) | API key가 있는 작업 ([3:28](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=208s)) |
| codebase에 대한 질문 ([3:05](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=185s)) | hallucination ([3:28](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=208s)) |
| CLI, UI, script ([3:05](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=185s)) | 테스트·리뷰·CI·문서화를 건너뜀 ([3:28](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=208s)) |

### 버릴 소프트웨어와 오래갈 소프트웨어

[[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch|Grady Booch 인터뷰]]는 소프트웨어의 수명으로 나눈다. 버릴 것이라면 원하는 대로 해도 되고, 오래갈 것이라면 기본기가 필요하다 ([55:02](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3302s)). 비전문가가 만드는 소프트웨어가 늘어나는 것을 반긴다 ([56:36](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3396s), [57:07](https://www.youtube.com/watch?v=OfMAtaocvJw&t=3427s)). Booch는 vibe coding이라는 말을 쓰지 않는다. [[software-engineering]] 참조.

> 💭 Claude의 해석: IBM vibe coding 영상의 demo와 운영 구분과 가깝지만 기준이 다르다. 짧게 쓸 것이라도 API key를 다루면 위험하므로 수명만으로 안전을 판단할 수는 없다.

## Key Points

- **한 번에 되지 않는다.** 원하는 명령을 얻기까지 여러 번 prompt해야 할 수 있다 ([10:18](https://www.youtube.com/watch?v=YXOipluh87g&t=618s)).
- **범위를 넘을 수 있다.** LLM이 파일 하나 대신 세 개를 고칠 수 있어 guardrail이 필요하다 ([8:40](https://www.youtube.com/watch?v=YXOipluh87g&t=520s)).
- **자동 승인은 환경을 가린다.** 확인 없이 실행하는 `yolo` flag는 lab·비운영 환경에 적합하고, 그 밖에서는 주의해야 한다 ([2:06](https://www.youtube.com/watch?v=YXOipluh87g&t=126s)).

## Agentic engineering과의 구분

Peter Steinberger는 vibe coding이라는 말을 좋아하지 않으며 자신의 방식을 [[agentic-engineering]]이라 부른다 ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]], [54:08](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3248s), [54:41](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=3281s)). 사람들이 vibe coding을 하면서 PR의 전반적인 코드 품질이 많이 떨어졌고, 전체 설계를 이해하지 못하면 agent를 이끌기 어렵다고 본다 ([1:37:31](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5851s)).

[[2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Google Cloud 영상]]은 vibe coding을 익힐 기술로 소개하므로 ([0:30](https://www.youtube.com/watch?v=YXOipluh87g&t=30s)), 같은 말의 **쓰임이 다르다.**

> 💭 Claude의 해석: IBM vibe coding 영상은 다 읽지 않을 수 있는 방식이라 정의하면서 이해하고 검토하라고 권한다 ([1:59](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=119s), [5:13](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=313s)). 권고를 모두 따르면 agentic engineering과의 경계가 흐려진다. 둘 다 코드를 다 읽지 않을 수 있으므로, **읽는지보다 검증 장치가 있는지**가 더 나은 구분일 수 있다.

## 어디까지 LLM으로 충분한가

[[2026-01-26-ibm-technology-agents-vs-llms|IBM 영상]]은 특정 작업 하나를 하는 snippet 생성에는 LLM을 ([3:52](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=232s), [4:25](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=265s)), 디버깅·테스트·GitHub 배포에는 [[ai-agent]]를 권한다 ([4:25](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=265s)).

> 💭 Claude의 해석: 이 영상은 vibe coding을 언급하지 않는다. 다만 vibe coding의 범위를 코드 생성에서 배포까지 넓힐 때 agent가 필요해지는 지점으로 읽을 수 있다.

## Google Cloud 영상이 붙이는 안전장치

| 장치 | 역할 | 근거 |
|---|---|---|
| 버전 관리 | 잘못됐을 때 특정 시점으로 되돌림 | [3:50](https://www.youtube.com/watch?v=YXOipluh87g&t=230s) |
| [[context-engineering]] | 작업 전에 지침을 줌 | [8:40](https://www.youtube.com/watch?v=YXOipluh87g&t=520s) |
| 코드 확인 | 추가된 도구가 제대로 들어갔는지 봄 | [11:21](https://www.youtube.com/watch?v=YXOipluh87g&t=681s) |
| [[agent-evaluation]] | 결과를 시험함 | [11:37](https://www.youtube.com/watch?v=YXOipluh87g&t=697s) |

## IBM이 권하는 단계별 안전장치

| 단계 | 장치 | 근거 |
|---|---|---|
| 설계 | test-driven development, spec-driven development | [4:02](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=242s) |
| 구현 | 최신 문서·자동 테스트를 위한 도구, MCP, Git | [4:32](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=272s) |
| 검토 | 코드 이해, lint, type check, 취약점·secret 검사 | [5:13](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=313s) |
| push 과정 | 만든 agent와 다른 agent의 검토 | [5:48](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=348s) |

[[2026-02-10-ibm-technology-securing-agents-zero-trust|IBM zero trust 영상]]도 password와 API key를 코드에 넣지 말라고 하며, 대신 vault에 두라고 한다 ([8:59](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=539s)). vibe coding을 다루는 영상은 아니다. [[agent-security]] 참조.

버전 관리는 Google Cloud 영상과 IBM vibe coding 영상이 모두 권한다. Google Cloud 영상도 되돌리기 위해 붙인다 (위 표).

> 💭 Claude의 해석: 영상은 TDD를 "deterministic"한 방법이라 하지만 ([4:02](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=242s)), 결정적인 것은 테스트의 판정이지 코드 생성이 아니다. 테스트에 없는 요구사항은 보장하지 않는다.

## Related

- [[agent-security]] — API key와 자격 증명의 관리
- [[software-engineering]] — 오래갈 소프트웨어에 필요한 기본기
- [[openclaw]] — API key가 있는 환경에서 agent가 key를 찾아 쓴 사례
- [[closing-the-loop]] — 테스트와 실행 결과로 스스로 고치게 하는 원칙
- [[agentic-engineering]] — 구조를 설계하고 검증 loop를 두는 방식
- [[ai-agent]] — LLM으로 충분한 작업과 agent가 필요한 작업의 구분
- [[context-engineering]] — vibe coding의 이탈을 줄이는 사전 지침
- [[agent-evaluation]] — 만든 agent를 배포 전에 검사하는 방법

## Sources
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
- [[wiki/sources/2026-01-26-ibm-technology-agents-vs-llms|AI Agents vs. LLMs (2026-01-26)]]
- [[wiki/sources/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code|The creator of OpenClaw (2026-01-28)]]
- [[wiki/sources/2026-01-31-ibm-technology-what-is-vibe-coding|What Is Vibe Coding? (2026-01-31)]]
- [[wiki/sources/2026-02-04-pragmatic-engineer-third-golden-age-grady-booch|The third golden age of software engineering (2026-02-04)]]
- [[wiki/sources/2026-02-10-ibm-technology-securing-agents-zero-trust|Securing AI Agents with Zero Trust (2026-02-10)]]
