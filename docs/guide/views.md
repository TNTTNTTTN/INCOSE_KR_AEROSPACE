# 뷰 작성 방법

뷰는 모델을 복사하지 않는다. `import`로 이름을 쓸 수 있게 하고, `expose`로 담을 요소를 고르고, 필터로 거른 뒤, `render`로 표시 방식을 정한다.

```sysml
package View_OV3 {
    private import Views::*;
    private import DoDAF_Meta::*;

    view 'OV-3 교환 매트릭스' {
        expose OA_Exchange::**[@ExchangeInfo];   // 메타데이터로 거른다
        render asElementTable;
    }
}
```

## 담는 범위와 표시 방식

`P::A`는 요소 하나, `P::*`는 바로 아래, `P::**`는 하위 전체다. 흐름도는 `ActionFlowView`, 연결도는 `asInterconnectionDiagram`, 표는 `asElementTable`을 쓴다.

## 지킬 것

- 뷰 하나에 파일 하나. `OV2.sysml`의 패키지는 `View_OV2`다.
- `views/`에는 모델 요소를 정의하지 않는다. 필요한 요소가 없으면 해당 층에 먼저 만든다.
- `view`와 필터를 어디까지 그려 주는지는 도구마다 다르다. 쓰는 도구에서 확인한다.
