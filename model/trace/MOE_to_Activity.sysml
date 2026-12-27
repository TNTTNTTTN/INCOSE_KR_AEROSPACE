// 활동별 척도가 재는 활동
package MOE_to_Activity {
    doc /* 척도와 활동은 1:1이다. */

    dependency from MOE_L01_L02::'M1-01'
        to OA_L01_L02::'L01-L02 접수와 출동'::'조난 신고';
    dependency from MOE_L01_L02::'M1-02'
        to OA_L01_L02::'L01-L02 접수와 출동'::'신고 접수, 출동 지령';
    dependency from MOE_L01_L02::'M1-03'
        to OA_L01_L02::'L01-L02 접수와 출동'::'기상과 눈사태 위험 제공';
    dependency from MOE_L01_L02::'M1-04'
        to OA_L01_L02::'L01-L02 접수와 출동'::'위험 정보 확인, 투입 근거 정리';
    dependency from MOE_L01_L02::'M1-05'
        to OA_L01_L02::'L01-L02 접수와 출동'::'지령 접수, 사고 상황 확인';
    dependency from MOE_L01_L02::'M1-06'
        to OA_L01_L02::'L01-L02 접수와 출동'::'투입 판단';
    dependency from MOE_L01_L02::'M1-07'
        to OA_L01_L02::'L01-L02 접수와 출동'::'지상 수색으로 전환 보고';
    dependency from MOE_L01_L02::'M1-08'
        to OA_L01_L02::'L01-L02 접수와 출동'::'전환 보고 접수';
    dependency from MOE_L01_L02::'M1-09'
        to OA_L01_L02::'L01-L02 접수와 출동'::'임무 계획 선택';
    dependency from MOE_L01_L02::'M1-10'
        to OA_L01_L02::'L01-L02 접수와 출동'::'비행 승인';
    dependency from MOE_L01_L02::'M1-11'
        to OA_L01_L02::'L01-L02 접수와 출동'::'공역 승인 확인, 임무 명령 송신';
    dependency from MOE_L01_L02::'M1-12'
        to OA_L01_L02::'L01-L02 접수와 출동'::'임무 시스템 장착 상태 확인';
    dependency from MOE_L01_L02::'M1-13'
        to OA_L01_L02::'L01-L02 접수와 출동'::'명령 수신, 임무 분배, 발진';
    dependency from MOE_L01_L02::'M1-14'
        to OA_L01_L02::'L01-L02 접수와 출동'::'탐색 구역으로 이동';
    dependency from MOE_L01_L02::'M1-15'
        to OA_L01_L02::'L01-L02 접수와 출동'::'구조대 출동 지시';
    dependency from MOE_L01_L02::'M1-16'
        to OA_L01_L02::'L01-L02 접수와 출동'::'구조대 출발';
    dependency from MOE_L01_L02::'M1-17'
        to OA_L01_L02::'L01-L02 접수와 출동'::'동행자에게 발굴 안내';
    dependency from MOE_L01_L02::'M1-18'
        to OA_L01_L02::'L01-L02 접수와 출동'::'동행자 탐색과 발굴 시작';
    dependency from MOE_L01_L02::'M1-19'
        to OA_L01_L02::'L01-L02 접수와 출동'::'되걸기와 문자로 안내 잇기';
    dependency from MOE_L01_L02::'M1-20'
        to OA_L01_L02::'L01-L02 접수와 출동'::'입산 신고';
    dependency from MOE_L01_L02::'M1-21'
        to OA_L01_L02::'L01-L02 접수와 출동'::'입산 기록, 하산 확인';
    dependency from MOE_L01_L02::'M1-22'
        to OA_L01_L02::'L01-L02 접수와 출동'::'대설특보 알림';
    dependency from MOE_L01_L02::'M1-23'
        to OA_L01_L02::'L01-L02 접수와 출동'::'남은 사람 확인';
    dependency from MOE_L01_L02::'M1-24'
        to OA_L01_L02::'L01-L02 접수와 출동'::'안내에 따라 하산';
    dependency from MOE_L01_L02::'M1-25'
        to OA_L01_L02::'L01-L02 접수와 출동'::'비상 전화로 신고';
    dependency from MOE_L01_L02::'M1-26'
        to OA_L01_L02::'L01-L02 접수와 출동'::'미하산 확인, 119 통보';
    dependency from MOE_L01_L02::'M1-27'
        to OA_L01_L02::'L01-L02 접수와 출동'::'위치와 인원 먼저 받기';
    dependency from MOE_L01_L02::'M1-28'
        to OA_L01_L02::'L01-L02 접수와 출동'::'통화와 탐색 나누기';
    dependency from MOE_L01_L02::'M1-29'
        to OA_L01_L02::'L01-L02 접수와 출동'::'전화 끄고 찾게 안내';
    dependency from MOE_L01_L02::'M1-30'
        to OA_L01_L02::'L01-L02 접수와 출동'::'혼자 탐색과 발굴 시작';
    dependency from MOE_L01_L02::'M1-31'
        to OA_L01_L02::'L01-L02 접수와 출동'::'촬영과 신호 안내';
    dependency from MOE_L01_L02::'M1-32'
        to OA_L01_L02::'L01-L02 접수와 출동'::'대기 위치 고르기';
    dependency from MOE_L01_L02::'M1-33'
        to OA_L01_L02::'L01-L02 접수와 출동'::'전진 대기 지시';
    dependency from MOE_L01_L02::'M1-34'
        to OA_L01_L02::'L01-L02 접수와 출동'::'전진 대기';
    dependency from MOE_L01_L02::'M1-35'
        to OA_L01_L02::'L01-L02 접수와 출동'::'대기 조 교대';
    dependency from MOE_L01_L02::'M1-36'
        to OA_L01_L02::'L01-L02 접수와 출동'::'쉬던 조 출발 준비';
    dependency from MOE_L03_L04a::'M3-01'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'비컨과 반사판 신호';
    dependency from MOE_L03_L04a::'M3-02'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'매몰 신호 탐색';
    dependency from MOE_L03_L04a::'M3-03'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'영상과 열화상 탐색';
    dependency from MOE_L03_L04a::'M3-04'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'탐지 결과 융합, 확신 정도 산출';
    dependency from MOE_L03_L04a::'M3-05'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'매몰 위치 정밀 탐색';
    dependency from MOE_L03_L04a::'M3-06'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'매몰 위치 표시';
    dependency from MOE_L03_L04a::'M3-07'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'표시 지점 발굴 시작';
    dependency from MOE_L03_L04a::'M3-08'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'구조 안내, 응답 요청';
    dependency from MOE_L03_L04a::'M3-09'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'조난자 응답';
    dependency from MOE_L03_L04a::'M3-10'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'응답 확인, 위치 확정';
    dependency from MOE_L03_L04a::'M3-11'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'탐지 없음 기록';
    dependency from MOE_L03_L04a::'M3-12'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'탐지 결과와 근거 전달';
    dependency from MOE_L03_L04a::'M3-13'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'탐지 결과 중계';
    dependency from MOE_L03_L04a::'M3-14'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'판단 요청 정리';
    dependency from MOE_L03_L04a::'M3-15'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'조난자 확인, 구조 순서와 추가 탐색 판단';
    dependency from MOE_L03_L04a::'M3-16'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'탐색 구역 조정';
    dependency from MOE_L03_L04a::'M3-17'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'발굴 안내 방송';
    dependency from MOE_L03_L04a::'M3-18'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'방송 듣고 탐색 계속';
    dependency from MOE_L03_L04a::'M3-19'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'전화 켜고 119와 다시 잇기';
    dependency from MOE_L03_L04a::'M3-20'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'파내는 방법 안내';
    dependency from MOE_L03_L04a::'M3-21'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'안내 들으며 발굴';
    dependency from MOE_L03_L04a::'M3-22'
        to OA_L03_L04a::'L03-L04a 탐색과 확인'::'봤다는 신호 보내기';
    dependency from MOE_L04b::'M4b-01'
        to OA_L04b::'L04b 접촉과 지원'::'지원 지시';
    dependency from MOE_L04b::'M4b-02'
        to OA_L04b::'L04b 접촉과 지원'::'지원 명령 송신';
    dependency from MOE_L04b::'M4b-03'
        to OA_L04b::'L04b 접촉과 지원'::'지원 임무 시스템 발진';
    dependency from MOE_L04b::'M4b-04'
        to OA_L04b::'L04b 접촉과 지원'::'현장 도착, 투하 지점 확인';
    dependency from MOE_L04b::'M4b-05'
        to OA_L04b::'L04b 접촉과 지원'::'구호 물품 전달, 음성 연결';
    dependency from MOE_L04b::'M4b-06'
        to OA_L04b::'L04b 접촉과 지원'::'물품 수령, 보온';
    dependency from MOE_L04b::'M4b-07'
        to OA_L04b::'L04b 접촉과 지원'::'부상과 보행 상태 응답';
    dependency from MOE_L04b::'M4b-08'
        to OA_L04b::'L04b 접촉과 지원'::'상태 추정, 근거 정리';
    dependency from MOE_L04b::'M4b-09'
        to OA_L04b::'L04b 접촉과 지원'::'상태 보고 송신';
    dependency from MOE_L04b::'M4b-10'
        to OA_L04b::'L04b 접촉과 지원'::'상태 보고 중계';
    dependency from MOE_L04b::'M4b-11'
        to OA_L04b::'L04b 접촉과 지원'::'이동 방식 판단 요청';
    dependency from MOE_L04b::'M4b-12'
        to OA_L04b::'L04b 접촉과 지원'::'이동 방식 결정';
    dependency from MOE_L04b::'M4b-13'
        to OA_L04b::'L04b 접촉과 지원'::'가까운 안전 지점으로 안내';
    dependency from MOE_L04b::'M4b-14'
        to OA_L04b::'L04b 접촉과 지원'::'제자리 보온 대기 안내';
    dependency from MOE_L04b::'M4b-15'
        to OA_L04b::'L04b 접촉과 지원'::'조난자 곁에서 위치 알림과 조명 유지';
    dependency from MOE_L04b::'M4b-16'
        to OA_L04b::'L04b 접촉과 지원'::'그림과 불빛으로 묻기';
    dependency from MOE_L04b::'M4b-17'
        to OA_L04b::'L04b 접촉과 지원'::'팔 신호나 카드로 답하기';
    dependency from MOE_L04b::'M4b-18'
        to OA_L04b::'L04b 접촉과 지원'::'답 읽기, 다시 묻기';
    dependency from MOE_L04d::'M4d-01'
        to OA_L04d::'L04d 구조대 안내와 인계'::'안전 경로 산출, 전달';
    dependency from MOE_L04d::'M4d-02'
        to OA_L04d::'L04d 구조대 안내와 인계'::'경로 선행 정찰';
    dependency from MOE_L04d::'M4d-03'
        to OA_L04d::'L04d 구조대 안내와 인계'::'구조대 접근';
    dependency from MOE_L04d::'M4d-04'
        to OA_L04d::'L04d 구조대 안내와 인계'::'현장 도착, 발굴과 응급 처치';
    dependency from MOE_L04d::'M4d-05'
        to OA_L04d::'L04d 구조대 안내와 인계'::'처치 받음';
    dependency from MOE_L04d::'M4d-06'
        to OA_L04d::'L04d 구조대 안내와 인계'::'상태와 처치 기록 전송';
    dependency from MOE_L04d::'M4d-07'
        to OA_L04d::'L04d 구조대 안내와 인계'::'도착 예상 시각 통보';
    dependency from MOE_L04d::'M4d-08'
        to OA_L04d::'L04d 구조대 안내와 인계'::'인계 준비';
    dependency from MOE_L04d::'M4d-09'
        to OA_L04d::'L04d 구조대 안내와 인계'::'조난자 이송';
    dependency from MOE_L04d::'M4d-10'
        to OA_L04d::'L04d 구조대 안내와 인계'::'환자 인계';
    dependency from MOE_L04d::'M4d-11'
        to OA_L04d::'L04d 구조대 안내와 인계'::'인계 확인';
    dependency from MOE_L04d::'M4d-12'
        to OA_L04d::'L04d 구조대 안내와 인계'::'종료 보고';
    dependency from MOE_L04d::'M4d-13'
        to OA_L04d::'L04d 구조대 안내와 인계'::'종료 접수';
    dependency from MOE_L04d::'M4d-14'
        to OA_L04d::'L04d 구조대 안내와 인계'::'통신 중계와 조명 유지';
    dependency from MOE_L04d::'M4d-15'
        to OA_L04d::'L04d 구조대 안내와 인계'::'다음 기체 발진, 자리 인계';
    dependency from MOE_L04d::'M4d-16'
        to OA_L04d::'L04d 구조대 안내와 인계'::'다음 기체 자리 잡음, 앞 기체 회수';
    dependency from MOE_L04d::'M4d-17'
        to OA_L04d::'L04d 구조대 안내와 인계'::'배터리 교체, 재발진 준비';
    dependency from MOE_L04d::'M4d-18'
        to OA_L04d::'L04d 구조대 안내와 인계'::'이송할 병원 문의';
    dependency from MOE_L04d::'M4d-19'
        to OA_L04d::'L04d 구조대 안내와 인계'::'받을 수 있는지 회신';
    dependency from MOE_L04d::'M4d-20'
        to OA_L04d::'L04d 구조대 안내와 인계'::'이송할 병원 확정, 알림';
    dependency from MOE_L04d::'M4d-21'
        to OA_L04d::'L04d 구조대 안내와 인계'::'이송할 병원 전파';
    dependency from MOE_L04d::'M4d-22'
        to OA_L04d::'L04d 구조대 안내와 인계'::'위치 자동 보고';
    dependency from MOE_L04d::'M4d-23'
        to OA_L04d::'L04d 구조대 안내와 인계'::'구조대 위치 확인';
    dependency from MOE_L04d::'M4d-24'
        to OA_L04d::'L04d 구조대 안내와 인계'::'위험 구역 밖으로 옮기기';
    dependency from MOE_L04d::'M4d-25'
        to OA_L04d::'L04d 구조대 안내와 인계'::'남은 처치, 이송 준비';
    dependency from MOE_L04d::'M4d-26'
        to OA_L04d::'L04d 구조대 안내와 인계'::'위험 구역 입구까지 이동';
    dependency from MOE_L04d::'M4d-27'
        to OA_L04d::'L04d 구조대 안내와 인계'::'통과 확인 보내기';
    dependency from MOE_L04d::'M4d-28'
        to OA_L04d::'L04d 구조대 안내와 인계'::'쉬던 조 출동 지시';
    dependency from MOE_L04d::'M4d-29'
        to OA_L04d::'L04d 구조대 안내와 인계'::'두 번째 들것 구조와 인계';
    dependency from MOE_L04d::'M4d-30'
        to OA_L04d::'L04d 구조대 안내와 인계'::'눈사태 길목 표시';
    dependency from MOE_L04d::'M4d-31'
        to OA_L04d::'L04d 구조대 안내와 인계'::'한 사람씩 현장에 들어가기';
    dependency from MOE_L04d::'M4d-32'
        to OA_L04d::'L04d 구조대 안내와 인계'::'안전 지점에서 지켜보기';
    dependency from MOE_L04e::'M4e-01'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'사면 영상과 변위 관측';
    dependency from MOE_L04e::'M4e-02'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'관측 기록';
    dependency from MOE_L04e::'M4e-03'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'대피 경보 발령';
    dependency from MOE_L04e::'M4e-04'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'구조대 대피, 인원 확인';
    dependency from MOE_L04e::'M4e-05'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'조난자 대피 안내';
    dependency from MOE_L04e::'M4e-06'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'경보 원인과 사면 상태 정리';
    dependency from MOE_L04e::'M4e-07'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'재진입 판단';
    dependency from MOE_L04e::'M4e-08'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'구조 작업 재개';
    dependency from MOE_L04e::'M4e-09'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'안전 지점 대기';
    dependency from MOE_L04e::'M4e-10'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'재개 지시 접수';
    dependency from MOE_L04e::'M4e-11'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'경보 확인 응답';
    dependency from MOE_L04e::'M4e-12'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'응답 없는 대원 확인';
    dependency from MOE_L04e::'M4e-13'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'불빛 따라 대피';
    dependency from MOE_L04e::'M4e-14'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'들것과 함께 대피';
    dependency from MOE_L04e::'M4e-15'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'대원부터 피하기';
    dependency from MOE_L04e::'M4e-16'
        to OA_L04e::'L04e 2차 눈사태 감시와 대피'::'남은 조난자 위치 잡아 두기';
    dependency from MOE_L05::'M5-01'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'기체, 링크, 위치 상태 감시';
    dependency from MOE_L05::'M5-02'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'한계 경고, 원인 보고';
    dependency from MOE_L05::'M5-03'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'경고 전달';
    dependency from MOE_L05::'M5-04'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'경고 검토, 대응 지시';
    dependency from MOE_L05::'M5-05'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'대응 지시 전달';
    dependency from MOE_L05::'M5-06'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'지시 수행';
    dependency from MOE_L05::'M5-07'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'하달받은 임무 자율 지속';
    dependency from MOE_L05::'M5-08'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'안전 지점 대기';
    dependency from MOE_L05::'M5-09'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'즉시 복귀';
    dependency from MOE_L05::'M5-10'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'지시 보낸 쪽, 내용 확인';
    dependency from MOE_L05::'M5-11'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'확인 안 된 지시 거부';
    dependency from MOE_L05::'M5-12'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'스테이션 전원 감시';
    dependency from MOE_L05::'M5-13'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'예비 전원 전환, 남은 시간 보고';
    dependency from MOE_L05::'M5-14'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'남은 시간 확인, 전력 사용 계획';
    dependency from MOE_L05::'M5-15'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'통제장비와 이어진 길 감시';
    dependency from MOE_L05::'M5-16'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'위성 예비 경로로 전환';
    dependency from MOE_L05::'M5-17'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'예비 경로 확인, 보낼 순서 정하기';
    dependency from MOE_L05::'M5-18'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'드론 위치와 현장 관측 보내기';
    dependency from MOE_L05::'M5-19'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'드론 위치 확인';
    dependency from MOE_L05::'M5-20'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'구조 헬기 진입 통보';
    dependency from MOE_L05::'M5-21'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'헬기 구역 비우기 지시';
    dependency from MOE_L05::'M5-22'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'비우기 명령 전달';
    dependency from MOE_L05::'M5-23'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'헬기 구역 비우기';
    dependency from MOE_L05::'M5-24'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'비움 확인, 알림';
    dependency from MOE_L05::'M5-25'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'헬기 구역 진입';
    dependency from MOE_L05::'M5-26'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'현장 관측 반영';
    dependency from MOE_L05::'M5-27'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'근무 시간 확인';
    dependency from MOE_L05::'M5-28'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'함께 보며 넘겨주기';
    dependency from MOE_L05::'M5-29'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'지휘관 응답 확인';
    dependency from MOE_L05::'M5-30'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'지휘 넘겨받기, 알림';
    dependency from MOE_L05::'M5-31'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'지휘 대행 기록';
    dependency from MOE_L05::'M5-32'
        to OA_L05::'L05 운용 한계 경고와 안전 복귀'::'지휘 대행 복창';
    dependency from MOE_L06::'M6-01'
        to OA_L06::'L06 복귀와 재출동 준비'::'복귀 명령';
    dependency from MOE_L06::'M6-02'
        to OA_L06::'L06 복귀와 재출동 준비'::'복귀 명령 전달';
    dependency from MOE_L06::'M6-03'
        to OA_L06::'L06 복귀와 재출동 준비'::'스테이션으로 복귀, 착륙';
    dependency from MOE_L06::'M6-04'
        to OA_L06::'L06 복귀와 재출동 준비'::'기체 회수, 충전, 예열';
    dependency from MOE_L06::'M6-05'
        to OA_L06::'L06 복귀와 재출동 준비'::'스테이션 점검, 보급';
    dependency from MOE_L06::'M6-06'
        to OA_L06::'L06 복귀와 재출동 준비'::'점검 결과 반영';
    dependency from MOE_L06::'M6-07'
        to OA_L06::'L06 복귀와 재출동 준비'::'기체와 임무 시스템 정비';
    dependency from MOE_L06::'M6-08'
        to OA_L06::'L06 복귀와 재출동 준비'::'재출동 장착 지시';
    dependency from MOE_L06::'M6-09'
        to OA_L06::'L06 복귀와 재출동 준비'::'임무 시스템 장착';
    dependency from MOE_L06::'M6-10'
        to OA_L06::'L06 복귀와 재출동 준비'::'장착 상태 확인';
    dependency from MOE_L06::'M6-11'
        to OA_L06::'L06 복귀와 재출동 준비'::'출동 가능 확인';
    dependency from MOE_L06::'M6-12'
        to OA_L06::'L06 복귀와 재출동 준비'::'임무 기록 정리';
    dependency from MOE_L06::'M6-13'
        to OA_L06::'L06 복귀와 재출동 준비'::'임무 기록으로 모델 개선과 검증';
    dependency from MOE_L06::'M6-14'
        to OA_L06::'L06 복귀와 재출동 준비'::'검증한 모델 넘김';
    dependency from MOE_L06::'M6-15'
        to OA_L06::'L06 복귀와 재출동 준비'::'다음 출동 전 모델 탑재';
    dependency from MOE_L06::'M6-16'
        to OA_L06::'L06 복귀와 재출동 준비'::'기존 모델 유지';
    dependency from MOE_L06::'M6-17'
        to OA_L06::'L06 복귀와 재출동 준비'::'운용인원 교육';
    dependency from MOE_L06::'M6-18'
        to OA_L06::'L06 복귀와 재출동 준비'::'교육 반영';
    dependency from MOE_L06::'M6-19'
        to OA_L06::'L06 복귀와 재출동 준비'::'얼굴과 이름 가리기';
    dependency from MOE_L06::'M6-20'
        to OA_L06::'L06 복귀와 재출동 준비'::'필요한 부분만 따로 보관';
    dependency from MOE_L06::'M6-21'
        to OA_L06::'L06 복귀와 재출동 준비'::'원본 영상 지우기';
    dependency from MOE_L06::'M6-22'
        to OA_L06::'L06 복귀와 재출동 준비'::'지운 것 확인';
    dependency from MOE_L06::'M6-23'
        to OA_L06::'L06 복귀와 재출동 준비'::'구성 바꿀 기체 고르기';
    dependency from MOE_L06::'M6-24'
        to OA_L06::'L06 복귀와 재출동 준비'::'비컨 수신 장치 달거나 떼기';
    dependency from MOE_L06::'M6-25'
        to OA_L06::'L06 복귀와 재출동 준비'::'바꾼 구성 시험';
}
