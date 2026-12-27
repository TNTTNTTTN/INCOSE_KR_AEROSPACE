// L03-L04a 탐색과 확인 (OV-5a, OV-5b)
package OA_L03_L04a {
    private import ScalarValues::*;
    private import OA_Exchange::*;

    action def 'L03-L04a 탐색과 확인' {
        doc /* 접수 8분~20분. 비컨 탐색과 영상 탐색을 함께 돌린다. 동행자가 있으면 드론 스피커로 발굴 안내를 튼다 (R32). 혼자 찾던 동행자는 매몰자를 찾으면 전화를 다시 켠다 (R26). 매몰 신호가 있으면 위치 표시를 먼저 한다 (R20). */

        // ---- 분기 조건. 한 분기에서는 하나만 참이다 ----
        attribute '무엇을 찾았나: 매몰 신호' : Boolean;
        attribute '무엇을 찾았나: 고립자만' : Boolean;
        attribute '무엇을 찾았나: 없음' : Boolean;
        attribute '더 찾아야 하나: 더 찾음' : Boolean;
        attribute '더 찾아야 하나: 종료' : Boolean;
        attribute '혼자서 찾았나: 찾음' : Boolean;
        attribute '혼자서 찾았나: 아니오' : Boolean;

        // ---- 활동. 수행 주체는 trace/OA_Allocation에 적는다 ----
        action '비컨과 반사판 신호' {   // M3-01
            out item outE35 : E35;
        }
        action '매몰 신호 탐색' {   // M3-02
            in item inE35 : E35;
        }
        action '영상과 열화상 탐색';   // M3-03
        action '탐지 결과 융합, 확신 정도 산출';   // M3-04
        action '매몰 위치 정밀 탐색';   // M3-05
        action '매몰 위치 표시' {   // M3-06
            out item outE36 : E36;
        }
        action '표시 지점 발굴 시작' {   // M3-07
            in item inE36 : E36;
        }
        action '구조 안내, 응답 요청' {   // M3-08
            out item outE14 : E14;
        }
        action '조난자 응답' {   // M3-09
            in item inE14 : E14;
            in item inE63 : E63;
            out item outE15 : E15;
        }
        action '응답 확인, 위치 확정' {   // M3-10
            in item inE15 : E15;
        }
        action '탐지 없음 기록';   // M3-11
        action '탐지 결과와 근거 전달' {   // M3-12
            out item outE22 : E22;
        }
        action '탐지 결과 중계' {   // M3-13
            in item inE22 : E22;
            out item outE34 : E34;
        }
        action '판단 요청 정리' {   // M3-14
            in item inE34 : E34;
            out item outE46 : E46;
        }
        action '조난자 확인, 구조 순서와 추가 탐색 판단' {   // M3-15
            in item inE46 : E46;
        }
        action '탐색 구역 조정';   // M3-16
        action '발굴 안내 방송' {   // M3-17
            out item outE49 : E49;
        }
        action '방송 듣고 탐색 계속' {   // M3-18
            in item inE49 : E49;
        }
        action '전화 켜고 119와 다시 잇기' {   // M3-19
            out item outE29 : E29;
        }
        action '파내는 방법 안내' {   // M3-20
            in item inE29 : E29;
            out item outE48 : E48;
        }
        action '안내 들으며 발굴' {   // M3-21
            in item inE48 : E48;
        }
        action '봤다는 신호 보내기' {   // M3-22
            out item outE63 : E63;
        }

        // ---- 분기, 합류, 병행 ----
        fork '나란히 시작 1';
        merge '합류 1';
        fork '나란히 시작 2';
        decide '혼자서 찾았나';
        join '모두 끝남 1';
        decide '무엇을 찾았나';
        merge '합류 2';
        merge '합류 3';
        decide '더 찾아야 하나';
        join '모두 끝남 2';

        // ---- 제어 흐름 ----
        first start then '나란히 시작 1';
        first '나란히 시작 1' then '발굴 안내 방송';
        first '나란히 시작 1' then '합류 1';
        first '발굴 안내 방송' then '방송 듣고 탐색 계속';
        first '합류 1' then '나란히 시작 2';
        first '방송 듣고 탐색 계속' then '혼자서 찾았나';
        first '나란히 시작 2' then '영상과 열화상 탐색';
        first '나란히 시작 2' then '비컨과 반사판 신호';
        first '영상과 열화상 탐색' then '모두 끝남 1';
        first '비컨과 반사판 신호' then '매몰 신호 탐색';
        first '혼자서 찾았나' if '혼자서 찾았나: 찾음' then '전화 켜고 119와 다시 잇기';
        first '혼자서 찾았나' if '혼자서 찾았나: 아니오' then '합류 2';
        first '전화 켜고 119와 다시 잇기' then '파내는 방법 안내';
        first '매몰 신호 탐색' then '모두 끝남 1';
        first '파내는 방법 안내' then '안내 들으며 발굴';
        first '모두 끝남 1' then '탐지 결과 융합, 확신 정도 산출';
        first '안내 들으며 발굴' then '합류 2';
        first '탐지 결과 융합, 확신 정도 산출' then '무엇을 찾았나';
        first '무엇을 찾았나' if '무엇을 찾았나: 매몰 신호' then '매몰 위치 정밀 탐색';
        first '무엇을 찾았나' if '무엇을 찾았나: 없음' then '탐지 없음 기록';
        first '무엇을 찾았나' if '무엇을 찾았나: 고립자만' then '봤다는 신호 보내기';
        first '합류 2' then '모두 끝남 2';
        first '매몰 위치 정밀 탐색' then '매몰 위치 표시';
        first '봤다는 신호 보내기' then '구조 안내, 응답 요청';
        first '탐지 없음 기록' then '합류 3';
        first '매몰 위치 표시' then '표시 지점 발굴 시작';
        first '표시 지점 발굴 시작' then '합류 3';
        first '구조 안내, 응답 요청' then '조난자 응답';
        first '조난자 응답' then '응답 확인, 위치 확정';
        first '응답 확인, 위치 확정' then '합류 3';
        first '합류 3' then '탐지 결과와 근거 전달';
        first '탐지 결과와 근거 전달' then '탐지 결과 중계';
        first '탐지 결과 중계' then '판단 요청 정리';
        first '판단 요청 정리' then '조난자 확인, 구조 순서와 추가 탐색 판단';
        first '조난자 확인, 구조 순서와 추가 탐색 판단' then '더 찾아야 하나';
        first '더 찾아야 하나' if '더 찾아야 하나: 종료' then '모두 끝남 2';
        first '더 찾아야 하나' if '더 찾아야 하나: 더 찾음' then '탐색 구역 조정';
        first '탐색 구역 조정' then '합류 1';   // 되돌아감
        first '모두 끝남 2' then done;

        // ---- 항목 흐름 (OV-3) ----
        flow of E35
            from '비컨과 반사판 신호'.outE35 to '매몰 신호 탐색'.inE35;
        flow of E36
            from '매몰 위치 표시'.outE36 to '표시 지점 발굴 시작'.inE36;
        flow of E14
            from '구조 안내, 응답 요청'.outE14 to '조난자 응답'.inE14;
        flow of E15
            from '조난자 응답'.outE15 to '응답 확인, 위치 확정'.inE15;
        flow of E22
            from '탐지 결과와 근거 전달'.outE22 to '탐지 결과 중계'.inE22;
        flow of E34
            from '탐지 결과 중계'.outE34 to '판단 요청 정리'.inE34;
        flow of E46
            from '판단 요청 정리'.outE46 to '조난자 확인, 구조 순서와 추가 탐색 판단'.inE46;
        flow of E49
            from '발굴 안내 방송'.outE49 to '방송 듣고 탐색 계속'.inE49;
        flow of E29
            from '전화 켜고 119와 다시 잇기'.outE29 to '파내는 방법 안내'.inE29;
        flow of E48
            from '파내는 방법 안내'.outE48 to '안내 들으며 발굴'.inE48;
        flow of E63
            from '봤다는 신호 보내기'.outE63 to '조난자 응답'.inE63;
    }
}
