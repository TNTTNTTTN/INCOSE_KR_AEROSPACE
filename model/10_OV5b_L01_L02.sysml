// L01-L02 접수와 출동
package OV5b_L01_L02 {
    private import ScalarValues::*;
    private import OV1_Context::*;

    action def 'L01-L02 접수와 출동' {
        doc /* 02:10~02:50. 상황 발생부터 공중 모선이 소형 드론을 내보내기까지. */

        attribute '투입 여부' : Boolean { doc /* 임무 지휘관이 정한다 */ }

        fork '접수 분기';
        action '작전 명령과 교전 규칙 하달' {   // 활동 1, 수행: 상급 지휘통제소
            out item outE01 : E01;
        }
        action '분대장 고립 보고' {   // 활동 1, 수행: 상황 인식
            out item outE06 : E06;
        }
        join '접수 합류';
        action '고립 보고 접수, 명령과 규칙 확인' {   // 활동 1, 수행: 임무 지휘관
            in item inE01 : E01;
            in item inE06 : E06;
        }
        decide '드론 시스템을 보내나';
        action '투입 결정, 탐색 구역과 집결지 지정' {   // 활동 1, 수행: 임무 지휘관
        }
        action '임무 계획' {   // 활동 2, 수행: 운용인원과 통제장비
            out item outE28 : E28;
            out item outE24 : E24;
        }
        fork '계획 분기';
        action '비행 허가' {   // 활동 2, 수행: 군 공역 통제 기관
            in item inE28 : E28;
            out item outE03 : E03;
        }
        action '공역 승인 확인' {   // 활동 2, 수행: 운용인원과 통제장비
            in item inE03 : E03;
        }
        action '임무 명령 송신' {   // 활동 2, 수행: 운용인원과 통제장비
            out item outE04 : E04;
        }
        action '임무 시스템 장착' {   // 활동 2, 수행: 모선 기지
            in item inE24 : E24;
            out item outE23 : E23;
        }
        action '장착 상태 확인 뒤 모선에 탑재' {   // 활동 2, 수행: 소형 드론
            in item inE23 : E23;
        }
        join '출동 준비 합류';
        action '명령 수신, 대공 감시 범위 밖으로 이동' {   // 활동 2, 수행: 공중 모선
            in item inE04 : E04;
        }
        action '임무 분배, 소형 드론 발진' {   // 활동 3, 수행: 공중 모선
            out item outE21 : E21;
        }
        action '발진, 탐색 구역으로 이동' {   // 활동 3, 수행: 소형 드론
            in item inE21 : E21;
        }

        // 제어 흐름
        first start then '접수 분기';
        first '접수 분기' then '작전 명령과 교전 규칙 하달';
        first '접수 분기' then '분대장 고립 보고';
        first '작전 명령과 교전 규칙 하달' then '접수 합류';
        first '분대장 고립 보고' then '접수 합류';
        first '접수 합류' then '고립 보고 접수, 명령과 규칙 확인';
        first '고립 보고 접수, 명령과 규칙 확인' then '드론 시스템을 보내나';
        first '드론 시스템을 보내나' if not '투입 여부' then done;
        first '드론 시스템을 보내나' if '투입 여부' then '투입 결정, 탐색 구역과 집결지 지정';
        first '투입 결정, 탐색 구역과 집결지 지정' then '임무 계획';
        first '임무 계획' then '계획 분기';
        first '계획 분기' then '비행 허가';
        first '계획 분기' then '임무 시스템 장착';
        first '비행 허가' then '공역 승인 확인';
        first '공역 승인 확인' then '임무 명령 송신';
        first '임무 시스템 장착' then '장착 상태 확인 뒤 모선에 탑재';
        first '임무 명령 송신' then '출동 준비 합류';
        first '장착 상태 확인 뒤 모선에 탑재' then '출동 준비 합류';
        first '출동 준비 합류' then '명령 수신, 대공 감시 범위 밖으로 이동';
        first '명령 수신, 대공 감시 범위 밖으로 이동' then '임무 분배, 소형 드론 발진';
        first '임무 분배, 소형 드론 발진' then '발진, 탐색 구역으로 이동';
        first '발진, 탐색 구역으로 이동' then done;

        // 항목 흐름 (OV-3 교환 번호)
        flow from '작전 명령과 교전 규칙 하달'.outE01 to '고립 보고 접수, 명령과 규칙 확인'.inE01;
        flow from '분대장 고립 보고'.outE06 to '고립 보고 접수, 명령과 규칙 확인'.inE06;
        flow from '임무 계획'.outE28 to '비행 허가'.inE28;
        flow from '임무 계획'.outE24 to '임무 시스템 장착'.inE24;
        flow from '비행 허가'.outE03 to '공역 승인 확인'.inE03;
        flow from '임무 시스템 장착'.outE23 to '장착 상태 확인 뒤 모선에 탑재'.inE23;
        flow from '임무 명령 송신'.outE04 to '명령 수신, 대공 감시 범위 밖으로 이동'.inE04;
        flow from '임무 분배, 소형 드론 발진'.outE21 to '발진, 탐색 구역으로 이동'.inE21;
    }
}
