// 활동별 척도: L04e 2차 눈사태 감시와 대피
package MOE_L04e {
    private import DoDAF_Meta::*;
    private import MOE::*;
    doc /* 활동마다 척도 하나. 상위 척도는 trace/MOE_Derivation, 대상 활동은 trace/MOE_to_Activity에 적는다. */

    requirement <'M4e-01'> '징후 탐지' : '하한 척도' {
        doc /* 2차 눈사태 징후를 탐지할 확률. 근거: L04e-2를 이어받음 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 95.0;
        :>> '목표값' = 98.0;
        :>> '단위' = "%";
    }
    requirement <'M4e-02'> '감시 시간' : '하한 척도' {
        doc /* 사람이 위험 구역에 있는 동안 감시한 시간 비율. 근거: L04e-2.2를 이어받음 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 98.0;
        :>> '목표값' = 99.0;
        :>> '단위' = "%";
    }
    requirement <'M4e-03'> '경보까지' : '상한 척도' {
        doc /* 징후가 나타난 뒤 경보가 울릴 때까지 걸린 시간. 근거: L04e-1을 이어받음. R19 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 10.0;
        :>> '목표값' = 7.0;
        :>> '단위' = "초";
    }
    requirement <'M4e-04'> '전원 대피 확인' : '상한 척도' {
        doc /* 경보에서 전원이 안전 지점에 있음을 확인할 때까지 걸린 시간. 근거: L04e-3을 이어받음. R43 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 120.0;
        :>> '목표값' = 90.0;
        :>> '단위' = "초";
    }
    requirement <'M4e-05'> '안내 시작' : '상한 척도' {
        doc /* 경보에서 조난자에게 불빛과 소리로 알릴 때까지 걸린 시간. 근거: 가정. R41 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 10.0;
        :>> '목표값' = 5.0;
        :>> '단위' = "초";
    }
    requirement <'M4e-06'> '판단 자료' : '상한 척도' {
        doc /* 대피에서 판단 자료 정리까지 걸린 시간. 근거: 가정 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 3.0;
        :>> '목표값' = 2.0;
        :>> '단위' = "분";
    }
    requirement <'M4e-07'> '위험한 재진입' : '상한 척도' {
        doc /* 징후가 남아 있는데 재진입을 허가한 건수. 근거: MoE-5를 이어받음 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 0.0;
        :>> '목표값' = 0.0;
        :>> '단위' = "건";
    }
    requirement <'M4e-08'> '작업 재개' : '상한 척도' {
        doc /* 재개 지시에서 구조 작업 재개까지 걸린 시간. 근거: 가정 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 5.0;
        :>> '목표값' = 3.0;
        :>> '단위' = "분";
    }
    requirement <'M4e-09'> '무단 진입' : '상한 척도' {
        doc /* 대기 중 허가 없이 위험 구역에 들어간 건수. 근거: MoE-5를 이어받음 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 0.0;
        :>> '목표값' = 0.0;
        :>> '단위' = "건";
    }
    requirement <'M4e-10'> '복창 확인' : '하한 척도' {
        doc /* 재개 지시를 복창해 확인한 비율. 근거: 가정 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 100.0;
        :>> '목표값' = 100.0;
        :>> '단위' = "%";
    }
    requirement <'M4e-11'> '경보 응답' : '상한 척도' {
        doc /* 경보가 울린 뒤 대원이 확인 단추를 누를 때까지 걸린 시간. 근거: L05-5.2를 이어받음. R38 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 15.0;
        :>> '단위' = "초";
    }
    requirement <'M4e-12'> '무응답 확인' : '상한 척도' {
        doc /* 경보 뒤 응답 없는 대원의 마지막 위치를 현장 지휘관이 알 때까지 걸린 시간. 근거: 가정. 응답 30초를 기다린 뒤 30초 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 45.0;
        :>> '단위' = "초";
    }
    requirement <'M4e-13'> '신호 이해' : '하한 척도' {
        doc /* 피하라는 신호의 뜻을 맞게 안 비율. 근거: L04b-6.1을 이어받음. R41 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 85.0;
        :>> '목표값' = 95.0;
        :>> '단위' = "%";
    }
    requirement <'M4e-14'> '들것 대피' : '상한 척도' {
        doc /* 대원이 움직이기 시작해 들것과 함께 안전 지점에 닿을 때까지 걸린 시간. 근거: 대피 예산 120초의 배분. 50 m를 2 km/h로. R43 */
        @Basis { kind = BasisKind::allocated; }
        :>> '한계값' = 90.0;
        :>> '목표값' = 60.0;
        :>> '단위' = "초";
    }
    requirement <'M4e-15'> '대피 시작' : '상한 척도' {
        doc /* 눈이 쏟아진다는 경보에서 대원이 움직이기 시작할 때까지 걸린 시간. 근거: 가정. R43 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 5.0;
        :>> '목표값' = 3.0;
        :>> '단위' = "초";
    }
    requirement <'M4e-16'> '위치 유지' : '상한 척도' {
        doc /* 대원이 떠난 뒤 드론이 남은 조난자의 위치를 잡을 때까지 걸린 시간. 근거: 가정. R43 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 10.0;
        :>> '목표값' = 5.0;
        :>> '단위' = "초";
    }
}
