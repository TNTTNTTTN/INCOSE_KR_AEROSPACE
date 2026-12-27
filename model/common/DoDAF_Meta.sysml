// 모든 층이 함께 쓰는 메타데이터
package DoDAF_Meta {
    private import ScalarValues::*;
    doc /* 뷰에서 걸러 낼 값과 값의 근거를 적는 메타데이터. 다른 패키지를 import하지 않는다. */

    enum def Importance {
        enum high;          // 높음
        enum medium;        // 중간
        enum low;           // 낮음
        enum disturbance;   // 외란. 교환이 아니라 견뎌야 할 조건
    }

    metadata def ExchangeInfo {
        attribute importance : Importance;
        attribute relatedMoE : String;
    }

    enum def BoundaryKind {
        enum soi;               // 관심 시스템
        enum person;            // 사람
        enum controlCenter;     // 통제센터
        enum relay;             // 중계
        enum externalOrg;       // 외부 조직
        enum externalSystem;    // 외부 시스템, 외부 물리 시스템
        enum target;            // 구조 대상
        enum environment;       // 자연 환경
        enum support;           // 지원 요소
    }
    metadata def Boundary {
        attribute kind : BoundaryKind;
    }

    enum def BasisKind {
        enum inherited;     // 상위 척도의 값을 그대로 이어받음
        enum allocated;     // 상위 예산을 나누거나 계산한 값
        enum assumed;       // 자료 없이 둔 가정
        enum proposed;      // 팀 제안값
        enum summarized;    // 원문 정의가 없어 여러 언급에서 정리함
        enum tbd;           // 미정
    }
    metadata def Basis {
        attribute kind : BasisKind;
    }
}
