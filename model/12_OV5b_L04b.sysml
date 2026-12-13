// L04b 접촉과 지원
package OV5b_L04b {
    private import ScalarValues::*;
    private import OV1_Context::*;

    action def 'L04b 접촉과 지원' {
        doc /* 03:20~03:45. 걸어서 이동할지는 임무 지휘관이 정한다. */

        attribute '도보 이동' : Boolean { doc /* 임무 지휘관이 정한다. 거짓이면 FB-03 */ }

        action '영상으로 병사 최종 확인' {   // 활동 5, 수행: 임무 지휘관
        }
        action '보급 지시' {   // 활동 6, 수행: 임무 지휘관
            out item outE04 : E04;
        }
        action '보급 임무 시스템 발진' {   // 활동 6, 수행: 공중 모선
            in item inE04 : E04;
            out item outE21 : E21;
        }
        action '구호 물품 전달' {   // 활동 6, 수행: 보급 임무 시스템
            in item inE21 : E21;
            out item outE14 : E14;
        }
        action '물품 수령' {   // 활동 6, 수행: 고립 대상
            in item inE14 : E14;
        }
        action '상태 질문, 부상 관찰' {   // 활동 6, 수행: 보급 임무 시스템
            out item outE14 : E14;
        }
        action '상태 응답' {   // 활동 6, 수행: 고립 대상
            in item inE14 : E14;
            out item outE25 : E25;
        }
        action '보행 가능 추정' {   // 활동 6, 수행: 보급 임무 시스템
            in item inE25 : E25;
            out item outE22 : E22;
        }
        action '지원 방식 결정' {   // 활동 6, 수행: 임무 지휘관
            in item inE22 : E22;
            out item outE21 : E21;
        }
        decide '걸어서 이동하나';
        action '이동 경로 선정' {   // 활동 6, 수행: 정찰 임무 시스템
            in item inE21 : E21;
        }
        action '구출 인원 파견 결정' {   // 활동 7, 수행: 임무 지휘관
        }
        action '병사 위치를 수용 부대에 넘김' {   // 활동 7, 수행: 운용인원과 통제장비
            out item outE07 : E07;
            out item outE21 : E21;
        }
        fork 'FB03 분기';
        action '구출 인원 출동' {   // 활동 7, 수행: 인계 수용 부대
            in item inE07 : E07;
        }
        action '추가 전달, 교대로 머물며 감시' {   // 활동 7, 수행: 보급 임무 시스템
            in item inE21 : E21;
        }
        join 'FB03 합류';

        // 제어 흐름
        first start then '영상으로 병사 최종 확인';
        first '영상으로 병사 최종 확인' then '보급 지시';
        first '보급 지시' then '보급 임무 시스템 발진';
        first '보급 임무 시스템 발진' then '구호 물품 전달';
        first '구호 물품 전달' then '물품 수령';
        first '물품 수령' then '상태 질문, 부상 관찰';
        first '상태 질문, 부상 관찰' then '상태 응답';
        first '상태 응답' then '보행 가능 추정';
        first '보행 가능 추정' then '지원 방식 결정';
        first '지원 방식 결정' then '걸어서 이동하나';
        first '걸어서 이동하나' if '도보 이동' then '이동 경로 선정';
        first '이동 경로 선정' then done;
        first '걸어서 이동하나' if not '도보 이동' then '구출 인원 파견 결정';
        first '구출 인원 파견 결정' then '병사 위치를 수용 부대에 넘김';
        first '병사 위치를 수용 부대에 넘김' then 'FB03 분기';
        first 'FB03 분기' then '구출 인원 출동';
        first 'FB03 분기' then '추가 전달, 교대로 머물며 감시';
        first '구출 인원 출동' then 'FB03 합류';
        first '추가 전달, 교대로 머물며 감시' then 'FB03 합류';
        first 'FB03 합류' then done;

        // 항목 흐름 (OV-3 교환 번호)
        flow from '보급 지시'.outE04 to '보급 임무 시스템 발진'.inE04;
        flow from '보급 임무 시스템 발진'.outE21 to '구호 물품 전달'.inE21;
        flow from '구호 물품 전달'.outE14 to '물품 수령'.inE14;
        flow from '상태 질문, 부상 관찰'.outE14 to '상태 응답'.inE14;
        flow from '상태 응답'.outE25 to '보행 가능 추정'.inE25;
        flow from '보행 가능 추정'.outE22 to '지원 방식 결정'.inE22;   // 중계: E05
        flow from '지원 방식 결정'.outE21 to '이동 경로 선정'.inE21;   // 중계: E04
        flow from '병사 위치를 수용 부대에 넘김'.outE07 to '구출 인원 출동'.inE07;
        flow from '병사 위치를 수용 부대에 넘김'.outE21 to '추가 전달, 교대로 머물며 감시'.inE21;   // 중계: E04
    }
}
