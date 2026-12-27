# 디렉터리와 패키지 규격

폴더는 DoDAF 뷰 번호가 아니라 아키텍처 층으로 나눈다. 요소는 한 곳에서만 정의하고, 뷰는 `views/`에서 골라 보여 준다.

```
model/
├── common/          DoDAF_Meta(메타데이터), Glossary(용어), Project(AV-1 식별, 가정)
├── operational/     OA_Structure(수행 주체, SoI, 니드라인), OA_Exchange(교환 E),
│   │                OA_Comm(통신 수단), OA_Organization(조직, 편성, 결정)
│   └── behavior/    구간별 활동 L01_L02 ~ L06, Mission(전체 연결)
├── system/          SYS_Structure(내부 구성), SYS_Behavior(시스템 기능)
├── requirements/    MOE(대표 척도), MOE_Budget(L01~L06 예산), OA_Rules(운용 규칙 R),
│   │                Conditions, Concerns, Context_Analysis, Time_Budget
│   └── activity_moe/  활동별 척도 M. 파일 이름은 behavior/와 같다
├── trace/           OA_Allocation, SYS_Allocation, Satisfy, MOE_Derivation,
│                    MOE_to_Activity, Rule_to_MOE, Context_to_Req
└── views/           AV1, AV2, OV1 ~ OV6a, SV1, SV4. 뷰 하나에 파일 하나
docs/                모델이 아닌 참고 자료 (시뮬레이션 결과, 자료 목록)
└── guide/           이 규격 문서
tools/check_model.py 규격 검사
```

아직 없는 파일: `SYS_Interface.sysml`(드론 내부 인터페이스), `trace/OA_to_SYS.sysml`(활동과 시스템 기능의 대응, SV-5). 근거가 생기면 이 이름으로 만든다.

## 반드시 지킬 규칙

1. **import는 아래층으로만 한다.** `common ← operational ← system ← requirements ← trace ← views`. 중간 층은 건너뛰어도 된다. `operational/`은 `system/`을 참조하지 않는다.
2. **층 사이 관계는 `trace/`에만 적는다.** `allocate`, `satisfy`, `dependency`, `#derivation`이 여기에 해당한다. import는 추적 관계가 아니다.
3. **`views/`에는 모델 요소를 정의하지 않는다.** `import`, `view`, `expose`, `render`, `doc`만 쓴다.
4. **파일 하나에 패키지 하나.** 패키지 이름은 파일 이름과 같다. 예외는 세 폴더다.

   | 폴더 | 파일 | 패키지 |
   |---|---|---|
   | `operational/behavior/` | `L04b.sysml` | `OA_L04b` |
   | `requirements/activity_moe/` | `L04b.sysml` | `MOE_L04b` |
   | `views/` | `OV2.sysml` | `View_OV2` |

5. **항상 `private import`를 쓴다.**

번호와 값의 근거는 [numbering.md](numbering.md)를 따른다.
