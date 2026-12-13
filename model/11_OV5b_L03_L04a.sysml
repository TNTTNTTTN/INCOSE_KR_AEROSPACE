// L03-L04a 탐색과 확인
package OV5b_L03_L04a {
    private import ScalarValues::*;
    private import OV1_Context::*;

    action def 'L03-L04a 탐색과 확인' {
        doc /* 02:50~03:20. 확신 정도가 낮은 신호는 사람이 영상으로 가린다. */

        attribute '확신 정도 기준 미달' : Boolean { doc /* R12. 기준값은 팀 결정 */ }
        attribute '시간 안 발견' : Boolean { doc /* 정해진 탐색 시간. 거짓이면 FB-04 */ }

        action '탐색 구역 도착, 위치 유지' {   // 활동 3, 수행: 소형 드론
            in item inE09 : E09;
        }
        action '구역을 나눠 탐색' {   // 활동 3, 수행: 정찰 임무 시스템
            in item inE10 : E10;
        }
        action '열 신호 탐지, 확신 정도 판단' {   // 활동 3, 수행: 정찰 임무 시스템
            in item inE12 : E12;
            out item outE22 : E22;
        }
        decide '확신 정도가 낮은가';
        action '영상으로 확인, 미끼 제외' {   // 활동 3, 수행: 임무 지휘관
            in item inE22 : E22;
            out item outE21 : E21;
        }
        merge '판단 합류';
        action '탐색 이어감' {   // 활동 3, 수행: 정찰 임무 시스템
            in item inE21 : E21;
        }
        decide '시간 안에 찾았나';
        action '탐색 종료, 구역 감시 인계' {   // 활동 4, 수행: 임무 지휘관
        }
        action '병사 발견, 아군 식별 신호' {   // 활동 5, 수행: 정찰 임무 시스템
            out item outE14 : E14;
        }
        action '약속된 응답 신호' {   // 활동 5, 수행: 고립 대상
            in item inE14 : E14;
            out item outE15 : E15;
        }
        action '응답 확인, 위치와 영상 송신' {   // 활동 5, 수행: 정찰 임무 시스템
            in item inE15 : E15;
        }

        // 제어 흐름
        first start then '탐색 구역 도착, 위치 유지';
        first '탐색 구역 도착, 위치 유지' then '구역을 나눠 탐색';
        first '구역을 나눠 탐색' then '열 신호 탐지, 확신 정도 판단';
        first '열 신호 탐지, 확신 정도 판단' then '확신 정도가 낮은가';
        first '확신 정도가 낮은가' if '확신 정도 기준 미달' then '영상으로 확인, 미끼 제외';
        first '확신 정도가 낮은가' if not '확신 정도 기준 미달' then '판단 합류';
        first '영상으로 확인, 미끼 제외' then '판단 합류';
        first '판단 합류' then '탐색 이어감';
        first '탐색 이어감' then '시간 안에 찾았나';
        first '시간 안에 찾았나' if not '시간 안 발견' then '탐색 종료, 구역 감시 인계';
        first '탐색 종료, 구역 감시 인계' then done;
        first '시간 안에 찾았나' if '시간 안 발견' then '병사 발견, 아군 식별 신호';
        first '병사 발견, 아군 식별 신호' then '약속된 응답 신호';
        first '약속된 응답 신호' then '응답 확인, 위치와 영상 송신';
        first '응답 확인, 위치와 영상 송신' then done;

        // 항목 흐름 (OV-3 교환 번호)
        flow from '열 신호 탐지, 확신 정도 판단'.outE22 to '영상으로 확인, 미끼 제외'.inE22;   // 중계: E05
        flow from '영상으로 확인, 미끼 제외'.outE21 to '탐색 이어감'.inE21;   // 중계: E04
        flow from '병사 발견, 아군 식별 신호'.outE14 to '약속된 응답 신호'.inE14;
        flow from '약속된 응답 신호'.outE15 to '응답 확인, 위치와 영상 송신'.inE15;
    }
}
