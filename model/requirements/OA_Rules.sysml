// 운용 규칙 R10~R52 (OV-6a)
package OA_Rules {
    private import DoDAF_Meta::*;
    private import OA_Structure::*;
    doc /* 원본 문서에는 규칙표가 없다. 본문, 표, 용어에서 번호와 함께 나온 설명을 모아 한 문장으로 정리했다. R1~R9, R12, R17은 원본에 나오지 않는다. 문구는 팀 확인이 필요하다. */

    requirement def '운용 규칙' {
        subject '운용' : '눈사태 구조 운용';
    }

    requirement <R10> '장착 확인' : '운용 규칙' {
        doc /* 임무 계획에 맞는 임무 시스템을 장착했을 때만 출동한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R11> '판단 근거 첨부' : '운용 규칙' {
        doc /* 사람에게 올리는 판단 요청에는 근거와 확신 정도를 붙인다. 시스템은 근거만 주고 정하는 것은 사람이다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R13> '항법 신호 저하' : '운용 규칙' {
        doc /* 위성항법 신호가 약해진 것만으로는 한계로 보지 않는다. 위치 오차가 한계를 넘으면 L05로 간다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R14> '탐지 모델 고정' : '운용 규칙' {
        doc /* 임무 중에는 탐지 모델을 바꾸지 않는다. 검증과 배포 승인을 거친 모델만 다음 출동 전에 싣는다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R15> '공중 교대' : '운용 규칙' {
        doc /* 다음 기체가 자리를 잡은 뒤 앞 기체를 거둔다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R16> '투입 결정' : '운용 규칙' {
        doc /* 드론 투입은 현장 지휘관이 정한다. 미리 승인한 조건이면 수색 드론 발진까지 바로 할 수 있다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R18> '안전 투하' : '운용 규칙' {
        doc /* 구호 물품은 사람과 5 m 이상 떨어진 안전한 곳에 내린다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R19> '대피 경보와 재진입' : '운용 규칙' {
        doc /* 2차 눈사태 대피 경보는 사람 승인 없이 시스템이 바로 울린다. 대피 뒤 재진입은 현장 지휘관이 정한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R20> '매몰 위치 표시 우선' : '운용 규칙' {
        doc /* 매몰 신호가 있으면 매몰 위치 표시를 먼저 한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R21> '자율 지속' : '운용 규칙' {
        doc /* 통신이 끊겨도 10분까지 하달받은 임무를 스스로 잇는다. 넘으면 대기하거나 복귀한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R22> '낮은 확신 탐지 보고' : '운용 규칙' {
        doc /* 확신이 낮은 탐지도 버리지 않고 사람에게 올린다. 탐색을 마친 곳과 못 본 곳을 구분해 기록한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R23> '탐색 종료 결정' : '운용 규칙' {
        doc /* 탐색 종료와 구조 순서는 현장 지휘관이 정한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R24> '안전 복귀 우선' : '운용 규칙' {
        doc /* 결빙, 강풍, 배터리 부족이면 임무보다 안전한 복귀를 먼저 한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R25> 'R25 (내용 미기재)' : '운용 규칙' {
        doc /* 원본에 번호만 있고 내용이 없다. CTX-06, PP-06, 데이터와 모델 관리 항목에서 인용된다 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <R26> '동행자 발굴 안내' : '운용 규칙' {
        doc /* 매몰자가 있으면 119가 신고 통화에서 바로 찾고 파내는 방법을 안내한다. 둘 이상이면 한 사람만 떨어져 통화하고, 혼자면 위치를 알린 뒤 전화를 끄고 찾는다. 매몰자를 찾으면 전화를 다시 켠다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R27> '명령 보낸 쪽 확인' : '운용 규칙' {
        doc /* 드론은 허가된 통제장비가 보냈고 바뀌거나 다시 보낸 것이 아님을 확인한 명령만 따른다. 확인되지 않으면 실행하지 않고 알리며 하던 임무를 잇는다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R28> '명령과 영상 암호화' : '운용 규칙' {
        doc /* 무선으로 주고받는 명령과 영상은 암호화한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R29> '스테이션 자립' : '운용 규칙' {
        doc /* 드론 스테이션은 외부 전기와 보급이 끊겨도 39시간(대기 36 + 임무 3) 동안 출동할 수 있어야 한다. 남은 시간을 보고한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R30> '배터리 자동 교체' : '운용 규칙' {
        doc /* 교대 때 스테이션이 배터리를 자동으로 갈아 끼운다. 자동 교체가 멈추면 실린 채로 충전한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R31> '위성 예비 경로' : '운용 규칙' {
        doc /* 통신중계가 끊기면 통제장비와 드론 스테이션을 위성 예비 경로로 바로 잇는다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R32> '끊긴 신고 통화 잇기' : '운용 규칙' {
        doc /* 첫 통화에서 위치부터 받는다. 통화가 끊기면 문자로 잇고, 드론이 닿으면 스피커로 발굴 안내를 잇는다. 119 통화가 살아 있으면 통화가 먼저다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R33> '헬기 구역 비움' : '운용 규칙' {
        doc /* 드론의 실시간 위치를 항공 교통 당국과 구조 헬기에 알린다. 헬기가 들어오면 드론이 먼저 구역을 비우고, 비운 것을 확인해 알린 뒤 헬기가 들어온다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R34> '현장 관측 공유' : '운용 규칙' {
        doc /* 드론이 본 현장의 바람, 눈, 사면 변화를 기상과 눈사태 정보에 보낸다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R35> '입산 신고와 하산 확인' : '운용 규칙' {
        doc /* 입산 신고를 받고 하산을 확인한다. 돌아올 시각에서 60분 안에 확인되지 않으면 119에 알린다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R36> '비상 전화' : '운용 규칙' {
        doc /* 눈사태 위험 구간에는 휴대전화가 안 되는 곳에서도 119로 이어지는 비상 전화를 둔다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R37> '이송할 병원 확정' : '운용 규칙' {
        doc /* 119가 병상과 저체온 치료 가능 여부를 먼저 물어, 구조대가 닿기 전에 받을 병원을 정한다. 세 곳 안에 정해지지 않으면 우선 수용 병원으로 보낸다. 문의에 이름은 넣지 않는다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R38> '구조대 단말 조건' : '운용 규칙' {
        doc /* 구조대 단말은 장갑을 끼고 쓸 수 있고, 위치를 스스로 보내고, 소리와 진동과 불빛으로 경보를 알리며, 영하 25도에서 6시간 버티고, 비컨 신호를 방해하지 않아야 한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R39> '운용인원 교대' : '운용 규칙' {
        doc /* 운용인원은 세 사람씩 두 조가 번갈아 맡는다. 자리를 넘길 때 5분 동안 함께 본다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R40> '지휘 대행' : '운용 규칙' {
        doc /* 현장 지휘관이 답하지 못하면 미리 정한 대행이 1순위, 2순위 차례로 맡는다. 아무도 맡지 못하면 새 투입, 재진입, 탐색 종료를 하지 않는다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R41> '불빛과 그림 신호' : '운용 규칙' {
        doc /* 말이 통하지 않아도 알아볼 불빛 신호 네 가지, 그림 카드, 팔 신호로 묻고 답한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R42> '위험 구역 밖 이송' : '운용 규칙' {
        doc /* 구조대는 위험 구역에서 급한 처치만 하고 조난자를 안전 지점으로 먼저 옮긴다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R43> '대피 순서' : '운용 규칙' {
        doc /* 징후 단계이면 걷지 못하는 조난자와 함께 피하고, 눈이 이미 쏟아지면 대원부터 피한다. 순서는 출동 전에 정해 둔다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R44> '촬영 알림' : '운용 규칙' {
        doc /* 드론이 사람을 찍는다는 사실을 입산 신고와 입구 안내, 개인정보포털로 미리 알린다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R45> '원본 영상 삭제' : '운용 규칙' {
        doc /* 원본 영상은 임무가 끝난 뒤 30일 안에 지운다. 기록은 얼굴, 이름, 연락처를 가린 뒤에 넘긴다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R46> '겨울 구성' : '운용 규칙' {
        doc /* 겨울철 대책 기간과 산에 눈이 있는 동안 비컨 수신 장치를 단 겨울 구성을 쓴다. 기간이 끝나고 눈이 없을 때만 뗀다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R47> '눈 없는 철 활용' : '운용 규칙' {
        doc /* 눈이 없는 동안에는 일반 산악 수색에 쓴다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R48> '전진 대기' : '운용 규칙' {
        doc /* 대설특보가 나오면 산악구조대는 눈사태 위험 구간 1.5 km 안에서 전진 대기한다. 인계 지점이 500 m 안이면 2.2 km까지 된다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R49> '통과 확인' : '운용 규칙' {
        doc /* 드론이 길을 살피고 통과 확인을 보내기 전에는 위험 구역 입구까지만 간다. 위험이 보이거나 10분이 지나도 확인이 없으면 현장 지휘관이 정한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R50> '구조대 조 인원' : '운용 규칙' {
        doc /* 산악구조대 한 조는 여섯 사람이다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R51> '대기 조와 쉬는 조' : '운용 규칙' {
        doc /* 대기 자리마다 두 조를 두고 12시간마다 바꾼다. 신고가 들어오면 쉬던 조도 깨우고, 걷지 못하는 조난자 한 사람에 한 조를 붙인다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <R52> '눈사태 길목 통과' : '운용 규칙' {
        doc /* 눈사태 길목은 한 사람씩 지나고 처치 담당이 먼저 간다. 길목이 더 있으면 그 길이의 10배만큼 가까운 곳에서 대기한다 */
        @Basis { kind = BasisKind::summarized; }
    }
}
