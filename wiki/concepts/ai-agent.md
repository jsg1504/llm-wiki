---
title: AI Agent
type: concept
created: 2026-11-30
updated: 2026-12-01
sources: [2026-01-26-ibm-technology-agents-vs-llms, 2026-01-13-google-cloud-tech-gemini-cli-adk-agent, 2026-01-28-pragmatic-engineer-openclaw-creator-ship-code, 2026-01-31-ibm-technology-what-is-vibe-coding, 2026-02-04-pragmatic-engineer-third-golden-age-grady-booch, 2026-02-07-y-combinator-openclaw-creator-80-percent-apps, 2026-02-10-ibm-technology-securing-agents-zero-trust, 2026-02-17-y-combinator-inside-claude-code-boris-cherny, 2026-02-19-ibm-technology-architect-secure-agents, 2026-02-21-y-combinator-agent-economy, 2026-02-24-google-cloud-tech-live-getting-started-antigravity]
tags: [ai-agent, llm, tool-use]
status: draft
---

# AI Agent

> 보통 LLM을 바탕으로 계획, 도구 사용, 자율성을 더해 여러 단계의 작업을 수행하는 시스템.

## Definition

[[2026-01-26-ibm-technology-agents-vs-llms|IBM 영상]]은 LLM과 agent를 이렇게 구분한다 ([1:07](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=67s), [1:40](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=100s)).

| | LLM | agent |
|---|---|---|
| 동작 | 물으면 한 번에 답함 | 계획·추론하며 여러 단계를 밟음 |
| 도구 | 외부 도구가 필요 없는 작업에 권함 ([2:08](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=128s)) | 웹 검색, 코드 실행, 도구 사용 |
| 자율성 | — | 스스로 수행 |
| 관계 | — | 보통 내부에서 LLM을 씀 |

[[2026-01-31-ibm-technology-what-is-vibe-coding|IBM vibe coding 영상]]은 coding agent의 동작을 이해·추론한 뒤 도구로 행동하는 loop로 설명하며 "React framework"에 바탕을 둔다고 말한다 ([2:34](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=154s)). ReAct로 보이지만 확정할 수 없다 (자막 확인 필요).

