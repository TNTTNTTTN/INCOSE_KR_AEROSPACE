// 교환 54개 (OV-3)
package OA_Exchange {
    private import DoDAF_Meta::*;
    private import OA_Comm::*;
    doc /* 보내는 쪽과 받는 쪽은 여기에 적지 않는다. behavior/의 flow와 trace/OA_Allocation에서 끌어낸다. 빠진 번호는 결번이며 다시 쓰지 않는다. */

    item def <E03> '공역 사용 승인' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E07> '도착 예상 시각, 인계 위치' {
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "1, 6"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E08> '인계 확인' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E09> '위치와 시각 신호' {
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'위성항법 신호'; backup = CommMeans::'예비 없음'; remark = "약해진 것만으로는 한계로 보지 않고, 오차가 한계를 넘으면 L05로 간다 (R13)"; }
    }
    item def <E10> '기상 외란' {
        @ExchangeInfo { importance = Importance::disturbance; relatedMoE = "4"; }
        @CommPlan { primary = CommMeans::'통신 아님'; backup = CommMeans::'통신 아님'; remark = "날씨의 영향"; }
    }
    item def <E14> '구조 안내, 구호 물품' {
        doc /* 말, 불빛, 그림 카드로 함께 알린다(R41) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "2, 6"; }
        @CommPlan { primary = CommMeans::'소리와 불빛'; backup = CommMeans::'현장 무전'; remark = "지원 드론이 구호 물품과 함께 내려 준 무전기로 이어 말한다 (L04b-1.4)"; }
    }
    item def <E15> '응답 신호' {
        doc /* 손 흔들기, 음성, 불빛 */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'소리와 불빛'; backup = CommMeans::'현장 무전'; }
    }
    item def <E17> '운용인원 교육' {
        @ExchangeInfo { importance = Importance::low; relatedMoE = "7"; }
        @CommPlan { primary = CommMeans::'통신 아님'; backup = CommMeans::'통신 아님'; remark = "모여서 교육"; }
    }
    item def <E18> '스테이션 점검, 보급, 정비' {
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "적합성"; }
        @CommPlan { primary = CommMeans::'통신 아님'; backup = CommMeans::'통신 아님'; remark = "사람과 물품이 직접 간다"; }
    }
    item def <E19> '임무 기록' {
        doc /* 얼굴, 이름, 연락처를 가린 뒤에 넘긴다(R45) */
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "7, 10"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'예비 없음'; remark = "저장 매체로 옮긴다"; }
    }
    item def <E20> '검증한 모델' {
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "7"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'예비 없음'; remark = "저장 매체로 옮긴다"; }
    }
    item def <E21> '명령 전달, 임무 분배, 발진, 충전' {
        doc /* 보낸 쪽 확인(R27), 암호화(R28) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 2, 8, 10"; }
        @CommPlan { primary = CommMeans::'드론 데이터링크'; backup = CommMeans::'예비 없음'; remark = "끊기면 10분까지 스스로 잇는다 (R21)"; }
    }
    item def <E22> '상황, 상태, 판단 근거, 교대 회수' {
        doc /* 암호화(R28) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "2, 7"; }
        @CommPlan { primary = CommMeans::'드론 데이터링크'; backup = CommMeans::'예비 없음'; remark = "끊기면 저장했다가 보낸다"; }
    }
    item def <E23> '임무 시스템 장착, 정비, 모델 탑재' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "적합성"; }
        @CommPlan { primary = CommMeans::'통신 아님'; backup = CommMeans::'통신 아님'; remark = "사람이 직접 단다"; }
    }
    item def <E24> '장착 지시' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E26> '정비 결과' {
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "적합성"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E27> '교육용 임무 기록' {
        @ExchangeInfo { importance = Importance::low; relatedMoE = "7"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'예비 없음'; remark = "저장 매체로 옮긴다"; }
    }
    item def <E28> '공역 사용 요청' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E29> '조난 신고' {
        doc /* 위치(국가지점번호나 탐방로 표지부터), 인원, 매몰 여부, 비컨 착용 여부. 통화권 밖에서는 비상 전화(R36). 매몰자를 찾은 뒤 다시 켠 전화도 포함(R26) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 8"; }
        @CommPlan { primary = CommMeans::'휴대전화'; backup = CommMeans::'탐방로 비상 전화'; remark = "음성이 안 되면 문자로, 통화권 밖이면 비상 전화로 신고한다 (R36). 신고를 못 하면 미하산 통보가 대신한다 (R35)"; }
    }
    item def <E30> '출동 지령' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E31> '상황 보고, 종료 보고' {
        doc /* 구조대 조가 모자라면 더 요청한다(R51) */
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'위성 통신'; remark = "지휘차 위성"; }
    }
    item def <E32> '기상과 눈사태 위험 정보' {
        doc /* 대설특보도 여기로 받는다(R48) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "2, 5"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E33> '임무 명령' {
        doc /* 통신중계가 끊기면 위성 예비 경로(R31). 보낸 쪽 확인(R27), 암호화(R28) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 10"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'위성 통신'; remark = "통신중계가 끊기면 위성으로 바꾼다 (R31)"; }
    }
    item def <E34> '현장 영상, 탐지 결과, 경고' {
        doc /* 스테이션 전원 상태와 남은 시간 포함(R29). 통신중계가 끊기면 위성 예비 경로(R31). 암호화(R28) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 4, 7"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'위성 통신'; remark = "통신중계가 끊기면 위성으로 바꾼다 (R31)"; }
    }
    item def <E35> '비컨과 반사판 신호' {
        doc /* 착용한 사람만 해당 */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "8, 9"; }
        @CommPlan { primary = CommMeans::'비컨과 반사판'; backup = CommMeans::'예비 없음'; remark = "착용하지 않은 사람은 구조견과 탐침으로 찾는다 (L03-4.5)"; }
    }
    item def <E36> '매몰 위치 표시' {
        doc /* 색 표지, 불빛, 좌표 */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "8, 9"; }
        @CommPlan { primary = CommMeans::'소리와 불빛'; backup = CommMeans::'재난안전통신망'; remark = "구조대에는 좌표도 함께 보낸다"; }
    }
    item def <E37> '안전 경로, 조난자 위치' {
        doc /* 들것으로 피할 안전 지점도 함께 보낸다(R42). 드론이 길을 살핀 뒤 지나도 된다는 확인도 보낸다(R49). 한 사람씩 지날 눈사태 길목과 그 앞뒤의 안전한 자리를 표시한다(R52) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 5"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'드론 공중 중계'; }
    }
    item def <E38> '2차 눈사태 대피 경보' {
        doc /* 소리와 깜박이는 빨간 불빛, 무전(R41). 구조대에는 징후인지 이미 쏟아지는지 구분해 알린다(R43) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "2, 5"; }
        @CommPlan { primary = CommMeans::'소리와 불빛'; backup = CommMeans::'현장 무전'; remark = "소리, 불빛, 무전을 한꺼번에 쓴다"; }
    }
    item def <E39> '사면 변화' {
        doc /* 균열, 눈 처마, 적설 이동 */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "5"; }
        @CommPlan { primary = CommMeans::'통신 아님'; backup = CommMeans::'통신 아님'; remark = "드론이 직접 관측한다"; }
    }
    item def <E40> '발굴, 응급 처치, 이송' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "2, 9"; }
        @CommPlan { primary = CommMeans::'통신 아님'; backup = CommMeans::'통신 아님'; remark = "사람이 직접 한다"; }
    }
    item def <E41> '조난자 상태와 처치 기록' {
        doc /* 매몰 시간, 기도 상태, 중심 체온 등 */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "6"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'드론 공중 중계'; remark = "안 되면 종이 기록표를 환자와 함께 보낸다"; }
    }
    item def <E42> '구조 지시' {
        doc /* 대설특보 때 전진 대기 지시(R48)와 쉬던 조를 보내는 지시(R51)도 여기에 든다 */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 5"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'드론 공중 중계'; }
    }
    item def <E43> '구조대 위치와 진행 보고' {
        doc /* 대피할 때 남겨 둔 조난자가 있으면 그 위치도 보낸다(R43) */
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "5"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'드론 공중 중계'; }
    }
    item def <E44> '환자 인계' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 6"; }
        @CommPlan { primary = CommMeans::'통신 아님'; backup = CommMeans::'통신 아님'; remark = "환자와 기록을 직접 넘긴다"; }
    }
    item def <E45> '부상과 보행 상태 응답' {
        doc /* 음성 문답. 말이 통하지 않으면 팔 신호나 그림 카드로 답한다(R41) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "2, 6"; }
        @CommPlan { primary = CommMeans::'소리와 불빛'; backup = CommMeans::'현장 무전'; }
    }
    item def <E46> '판단 요청과 근거' {
        doc /* 전진 대기 자리(R48)와 위험이 보이는 길(R49)도 올린다 */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "7, 10"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'위성 통신'; remark = "지휘차 위성"; }
    }
    item def <E47> '판단 결과와 지시' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "7, 10"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'위성 통신'; remark = "지휘차 위성"; }
    }
    item def <E48> '동행자 발굴 안내' {
        doc /* 2차 눈사태를 피할 자리, 통화할 사람과 찾을 사람 나누기(R26), 비컨과 탐침으로 찾는 방법, 파내는 방법 */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "9"; }
        @CommPlan { primary = CommMeans::'휴대전화'; backup = CommMeans::'소리와 불빛'; remark = "통화가 끊기면 문자로, 드론이 닿으면 스피커로 잇는다 (R32). 비컨으로 찾는 사람은 전화를 끈다 (R26)"; }
    }
    item def <E49> '발굴 안내 방송' {
        doc /* 드론 스피커로 119 안내서와 같은 내용을 미리 녹음해 튼다(R32) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "9"; }
        @CommPlan { primary = CommMeans::'소리와 불빛'; backup = CommMeans::'휴대전화'; remark = "119 통화가 살아 있으면 통화가 먼저다 (R32)"; }
    }
    item def <E50> '드론 실시간 위치' {
        doc /* 떠 있는 드론의 위치와 고도(R33) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "5"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; remark = "끊기면 말로 알린다"; }
    }
    item def <E51> '구조 헬기 진입 통보' {
        doc /* 들어올 구역, 고도, 시각(R33) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "5"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E52> '드론 위치와 구역 비움 확인' {
        doc /* 모두 나간 것을 확인해 알린다(R33) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "5"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'현장 무전'; remark = "무전이 안 되면 현장 지휘관이 현장 무전으로 알린다"; }
    }
    item def <E53> '현장 기상과 사면 관측' {
        doc /* 드론이 본 바람, 눈, 사면 변화(R34) */
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "5"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E54> '입산 신고, 하산 알림' {
        doc /* 일행, 연락처, 길, 돌아올 시각, 비컨 착용 여부(R35) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'휴대전화'; backup = CommMeans::'예비 없음'; remark = "통화가 안 되면 탐방로 입구에서 직접 남긴다"; }
    }
    item def <E55> '미하산 통보' {
        doc /* 인원, 계획한 길, 마지막으로 확인된 곳, 연락처(R35) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E56> '대설특보와 눈사태 위험 알림' {
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E57> '남은 사람 확인, 하산 안내' {
        doc /* 특보로 탐방로를 막을 때(R35) */
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "1, 2"; }
        @CommPlan { primary = CommMeans::'휴대전화'; backup = CommMeans::'소리와 불빛'; remark = "통화가 안 되면 대피소 방송으로 알린다"; }
    }
    item def <E58> '이송할 병원 문의' {
        doc /* 인원, 매몰 여부, 저체온과 심정지 가능성, 인계 예상 시각. 이름은 넣지 않는다(R37) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 6"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; remark = "이름은 넣지 않는다 (R37)"; }
    }
    item def <E59> '받을 수 있는지 회신' {
        doc /* 병상, 저체온 치료 방법, 받을 수 있는 시각(R37) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 6"; }
        @CommPlan { primary = CommMeans::'기관 전산망'; backup = CommMeans::'휴대전화'; }
    }
    item def <E60> '이송할 병원 알림' {
        doc /* 정해진 병원과 인계 지점(R37) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 6"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'위성 통신'; remark = "지휘차 위성"; }
    }
    item def <E61> '구조대원 위치, 경보 확인' {
        doc /* 위치는 단말이 스스로 보내고, 경보는 대원이 단추로 확인한다(R38) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "5"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'드론 공중 중계'; remark = "끊기면 저장했다가 다시 보낸다 (R38)"; }
    }
    item def <E62> '지휘 대행 알림' {
        doc /* 누가 언제부터 지휘를 맡는지. 다시 돌려줄 때도 보낸다(R40) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "5, 7, 10"; }
        @CommPlan { primary = CommMeans::'재난안전통신망'; backup = CommMeans::'위성 통신'; remark = "지휘차 위성. 구조대에는 다음 무전 교신에서 다시 알린다"; }
    }
    item def <E63> '봤다는 신호' {
        doc /* 흰 불빛과 소리를 1분에 세 번. 찾았고 구조가 온다는 뜻이다(R41) */
        @ExchangeInfo { importance = Importance::high; relatedMoE = "1, 6"; }
        @CommPlan { primary = CommMeans::'소리와 불빛'; backup = CommMeans::'예비 없음'; remark = "불빛과 소리를 함께 써서 하나가 막혀도 남는다 (R41)"; }
    }
    item def <E64> '촬영과 신호 안내' {
        doc /* 드론이 사람을 찍는다는 사실(R44)과 불빛 신호 네 가지의 뜻(R41)을 그림으로 미리 알린다 */
        @ExchangeInfo { importance = Importance::medium; relatedMoE = "2"; }
        @CommPlan { primary = CommMeans::'소리와 불빛'; backup = CommMeans::'휴대전화'; remark = "탐방로 입구의 그림 안내판. 앱으로 신고하면 화면에도 보인다"; }
    }
}
