# INCOSE Korea 항공우주부문 프로젝트

운용 개념과 시스템 설계를 DoDAF 뷰와 SysML v2 텍스트로 관리한다.
스터디용 베이스라인이며 모든 수치는 팀 제안값이다.

**현재 주제:** 눈사태 고립자 구조 드론 시스템 (임시. 비슷한 주제로 바꿀 예정이다. [자세히](docs/guide/topic.md))

## 구성

| 폴더 | 내용 | DoDAF |
|---|---|---|
| `model/common/` | 메타데이터, 용어, 식별 정보 | AV-1, AV-2 |
| `model/operational/` | 수행 주체 22개, 니드라인 35개, 교환 54개, 조직, 활동 181개 | OV-1 ~ OV-5b |
| `model/system/` | 드론 시스템 구성과 기능 | SV-1, SV-4 |
| `model/requirements/` | 척도, 운용 규칙, 운용 조건, 외부 환경 분석 | AV-1, OV-6a |
| `model/trace/` | 수행 배정, 척도의 상하 관계, 요구 추적 | |
| `model/views/` | 위 요소를 골라 보여 주는 뷰 | 전체 |
| `docs/` | 시뮬레이션 결과와 자료 목록 | |
| `docs/guide/` | 폴더 규격과 작성 방법 | |

폴더 규격과 작성 방법은 [docs/guide/](docs/guide/directory.md), Claude용 문서 목록은 [CLAUDE.md](CLAUDE.md), 협업 방법은 [CONTRIBUTING.md](CONTRIBUTING.md)에 있다.

## 열람

1. VS Code에서 확장 마켓플레이스의 SysIDE(Syside Editor)를 설치한다.
2. 저장소 폴더를 연다. 패키지끼리 import하므로 파일 하나가 아니라 폴더를 연다.

## 검사

```powershell
python tools/check_model.py
npx sysml-validate model
```

2026-12-27에 두 검사를 오류 없이 통과했다. OMG 공식 파서와 SysIDE에서는 아직 확인하지 않았다.

## 원본

`눈사태_구조_드론_DoDAF_뷰.html` (기준일 2026-12-25). 이후 수정은 모델(`.sysml`)을 기준으로 한다.
