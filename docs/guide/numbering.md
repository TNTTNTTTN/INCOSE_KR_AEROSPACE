# 번호와 값의 근거

## 번호

번호는 다시 쓰거나 다시 매기지 않는다. 지운 번호는 결번으로 둔다. 같은 번호를 두 곳에서 정의하지 않는다.

| 기호 | 뜻 | 정의하는 곳 |
|---|---|---|
| E | 교환 | `OA_Exchange` |
| N | 니드라인 | `OA_Structure` |
| M1 ~ M6 | 활동과 활동별 척도 (`M4b-05`는 L04b의 다섯째) | `behavior/`, `activity_moe/` |
| L0, L1, L2.x, MoE | 대표 척도 | `MOE` |
| L01-1 ~ L06-1.4 | 구간별 예산과 설계 척도 | `MOE_Budget` |
| R | 운용 규칙 | `OA_Rules` |
| CTX, PP, RC | 외부 환경 요인, 핵심 문제, 요구 후보 | `Context_Analysis` |
| DC, ORG | 결정, 조직 관계 | `OA_Organization` |
| F | 시스템 기능 | `SYS_Behavior` |

## 값의 근거 (`@Basis`)

값에는 `@Basis`를 붙인다. 모르는 값은 지어내지 말고 `tbd`로 두거나 비운다. 값을 바꾸면 `@Basis`도 함께 바꾼다.

종류: `inherited`(상위 값을 이어받음), `allocated`(예산을 나눔), `assumed`(가정), `proposed`(팀 제안), `summarized`(여러 언급에서 정리함), `tbd`(미정).
