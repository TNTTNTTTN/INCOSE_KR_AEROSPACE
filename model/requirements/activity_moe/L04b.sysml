// 활동별 척도: L04b 접촉과 지원
package MOE_L04b {
    private import DoDAF_Meta::*;
    private import MOE::*;
    doc /* 활동마다 척도 하나. 상위 척도는 trace/MOE_Derivation, 대상 활동은 trace/MOE_to_Activity에 적는다. */

    requirement <'M4b-01'> '지원 지시' : '상한 척도' {
        doc /* 조난자 확인에서 지원 지시까지 걸린 시간. 근거: 지시 전파 예산 120초의 배분 */
        @Basis { kind = BasisKind::allocated; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 30.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-02'> '명령 도달' : '상한 척도' {
        doc /* 지시에서 스테이션이 명령을 받을 때까지 걸린 시간. 근거: 지시 전파 예산 120초의 배분 */
        @Basis { kind = BasisKind::allocated; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 20.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-03'> '지원 발진' : '상한 척도' {
        doc /* 명령 수신에서 발진까지 걸린 시간. 근거: 지시 전파 예산 120초의 배분 */
        @Basis { kind = BasisKind::allocated; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 20.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-04'> '현장 도착' : '상한 척도' {
        doc /* 발진에서 투하 지점 확인까지 걸린 시간. 근거: L04b-1.2를 이어받음 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 6.0;
        :>> '목표값' = 5.0;
        :>> '단위' = "분";
    }
    requirement <'M4b-05'> '안전 투하' : '하한 척도' {
        doc /* 사람과 5 m 이상 떨어진 안전한 곳에 내린 비율. 근거: R18 (가정) */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 100.0;
        :>> '목표값' = 100.0;
        :>> '단위' = "%";
    }
    requirement <'M4b-06'> '보온 시작' : '상한 척도' {
        doc /* 물품 투하에서 보온 시작까지 걸린 시간. 근거: L04b-1.3을 이어받음 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 2.0;
        :>> '목표값' = 1.5;
        :>> '단위' = "분";
    }
    requirement <'M4b-07'> '문답 응답' : '하한 척도' {
        doc /* 상태 질문 가운데 답을 얻은 비율. 근거: 가정. 답이 없으면 못 움직이는 것으로 본다 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 80.0;
        :>> '목표값' = 90.0;
        :>> '단위' = "%";
    }
    requirement <'M4b-08'> '추정 정확도' : '하한 척도' {
        doc /* 보행 가능 여부를 맞게 추정한 비율. 근거: L04b-2를 이어받음 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 90.0;
        :>> '목표값' = 95.0;
        :>> '단위' = "%";
    }
    requirement <'M4b-09'> '송신 완료' : '상한 척도' {
        doc /* 보고 작성에서 송신 완료까지 걸린 시간. 근거: 가정 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 10.0;
        :>> '목표값' = 5.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-10'> '중계 지연' : '상한 척도' {
        doc /* 스테이션이 받아서 통제장비에 닿을 때까지 걸린 시간. 근거: 가정. M3-13과 같은 값 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 5.0;
        :>> '목표값' = 2.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-11'> '판단 요청' : '상한 척도' {
        doc /* 보고 수신에서 판단 요청까지 걸린 시간. 근거: 결정 예산 180초의 배분 */
        @Basis { kind = BasisKind::allocated; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 40.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-12'> '이동 방식 결정' : '상한 척도' {
        doc /* 판단 요청에서 이동 방식을 정할 때까지 걸린 시간. 근거: 결정 예산 180초의 배분. 남는 30초는 안내 전달 */
        @Basis { kind = BasisKind::allocated; }
        :>> '한계값' = 90.0;
        :>> '목표값' = 60.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-13'> '무사 도착' : '하한 척도' {
        doc /* 안내 경로를 벗어나지 않고 도착한 비율. 근거: 가정 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 95.0;
        :>> '목표값' = 98.0;
        :>> '단위' = "%";
    }
    requirement <'M4b-14'> '보온 조치' : '하한 척도' {
        doc /* 안내한 보온 조치를 끝까지 따라 한 비율. 근거: 가정 */
        @Basis { kind = BasisKind::assumed; }
        :>> '한계값' = 90.0;
        :>> '목표값' = 95.0;
        :>> '단위' = "%";
    }
    requirement <'M4b-15'> '최장 끊김' : '상한 척도' {
        doc /* 위치 알림이나 조명이 끊긴 가장 긴 시간. 근거: L04d-2를 이어받음 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 30.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-16'> '바꿔 묻기' : '상한 척도' {
        doc /* 말로 답을 얻지 못한 때부터 그림과 불빛으로 물을 때까지 걸린 시간. 근거: 문답 예산 120초의 배분. R41 */
        @Basis { kind = BasisKind::allocated; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 15.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-17'> '두 번 답하기' : '상한 척도' {
        doc /* 두 번 묻고 답을 모두 받을 때까지 걸린 시간. 근거: 문답 예산 120초의 배분. R41 */
        @Basis { kind = BasisKind::allocated; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 40.0;
        :>> '단위' = "초";
    }
    requirement <'M4b-18'> '답 인식' : '하한 척도' {
        doc /* 팔 신호와 카드 답을 맞게 읽은 비율. 근거: L04b-2.3을 이어받음. R41 */
        @Basis { kind = BasisKind::inherited; }
        :>> '한계값' = 95.0;
        :>> '목표값' = 98.0;
        :>> '단위' = "%";
    }
}
