// 구간별 예산과 설계 척도 L01~L06 (L3, L4)
package MOE_Budget {
    private import DoDAF_Meta::*;
    private import MOE::*;
    doc /* 원본 문서에는 이 층의 정의표가 없고 번호만 인용된다. 활동별 척도가 "이어받은" 값과 본문에서 확인되는 값만 적었다. L2 척도와의 상하 관계도 원본에 없어 비워 두었다. */

    requirement <'L01-1'> '접수에서 투입 결정' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 2.0;
        :>> '단위' = "분";
    }
    requirement <'L01-1.1'> '신고 접수에서 출동 지령까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-02 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 45.0;
        :>> '단위' = "초";
    }
    requirement <'L01-1.2'> '투입 판단 예산' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '단위' = "초";
    }
    requirement <'L01-3'> '접수에서 동행자 탐색 시작' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 150.0;
        :>> '단위' = "초";
    }
    requirement <'L01-3.1'> '통화하는 사람과 비컨으로 찾는 사람의 거리' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-28 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 10.0;
        :>> '목표값' = 25.0;
        :>> '단위' = "m";
    }
    requirement <'L01-3.2'> '혼자일 때 접수에서 탐색 시작' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 120.0;
        :>> '단위' = "초";
    }
    requirement <'L01-3.3'> '매몰자를 찾은 뒤 119와 다시 통화할 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M3-19 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 2.0;
        :>> '목표값' = 1.0;
        :>> '단위' = "분";
    }
    requirement <'L01-4'> '신고 통화가 끊길 때의 안내' : '척도' {
        doc /* 첫 통화에서 위치부터 받고, 끊기면 문자로 잇고, 드론이 닿으면 스피커로 잇는다 (R32) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L01-4.1'> '통화 시작에서 위치와 인원을 받을 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-27 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 15.0;
        :>> '단위' = "초";
    }
    requirement <'L01-4.2'> '통화가 끊긴 뒤 되걸거나 문자를 보낼 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-19 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 30.0;
        :>> '단위' = "초";
    }
    requirement <'L01-4.3'> '드론이 구역에 닿은 뒤 안내 방송을 시작할 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M3-17 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 15.0;
        :>> '단위' = "초";
    }
    requirement <'L01-5'> '통화권 밖의 첫 신고' : '척도' {
        doc /* 입산 신고와 하산 확인, 비상 전화 (R35, R36) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L01-5.1'> '돌아올 시각이 지난 뒤 119에 알릴 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-26 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 30.0;
        :>> '단위' = "분";
    }
    requirement <'L01-5.2'> '특보를 받고 산에 남은 사람을 모두 확인할 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-23 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 15.0;
        :>> '단위' = "분";
    }
    requirement <'L01-5.3'> '일행, 길, 돌아올 시각을 남기고 입산한 사람의 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-20 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 90.0;
        :>> '목표값' = 98.0;
        :>> '단위' = "%";
    }
    requirement <'L01-5.4'> '눈사태 위험 구간에서 가장 가까운 비상 전화까지 거리' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-25 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 500.0;
        :>> '목표값' = 300.0;
        :>> '단위' = "m";
    }
    requirement <'L02-1'> '접수에서 임무 하달' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 5.0;
        :>> '단위' = "분";
    }
    requirement <'L02-1.1'> '투입 결정에서 구역별 계획 확정까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-09 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 40.0;
        :>> '단위' = "초";
    }
    requirement <'L02-1.2'> '공역 사용 요청에서 승인까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-10 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 30.0;
        :>> '단위' = "초";
    }
    requirement <'L02-1.3'> '승인에서 스테이션이 명령을 받을 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-11 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 30.0;
        :>> '단위' = "초";
    }
    requirement <'L02-2'> '하달에서 구역 도착' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 3.0;
        :>> '단위' = "분";
    }
    requirement <'L02-2.1'> '명령 수신에서 수색 드론 3기 발진까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-13 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 40.0;
        :>> '단위' = "초";
    }
    requirement <'L02-2.4'> '발진에서 탐색 구역 도착까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-14 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 120.0;
        :>> '목표값' = 100.0;
        :>> '단위' = "초";
    }
    requirement <'L02-3'> '바로 출동할 수 있는 기체 수' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M6-11 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 7.0;
        :>> '목표값' = 9.0;
        :>> '단위' = "기";
    }
    requirement <'L02-3.1'> '소형 드론 한 대가 출동할 수 있는 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M6-07 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 97.0;
        :>> '목표값' = 98.0;
        :>> '단위' = "%";
    }
    requirement <'L02-3.2'> '스테이션이 바로 쓸 수 있는 상태인 시간 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M6-05 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 98.0;
        :>> '목표값' = 99.0;
        :>> '단위' = "%";
    }
    requirement <'L02-3.3'> '11월 15일에 겨울 구성이 아닌 기체 수' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M6-24 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.0;
        :>> '목표값' = 0.0;
        :>> '단위' = "기";
    }
    requirement <'L02-3.4'> '구성을 바꾸느라 한 번에 빼 둔 기체 수' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M6-23 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 3.0;
        :>> '목표값' = 2.0;
        :>> '단위' = "기";
    }
    requirement <'L02-3.5'> '구성 전환 관련 척도' : '척도' {
        doc /* 원본은 "L02-3.3~L02-3.6"의 범위로만 언급한다 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L02-3.6'> '눈이 갑자기 올 때 되돌리기' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 100.0;
        :>> '단위' = "분";
    }
    requirement <'L02-4'> '외부 전기와 보급 없이 출동할 수 있게 유지한 시간' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-14 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 39.0;
        :>> '목표값' = 75.0;
        :>> '단위' = "시간";
    }
    requirement <'L02-4.1'> '정전에서 예비 전원으로 바뀔 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-13 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 10.0;
        :>> '목표값' = 5.0;
        :>> '단위' = "초";
    }
    requirement <'L02-4.2'> '돌아온 기체가 착륙해서 다시 뜰 수 있을 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-17 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 33.0;
        :>> '목표값' = 20.0;
        :>> '단위' = "분";
    }
    requirement <'L02-4.4'> 'L02-4.4 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L02-4.5'> '배터리 세트 수' : '하한 척도' {
        doc /* 기체에 실린 것까지 센 수. 충전을 전혀 못 하면 27세트 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 12.0;
        :>> '단위' = "세트";
    }
    requirement <'L02-4.6'> '빼낸 배터리를 충전하고 예열해 다시 쓸 수 있을 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M6-04 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 45.0;
        :>> '목표값' = 30.0;
        :>> '단위' = "분";
    }
    requirement <'L02-5'> '통제장비와 스테이션 사이 예비 통신' : '척도' {
        doc /* 통신중계가 끊겨도 위성으로 명령과 영상을 잇는다 (R31) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L02-5.1'> '끊김에서 명령과 경고가 다시 오갈 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-16 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 15.0;
        :>> '단위' = "초";
    }
    requirement <'L02-5.2'> 'L02-5.2 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L02-5.3'> 'L02-5.3 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L02-6'> '운용인원 교대' : '척도' {
        doc /* 세 사람씩 두 조가 번갈아 맡는다 (R39) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L02-6.1'> '한 사람이 화면을 이어서 본 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-27 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 120.0;
        :>> '목표값' = 60.0;
        :>> '단위' = "분";
    }
    requirement <'L02-6.3'> '자리를 넘기며 두 사람이 함께 본 시간' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-28 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 5.0;
        :>> '목표값' = 10.0;
        :>> '단위' = "분";
    }
    requirement <'L02-7'> '지휘 대행' : '척도' {
        doc /* 답하지 못하면 미리 정한 대행이 맡는다 (R40) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L02-7.1'> '지휘관 무응답에서 대행 시작' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 180.0;
        :>> '단위' = "초";
    }
    requirement <'L03-1'> 'L03-1 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다. 하위 척도: M3-11 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L03-1.1'> 'L03-1.1 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다. 하위 척도: M1-05 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L03-1.3'> '눈 위의 고립자를 1회 통과로 탐지할 확률' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M3-03 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 95.0;
        :>> '목표값' = 98.0;
        :>> '단위' = "%";
    }
    requirement <'L03-1.6'> '고립자 확인 예산' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 5.0;
        :>> '단위' = "분";
    }
    requirement <'L03-1.8'> 'L03-1.8 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다. 하위 척도: M3-16 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L03-2'> '확정한 고립자 위치의 오차' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M3-10 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 10.0;
        :>> '목표값' = 5.0;
        :>> '단위' = "m";
    }
    requirement <'L03-4.1'> '신호 포착에서 위치 확정까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M3-05 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 120.0;
        :>> '목표값' = 90.0;
        :>> '단위' = "초";
    }
    requirement <'L03-4.3'> '표시한 지점과 실제 매몰 위치의 거리' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M3-06 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 2.0;
        :>> '목표값' = 1.0;
        :>> '단위' = "m";
    }
    requirement <'L03-4.4'> 'L03-4.4 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L03-4.5'> '비컨을 착용하지 않은 매몰자 탐색' : '척도' {
        doc /* 착용하지 않은 사람은 구조견과 탐침으로 찾는다. 역할 분담은 미정 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L04b-1'> '확인에서 보온 시작' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 15.0;
        :>> '단위' = "분";
    }
    requirement <'L04b-1.1'> '지원 지시 전파' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 120.0;
        :>> '단위' = "초";
    }
    requirement <'L04b-1.2'> '발진에서 투하 지점 확인까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4b-04 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 6.0;
        :>> '목표값' = 5.0;
        :>> '단위' = "분";
    }
    requirement <'L04b-1.3'> '물품 투하에서 보온 시작까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4b-06 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 2.0;
        :>> '목표값' = 1.5;
        :>> '단위' = "분";
    }
    requirement <'L04b-1.4'> '물품과 함께 내리는 무전기' : '척도' {
        doc /* 지원 드론이 구호 물품과 함께 내려 준 무전기로 이어 말한다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L04b-2'> '보행 가능 여부를 맞게 추정한 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4b-08 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 90.0;
        :>> '목표값' = 95.0;
        :>> '단위' = "%";
    }
    requirement <'L04b-2.2'> 'L04b-2.2 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다. 하위 척도: M3-08, M4b-07 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L04b-2.3'> '팔 신호와 카드 답을 맞게 읽은 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4b-18 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 95.0;
        :>> '목표값' = 98.0;
        :>> '단위' = "%";
    }
    requirement <'L04b-4'> '구호 물품 안전 투하' : '척도' {
        doc /* 사람과 떨어진 안전한 곳에 내린다. 하위 척도는 M4b-05 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L04b-5.1'> '말이 통하지 않을 때 문답' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 120.0;
        :>> '단위' = "초";
    }
    requirement <'L04b-5.2'> '이동 방식 결정' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 180.0;
        :>> '단위' = "초";
    }
    requirement <'L04b-6'> '말이 통하지 않을 때의 신호' : '척도' {
        doc /* 불빛 신호 네 가지와 그림 카드 (R41) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L04b-6.1'> '피하라는 신호의 뜻을 맞게 안 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4e-13 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 85.0;
        :>> '목표값' = 95.0;
        :>> '단위' = "%";
    }
    requirement <'L04b-6.3'> '사람을 찾은 뒤 봤다는 신호를 보낼 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M3-22 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 15.0;
        :>> '단위' = "초";
    }
    requirement <'L04d-2'> '위치 알림이나 조명이 끊긴 가장 긴 시간 / 최소 지원 편성 3기를 유지한 시간 비율' : '척도' {
        doc /* 서로 다른 척도가 함께 이어받는다: M4b-15 60초 이하; M4d-14 99% 이상 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L04d-2.1'> '탐지 결과를 첫 시도에 보낸 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M3-12, M5-03 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 99.0;
        :>> '목표값' = 99.5;
        :>> '단위' = "%";
    }
    requirement <'L04d-2.2'> 'L04d-2.2 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다. 하위 척도: M5-02, M5-05 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L04d-2.3'> '대기하는 동안 정한 위치에서 벗어난 거리' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-08 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 12.0;
        :>> '목표값' = 8.0;
        :>> '단위' = "m";
    }
    requirement <'L04d-2.6'> '두 기체가 자리를 넘겨주는 데 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-15 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 40.0;
        :>> '단위' = "초";
    }
    requirement <'L04d-2.7'> '통신이 끊긴 뒤 임무를 이어 간 시간' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-07 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 10.0;
        :>> '목표값' = 15.0;
        :>> '단위' = "분";
    }
    requirement <'L04d-2.9'> '허가된 통제장비가 보낸 정상 지시를 잘못 거부한 비율' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-10 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.5;
        :>> '목표값' = 0.1;
        :>> '단위' = "%";
    }
    requirement <'L04d-3'> '통보한 도착 시각과 실제 도착 시각의 차이 / 인계 지점 도착에서 의료기관 처치 시작까지 걸린 시간' : '척도' {
        doc /* 서로 다른 척도가 함께 이어받는다: M4d-07 10분 이하; M4d-10 5분 이하 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L04d-3.3'> '의료기관 사전 통보' : '하한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 15.0;
        :>> '단위' = "분";
    }
    requirement <'L04d-3.4'> '접수에서 이송할 병원 확정' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '단위' = "분";
    }
    requirement <'L04d-3.5'> '저체온이 의심되는 사람을 알맞은 병원으로 보낸 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-20 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 95.0;
        :>> '목표값' = 98.0;
        :>> '단위' = "%";
    }
    requirement <'L04d-4'> 'L04d-4 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다. 하위 척도: M4b-14 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L04d-5'> '구조대 출발에서 현장 도착까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-03 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 85.0;
        :>> '목표값' = 72.0;
        :>> '단위' = "분";
    }
    requirement <'L04d-5.2'> '위치 확정에서 구조대가 경로를 받을 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-01 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 5.0;
        :>> '목표값' = 3.0;
        :>> '단위' = "분";
    }
    requirement <'L04d-5.3'> '대기 자리에서 위험 구간까지 걸을 거리' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-34 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 1.5;
        :>> '목표값' = 1.3;
        :>> '단위' = "km";
    }
    requirement <'L04d-5.6'> '드론이 길을 다 살핀 때부터 통과 확인이 구조대에 닿을 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-27 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 60.0;
        :>> '목표값' = 30.0;
        :>> '단위' = "초";
    }
    requirement <'L04d-6'> '현장 처치와 이송 준비' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 15.0;
        :>> '단위' = "분";
    }
    requirement <'L04d-6.1'> '현장 도착에서 파내고 급한 처치를 마칠 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-04 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 7.0;
        :>> '목표값' = 5.5;
        :>> '단위' = "분";
    }
    requirement <'L04d-6.2'> '조난자를 들것에 싣고 안전 지점에 닿을 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-24 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 3.0;
        :>> '목표값' = 2.5;
        :>> '단위' = "분";
    }
    requirement <'L04d-6.3'> '안전 지점에 닿은 뒤 이송 준비를 마칠 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-25 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 5.0;
        :>> '목표값' = 4.0;
        :>> '단위' = "분";
    }
    requirement <'L04d-7'> '현장에서 인계 지점까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-09 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 35.0;
        :>> '목표값' = 30.0;
        :>> '단위' = "분";
    }
    requirement <'L04d-8'> '구조대 조 편성' : '척도' {
        doc /* 여섯 사람 한 조, 대기 자리마다 두 조 (R50, R51) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L04d-8.3'> 'L04d-8.3 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다. 하위 척도: M4d-29 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L04d-8.4'> 'L04d-8.4 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다. 하위 척도: M1-35 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L04d-8.7'> '출동 지시에서 쉬던 조가 떠날 준비를 마칠 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-36 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 15.0;
        :>> '목표값' = 10.0;
        :>> '단위' = "분";
    }
    requirement <'L04d-8.8'> '대기 자리 수' : '척도' {
        doc /* 맡은 산의 위험 구간을 재어야 안다. 미정 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L04d-9'> '눈사태 길목 통과' : '척도' {
        doc /* 눈사태 길목은 한 사람씩 지난다 (R52) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L04d-9.3'> '처치 담당이 현장에 닿은 뒤 대원 넷이 모두 닿을 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-31 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 7.0;
        :>> '목표값' = 4.8;
        :>> '단위' = "분";
    }
    requirement <'L04d-9.6'> '드론이 살핀 길의 눈사태 길목 가운데 지도에 표시해 보낸 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-30 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 100.0;
        :>> '목표값' = 100.0;
        :>> '단위' = "%";
    }
    requirement <'L04e-1'> '징후가 나타난 뒤 경보가 울릴 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4e-03 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 10.0;
        :>> '목표값' = 7.0;
        :>> '단위' = "초";
    }
    requirement <'L04e-1.3'> 'L04e-1.3 (내용 미기재)' : '척도' {
        doc /* 원본에 번호만 있고 내용이 없다. 하위 척도: M4e-05 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L04e-2'> '2차 눈사태 징후를 탐지할 확률' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4e-01 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 95.0;
        :>> '목표값' = 98.0;
        :>> '단위' = "%";
    }
    requirement <'L04e-2.2'> '사람이 위험 구역에 있는 동안 감시한 시간 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4e-02 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 98.0;
        :>> '목표값' = 99.0;
        :>> '단위' = "%";
    }
    requirement <'L04e-2.3'> '허용 오경보 횟수' : '척도' {
        doc /* 정해지면 시뮬레이션의 대피 확률을 바꾼다. 미정 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L04e-3'> '경보에서 대피 완료' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 120.0;
        :>> '단위' = "초";
    }
    requirement <'L04e-3.2'> '안전 지점에서 현장까지 거리' : '상한 척도' {
        doc /* 본문의 값. 이하로 본 것은 해석이다 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 50.0;
        :>> '단위' = "m";
    }
    requirement <'L04e-3.3'> '들것을 끄는 대원 수' : '하한 척도' {
        doc /* 본문의 값. 이상으로 본 것은 해석이다. 두 사람이 번갈아 쉰다 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 4.0;
        :>> '단위' = "명";
    }
    requirement <'L04e-4'> '구조대가 지나간 구간 가운데 미리 정찰한 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-02 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 100.0;
        :>> '목표값' = 100.0;
        :>> '단위' = "%";
    }
    requirement <'L05-1'> '확인되지 않은 지시를 실행한 건수' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-11 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.0;
        :>> '목표값' = 0.0;
        :>> '단위' = "건";
    }
    requirement <'L05-3'> '드론 위치 공유와 헬기 구역 비움' : '척도' {
        doc /* 드론의 실시간 위치를 항공 교통 당국과 구조 헬기에 보낸다 (R33) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L05-3.1'> '떠 있는 드론의 위치를 새로 보내는 간격' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-18 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 5.0;
        :>> '목표값' = 2.0;
        :>> '단위' = "초";
    }
    requirement <'L05-3.2'> '헬기 구역 비움' : '상한 척도' {
        doc /* 본문의 예산 값 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 120.0;
        :>> '단위' = "초";
    }
    requirement <'L05-3.3'> '구조 헬기가 들어오기 전에 미리 알려 준 시간' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M5-20 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 5.0;
        :>> '목표값' = 10.0;
        :>> '단위' = "분";
    }
    requirement <'L05-4'> '현장 관측 공유' : '척도' {
        doc /* 현장의 바람과 사면 상태를 기상과 눈사태 정보에 보낸다 (R34) */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L05-5'> '구조대 단말 조건' : '척도' {
        doc /* 장갑을 끼고 단추로 쓰고, 소리와 진동과 불빛으로 경보를 받고, 위치를 스스로 보낸다. 영하 25도에서 6시간 버티고, 비컨 신호를 방해하지 않게 떼거나 끈다 */
        @Basis { kind = BasisKind::summarized; }
    }
    requirement <'L05-5.2'> '경보가 울린 뒤 대원이 확인 단추를 누를 때까지 걸린 시간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4e-11 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 15.0;
        :>> '단위' = "초";
    }
    requirement <'L05-5.3'> '대원 한 사람의 위치를 새로 보내는 간격' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M4d-22 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 10.0;
        :>> '단위' = "초";
    }
    requirement <'L06-1.1'> '임무 종료에서 원본 영상을 모두 지울 때까지 걸린 기간' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M6-21 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 30.0;
        :>> '목표값' = 14.0;
        :>> '단위' = "일";
    }
    requirement <'L06-1.2'> '기한을 넘겨 남아 있는 원본 건수' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M6-22 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.0;
        :>> '목표값' = 0.0;
        :>> '단위' = "건";
    }
    requirement <'L06-1.3'> '알아볼 수 있는 채로 넘어간 기록 건수' : '상한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M6-19 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.0;
        :>> '목표값' = 0.0;
        :>> '단위' = "건";
    }
    requirement <'L06-1.4'> '입산 신고한 사람 가운데 촬영과 신호를 미리 안내받은 비율' : '하한 척도' {
        doc /* 이 값을 이어받는 활동별 척도: M1-31 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 95.0;
        :>> '목표값' = 100.0;
        :>> '단위' = "%";
    }
    requirement <'L05-2'> '명령과 영상 암호화' : '하한 척도' {
        doc /* 무선으로 보낸 명령, 영상, 위치, 건강 정보 가운데 암호화한 비율 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 100.0;
        :>> '목표값' = 100.0;
        :>> '단위' = "%";
    }
    requirement <'L06-1'> '촬영 알림과 기록 보관' : '상한 척도' {
        doc /* 기한을 넘겨 남은 원본 영상과 알아볼 수 있는 채로 넘긴 기록의 건수. 원본은 30일 안에 지운다 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.0;
        :>> '목표값' = 0.0;
        :>> '단위' = "건";
    }
}
