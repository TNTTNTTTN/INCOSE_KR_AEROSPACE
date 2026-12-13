// L05 운용 한계 경고와 최소위험기동
package OV5b_L05 {
    private import ScalarValues::*;
    private import OV1_Context::*;

    action def 'L05 운용 한계 경고와 최소위험기동' {
        doc /* 탐색부터 인계까지 어디서든. 위성항법 끊김만으로는 한계가 아니다(R13). */

        attribute '통신 연결' : Boolean { doc /* 소형 드론 판단 */ }
        attribute '시간 안 지시 수신' : Boolean { doc /* 대기 시간은 팀 결정(T지시) */ }

        action '운용 조건 감시' {   // 활동 15, 수행: 소형 드론
            in item inE09 : E09;
            in item inE11 : E11;
            in item inE10 : E10;
        }
        action '한계 접근 판단' {   // 활동 15, 수행: 소형 드론
            out item outE22 : E22;
        }
        decide '통신이 이어지나';
        fork '경고 분기';
        action '경고 검토, 대응 지시' {   // 활동 15, 수행: 운용인원과 통제장비
            in item inE22 : E22;
            out item outE21 : E21;
        }
        merge '대기 합류';
        action '정해진 시간까지 대응 지시 대기' {   // 활동 15, 수행: 소형 드론
            in item inE21 : E21;
        }
        decide '시간 안에 지시 받았나';
        action '지시 이행' {   // 활동 15, 수행: 소형 드론
        }
        action '병사에게 은신 대기 안내' {   // 활동 15, 수행: 보급 임무 시스템
            out item outE14 : E14;
        }
        fork '은신 분기';
        action '은신 대기' {   // 활동 15, 수행: 고립 대상
            in item inE14 : E14;
        }
        action '최소위험기동' {   // 활동 15, 수행: 소형 드론
        }
        action '통신 복구 뒤 마지막 병사 위치와 상태 송신' {   // 활동 15, 수행: 소형 드론
            out item outE22 : E22;
        }
        action '위치와 상태 수신' {   // 활동 15, 수행: 운용인원과 통제장비
            in item inE22 : E22;
        }

        // 제어 흐름
        first start then '운용 조건 감시';
        first '운용 조건 감시' then '한계 접근 판단';
        first '한계 접근 판단' then '통신이 이어지나';
        first '통신이 이어지나' if '통신 연결' then '경고 분기';
        first '경고 분기' then '경고 검토, 대응 지시';
        first '경고 분기' then '대기 합류';
        first '통신이 이어지나' if not '통신 연결' then '대기 합류';
        first '대기 합류' then '정해진 시간까지 대응 지시 대기';
        first '정해진 시간까지 대응 지시 대기' then '시간 안에 지시 받았나';
        first '시간 안에 지시 받았나' if '시간 안 지시 수신' then '지시 이행';
        first '지시 이행' then done;
        first '시간 안에 지시 받았나' if not '시간 안 지시 수신' then '병사에게 은신 대기 안내';
        first '병사에게 은신 대기 안내' then '은신 분기';
        first '은신 분기' then '은신 대기';
        first '은신 분기' then '최소위험기동';
        first '최소위험기동' then '통신 복구 뒤 마지막 병사 위치와 상태 송신';
        first '통신 복구 뒤 마지막 병사 위치와 상태 송신' then '위치와 상태 수신';
        first '위치와 상태 수신' then done;

        // 항목 흐름 (OV-3 교환 번호)
        flow from '한계 접근 판단'.outE22 to '경고 검토, 대응 지시'.inE22;   // 중계: E05
        flow from '경고 검토, 대응 지시'.outE21 to '정해진 시간까지 대응 지시 대기'.inE21;   // 중계: E04
        flow from '병사에게 은신 대기 안내'.outE14 to '은신 대기'.inE14;
        flow from '통신 복구 뒤 마지막 병사 위치와 상태 송신'.outE22 to '위치와 상태 수신'.inE22;   // 중계: E05
    }
}
