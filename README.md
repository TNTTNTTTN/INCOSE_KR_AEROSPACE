# 다목적 드론 시스템: SysML v2 베이스라인 모델

적 지역에 고립된 부상 병사를 찾아 인계하는 2035년 가상 운용 개념의 DoDAF 운용 뷰를 SysML v2 텍스트로 관리한다.
개념 수준의 스터디 자료이며 실제 무기체계 사업, 작전 정보, 소속 기관 정보는 담지 않는다.

**검증 상태: SysML v2 파서 검증을 아직 하지 않았다.** VS Code + SysIDE에서 열어 진단 창의 오류를 먼저 확인한다.

## 구성

| 파일 | 내용 | DoDAF |
|---|---|---|
| model/00_Common.sysml | 값의 근거 표시(@Basis) | |
| model/01_OV1_Context.sysml | 수행 주체, SoI 경계, 교환 E01~E28 | OV-1, OV-3 |
| model/02_AV1_Overview.sysml | 범위, 가정, 극한 운용 조건, 이해관계자 | AV-1 |
| model/03_MOE.sysml | L1~L4 레벨 트리, MoE-1~7 보완, 한계값과 목표값 | |
| model/04_OV2_Needlines.sysml | 니드라인 N01~N19 | OV-2 |
| model/05_OV6a_Rules.sysml | 운용 규칙 R1~R3, R8~R15 | OV-6a |
| model/10~16_OV5b_*.sysml | 구간별 활동 흐름(L01~L06) | OV-5b |
| model/20_OV5b_Mission.sysml | 임무 전체 연결, 수영레인 수행 배정 | OV-5b |

## 원본

- 박승훈, `index.html` (MOE 레벨 트리)
- `다목적 드론 시스템 아키텍처.html` (ConOps, MoE, OV-1, OV-5b, OV-2, OV-3)
- 2026-12-06 그룹 스터디 회의록

모델과 원본이 다르면, 이후 수정은 모델(.sysml)을 기준으로 한다.

## 표기 규칙

- 제어 흐름은 `first A then B;`, `first D if 조건 then X;` 형태만 쓴다.
- 값을 넣거나 바꾸면 `@Basis` 를 함께 갱신한다.
- 요구와 교환의 번호(L2.1, L04c-1, E21, R2)는 바꾸지 않는다.

## 열람

1. VS Code에서 확장 마켓플레이스의 SysIDE(Syside Editor)를 설치한다.
2. 저장소 폴더를 연다. 패키지끼리 import 하므로 파일 하나가 아니라 폴더를 연다.