[[2026-02-19-ibm-technology-architect-secure-agents|IBM 안전한 agent 설계 영상]]은 agent를 상황을 파악하고 목표와 제약을 추론해 도구와 서비스로 행동하는 시스템으로 설명하고, "models, using tools in a loop"라는 정의도 소개한다 ([0:00](https://www.youtube.com/watch?v=UMYtqHptYvA&t=0s)). 같은 입력에도 다른 결정을 할 수 있는 확률적 시스템으로 본다 ([1:22](https://www.youtube.com/watch?v=UMYtqHptYvA&t=82s)).

## 언제 무엇을 쓰는가

단순함이 기본값이다. "정말 agent가 필요한가?"를 먼저 묻는다 ([7:28](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=448s)).

| LLM ([2:08](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=128s)) | agent ([2:41](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=161s), [3:14](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=194s)) |
|---|---|
| 단일 단계, 일회성 | 여러 단계의 추론 |
| 계획·외부 도구가 필요 없음 | 계획·의사결정, API·DB·외부 시스템 사용 |
| 속도가 중요함 | 단계와 순서를 시스템이 정해야 함 |

### 분야별 예시

| 분야 | LLM | agent | 근거 |
|---|---|---|---|
| 글·조사 | 블로그 글 작성 | 경쟁사 조사 → 데이터 정리 → 보고서 발송 | [3:52](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=232s) |
| 코드 | snippet 생성 | 디버깅 → 테스트 → GitHub 배포 | [3:52](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=232s), [4:25](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=265s) |
| 재무 예측 | 데이터의 추세 요약 | 데이터 수집 → 모델 실행 → 차트 → 이메일 | [4:58](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=298s), [5:32](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=332s) |
| 장애 대응 | 오류 코드의 뜻 설명 | 탐지 → 원인 파악 → 해결 → 알림(→ 보고서) | [6:20](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=380s), [6:53](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=413s) |

모두 가상의 예시이며 성능이나 비용을 비교한 데이터는 없다.

## 도구는 어떻게 연결하는가

[[2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Google Cloud 영상]]의 agent는 자체 MCP 서버에 정의된 도구를 `MCPToolset`으로 연결해 쓴다 ([10:18](https://www.youtube.com/watch?v=YXOipluh87g&t=618s)). MCP의 정의는 [[glossary]] 참조.

### 열린 쟁점: CLI 대 MCP

Peter Steinberger는 MCP보다 CLI를 선호한다 ([[2026-01-28-pragmatic-engineer-openclaw-creator-ship-code]]).

- **MCP의 문제로 드는 것:** session을 시작할 때 모든 함수와 설명을 미리 로드한다 ([1:22:19](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4939s)). 결과를 거를 수 없어 불필요한 내용이 context에 쌓이고 ([1:22:49](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4969s)), 호출을 script로 연결할 수 없다 ([1:23:21](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5001s)).
- **CLI의 장점으로 드는 것:** 모델이 bash를 잘 쓰고 ([1:22:19](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4939s)) 필요한 부분만 거를 수 있다 ([1:22:49](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4969s)).
- **인정하는 점:** MCP 덕분에 기업들이 API를 더 열었다 ([1:21:45](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4905s)).
- **02-07에 더한 논거:** CLI로 변환하면 재시작 없이 필요할 때 MCP를 쓸 수 있고 ([[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]], [20:39](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1239s)) 더 잘 확장된다고 한다 ([21:09](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1269s)). 사람이 쓰는 도구를 그대로 주는 것이라는 진행자의 정리에 동의한다 ([21:30](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1290s)). 같은 사람의 말이므로 독립된 근거가 늘어난 것은 아니다.
- **진행자의 반론:** 필요한 도구를 찾아 로드하는 방식 등으로 시간이 지나면 풀릴 문제일 수 있다 ([1:23:21](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5001s), [1:23:52](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=5032s)).
- **MCP를 권하는 쪽:** [[2026-01-31-ibm-technology-what-is-vibe-coding|IBM vibe coding 영상]]은 구현 중에 MCP를 쓰는 것이 유용하다고 한다 ([4:32](https://www.youtube.com/watch?v=Y68FF_nUSWE&t=272s)). CLI와 비교하지는 않는다.

MCP를 쓰는 두 영상(Google Cloud, IBM)은 CLI와 비교하지 않으므로 모순은 아니다. 비교하는 소스가 더 쌓이면 다시 판단한다.

## agent가 도구를 고를 때

[[2026-02-21-y-combinator-agent-economy|YC agent 경제 대담]]은 agent가 도구를 고르는 사용자가 된다고 본다 ([2:44](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=164s)). 사례 대부분이 YC 회사의 이야기이며 측정된 비교는 없다.

- **문서:** 문서를 agent가 도구를 추천하게 하는 입구로 본다 ([9:37](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=577s)). email 도구 Resend는 질문 형태의 구조 ([7:49](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=469s))와 코드 예제 ([8:52](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=532s))로 문서를 agent에 맞췄다고 한다.
- **API:** agent는 website보다 API를 원한다고 본다 ([22:53](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=1373s)).
- **나쁜 선택:** Claude Code가 여러 해 된 Whisper V1을 골라 1시간 영상의 처리에 1시간이 걸렸고 ([5:57](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=357s)), 진행자는 다른 도구의 답에서 더 빠르고 싸다는 Groq를 찾았다 ([6:28](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=388s)). 문서와 예제의 차이를 원인의 일부로 본다 ([6:59](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=419s)).
- **사람의 도구인가, agent용 도구인가:** Peter Steinberger는 사람이 쓰는 도구를 준다는 정리에 동의하고 ([[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]], [21:30](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=1290s)), 이 대담은 agent 전용 email을 좋은 예로 든다 ([11:42](https://www.youtube.com/watch?v=Q8wVMdwhlh4&t=702s)). 앞은 CLI, 뒤는 계정 서비스라 **강조점이 다르다.**

> 💭 Claude의 해석: agent의 선택은 품질 신호가 아닐 수 있다. 훈련 자료와 문서에 많이 나온 도구가 유리하다면 선택은 좋음보다 **노출**을 반영한다.

## 자율성과 권한

[[openclaw]]는 만들지 않은 기능을 스스로 해결하는 과정에서 컴퓨터에 있던 API key를 찾아 썼다 ([1:19:04](https://www.youtube.com/watch?v=8lF7HmQ_RgY&t=4744s)). 자율성이 커질 때 권한을 어떻게 제한할지 묻게 하는 사례다.

제작자는 이 일을 다시 말하며, 코딩 능력이 현실의 문제에도 적용되는 창의적 문제 해결 능력이라고 본다 ([[2026-02-07-y-combinator-openclaw-creator-80-percent-apps]], [9:14](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=554s), [9:44](https://www.youtube.com/watch?v=4uzGDAoNOZc&t=584s)). 공개 채널에서 주인의 말만 듣게 한 방식과 그 한계는 [[openclaw]] 참조.

[[2026-02-10-ibm-technology-securing-agents-zero-trust|IBM zero trust 영상]]은 agent의 새 능력마다 공격 표면이 늘어난다고 보고 ([0:00](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=0s)), agent마다 고유한 자격 증명과 필요할 때만 주는 권한을 권한다 ([8:26](https://www.youtube.com/watch?v=d8d9EZHU7fw&t=506s)). 같은 발표자의 [[2026-02-19-ibm-technology-architect-secure-agents|IBM 안전한 agent 설계 영상]]은 과도한 접근과 스스로 하는 권한 상승도 위협으로 든다 ([4:37](https://www.youtube.com/watch?v=UMYtqHptYvA&t=277s)). 위협과 방어는 [[agent-security]] 참조.

## 여러 agent를 다룰 때

[[2026-02-04-pragmatic-engineer-third-golden-age-grady-booch|Grady Booch 인터뷰]]는 여러 agent의 문제가 이미 다뤄진 적이 있으므로 시스템 이론을 보라고 한다. Minsky의 Society of Mind를 여러 agent를 시스템으로 설계하는 길잡이로 든다 ([1:11:47](https://www.youtube.com/watch?v=OfMAtaocvJw&t=4307s)). 구체적인 설계 방법은 설명하지 않는다. [[software-engineering]] 참조.

[[2026-02-17-y-combinator-inside-claude-code-boris-cherny|Claude Code 제작자 인터뷰]]는 새 context window를 가진 agent들이 서로의 내용에 오염되지 않아 더 많은 능력을 낸다고 본다 ([21:51](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1311s)). 알맞게 배치하고 소통하게 하면 더 큰 것을 만든다고 한다 ([22:22](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1342s)). subagent는 재귀적으로 실행한 Claude Code이며 주 agent가 prompt한다 ([23:25](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1405s)). 성공 사례로 plugins 기능을 들지만 비용과 실패율은 말하지 않는다 ([22:22](https://www.youtube.com/watch?v=PQU9o_5rHC4&t=1342s)).

[[2026-02-24-google-cloud-tech-live-getting-started-antigravity|Antigravity 제작진 방송]]에서는 주 agent가 browser 작업을 subagent에 목표로 맡기고 ([25:29](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1529s)), subagent는 Computer Use라는 **특화 모델**로 화면을 보고 조작해 ([26:01](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1561s)) 주 모델에 보고한다 ([26:31](https://www.youtube.com/watch?v=9eesXjCHlOo&t=1591s)).

## 해석: LLM과 agent 사이

> 💭 Claude의 해석이며 영상의 주장이 아니다.

- **단계 수보다 순서의 결정권.** 여러 단계라도 순서가 고정되어 있으면 코드로 짠 workflow에서 LLM을 호출할 수 있다. 재무 예측 예시가 여기에 가까울 수 있다. 영상의 기준 중 "단계와 순서를 시스템이 정하는가"가 더 나은 판별 기준으로 보인다.
- **비용과 위험.** 장애 해결이나 배포를 맡기려면 권한과 승인, [[agent-evaluation]]이 필요한데 영상은 다루지 않는다.
- **비유의 한계.** 영상은 되묻는 바리스타를 agent에 비유한다 ([0:00](https://www.youtube.com/watch?v=I9z-nrk9cw0&t=0s)). 되묻기는 위 정의의 계획·도구·자율성에 해당하지 않는다.

## Related

- [[antigravity]] — 특화 모델을 쓰는 subagent
- [[claude-code]] — subagent를 쓰는 coding agent
- [[agent-security]] — 늘어난 능력의 위협과 통제
- [[peter-steinberger]] — CLI를 선호하는 쪽
- [[software-engineering]] — 자동화의 범위와 시스템 역량
- [[openclaw]] — 자율성의 힘과 권한 위험을 보여주는 사례
- [[agentic-engineering]] — 여러 agent를 병렬로 쓰는 개발 방식
- [[agent-evaluation]] — agent가 올바른 도구를 골랐는지 채점
- [[context-engineering]] — agent에게 주는 지침
- [[vibe-coding]] — agent로 코드를 만드는 방식

## Sources

- [[wiki/sources/2026-01-26-ibm-technology-agents-vs-llms|AI Agents vs. LLMs (2026-01-26)]]
- [[wiki/sources/2026-01-13-google-cloud-tech-gemini-cli-adk-agent|Build an AI agent with Gemini CLI and ADK (2026-01-13)]]
- [[wiki/sources/2026-01-28-pragmatic-engineer-openclaw-creator-ship-code|The creator of OpenClaw (2026-01-28)]]
- [[wiki/sources/2026-01-31-ibm-technology-what-is-vibe-coding|What Is Vibe Coding? (2026-01-31)]]
- [[wiki/sources/2026-02-04-pragmatic-engineer-third-golden-age-grady-booch|The third golden age of software engineering (2026-02-04)]]
- [[wiki/sources/2026-02-07-y-combinator-openclaw-creator-80-percent-apps|OpenClaw Creator: Why 80% Of Apps Will Disappear (2026-02-07)]]
- [[wiki/sources/2026-02-10-ibm-technology-securing-agents-zero-trust|Securing AI Agents with Zero Trust (2026-02-10)]]
- [[wiki/sources/2026-02-17-y-combinator-inside-claude-code-boris-cherny|Inside Claude Code With Its Creator Boris Cherny (2026-02-17)]]
- [[wiki/sources/2026-02-19-ibm-technology-architect-secure-agents|Guide to Architect Secure AI Agents (2026-02-19)]]
- [[wiki/sources/2026-02-21-y-combinator-agent-economy|The AI Agent Economy Is Here (2026-02-21)]]
- [[wiki/sources/2026-02-24-google-cloud-tech-live-getting-started-antigravity|Google Cloud Live: Getting started with Antigravity (2026-02-24)]]
