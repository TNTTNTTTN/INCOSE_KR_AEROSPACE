# INCOSE Korea 항공우주부문 프로젝트

DoDAF 뷰를 SysML v2 텍스트로 관리하는 저장소다. 세부 규격은 `docs/guide/`에 주제별로 나누어 두었다. **작업을 시작하기 전에 아래 표에서 해당하는 문서를 읽는다.**

| 문서 | 내용 | 읽을 때 |
|---|---|---|
| [docs/guide/topic.md](docs/guide/topic.md) | 현재 주제(임시), 팀이 정할 것, 주제를 바꾸는 방법 | 모든 작업 |
| [docs/guide/directory.md](docs/guide/directory.md) | 폴더 구조, 패키지 이름, import 방향 | 모델 파일을 만들거나 고칠 때 |
| [docs/guide/numbering.md](docs/guide/numbering.md) | 번호 체계, 값의 근거(`@Basis`) | 요소나 값을 더하거나 바꿀 때 |
| [docs/guide/modeling.md](docs/guide/modeling.md) | 활동, 흐름, 교환, 시간 척도, 문장 작성 방법 | 모델 내용을 고칠 때 |
| [docs/guide/views.md](docs/guide/views.md) | `expose`, 필터, `render` 사용법 | 뷰를 만들거나 고칠 때 |
| [docs/guide/validation.md](docs/guide/validation.md) | 검사 명령과 검사 범위 | 파일을 고친 뒤 |
| [docs/guide/git.md](docs/guide/git.md) | 브랜치, 커밋, PR 규칙 | Git을 쓸 때 |

## 항상 지킬 것

- 원본은 `model/`의 `.sysml` 파일이다. 뷰나 문서와 다르면 모델이 맞다.
- 모든 수치는 팀 제안값이다. 확정된 값처럼 쓰지 않는다.
- 커밋과 push는 사용자가 요청할 때만 한다.

## 이 문서의 관리

규격을 바꾸면 이 파일이 아니라 `docs/guide/`의 해당 문서를 고친다. 문서를 더하거나 옮기면 위 표도 고친다.
