// 공통 정의: 값의 근거 표시

package Common {
    doc /* 모든 패키지가 함께 쓰는 정의. 값에는 반드시 근거 종류(@Basis)를 붙인다. */

    enum def BasisKind {
        enum userRequirement;   // 요구: 사용자가 정한 값
        enum ov1Example;        // OV-1 시간축의 예시 값
        enum calculated;        // 다른 값에서 계산
        enum assumed;           // 자료 없이 둔 가정
        enum proposed;          // 팀 검토 전 제안
        enum tbd;               // 미정
    }

    metadata def Basis {
        attribute kind : BasisKind;
    }
}
