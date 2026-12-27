# 모델 작성 방법

## 활동

활동을 더하거나 바꿀 때 아래 네 곳을 함께 고친다. 하나라도 빠지면 검사에서 오류가 난다.

1. `operational/behavior/<구간>.sysml`: 활동과 번호 주석, 제어 흐름, 항목 흐름
2. `requirements/activity_moe/<구간>.sysml`: 같은 번호의 척도
3. `trace/OA_Allocation.sysml`: 수행 주체
4. `trace/MOE_to_Activity.sysml`, `trace/MOE_Derivation.sysml`: 활동과 상위 척도 연결

활동에는 번호 주석을 붙이고, 수행 주체는 적지 않는다.

```sysml
action '응답 확인, 위치 확정' {   // M3-10
    in item inE15 : E15;
}
```

## 흐름

흐름은 `first A then B;`와 `first D if '조건' then X;`만 쓴다. `else`는 쓰지 않는다. 분기 조건은 `'질문: 답'` 이름의 Boolean 속성으로 둔다. 병행은 `fork`와 `join`, 되돌아가는 흐름은 `merge`로 받는다.

## 교환

교환을 바꾸면 `OA_Exchange`(정의), `OA_Structure`(니드라인), `behavior/`(flow)를 함께 고친다. 보내는 쪽과 받는 쪽은 교환 정의에 적지 않는다. flow와 배정에서 끌어낸다.

## 시간 척도

시간 척도를 바꾸면 `requirements/Time_Budget.sysml`의 합이 예산 안에 드는지 확인한다.

## 문장

문장은 짧은 한국어 평서문으로 쓴다. 한 용어는 한 뜻으로만 쓰고, 용어는 `Glossary`를 따른다.
