// L04c 경로 위협 대응
package OV5b_L04c {
    private import ScalarValues::*;
    private import OV1_Context::*;

    action def 'L04c 경로 위협 대응' {
        doc /* 04:30. 위협 저지로 가는 길은 제때 받은 승인을 거치는 한 갈래뿐이다(MoE-3, R1, R2). */

        attribute '회피 가능' : Boolean { doc /* 공격 임무 시스템 판단 */ }
        attribute '시간 안 승인' : Boolean { doc /* 공격 임무 시스템이 판정. 불허, 무응답, 통신 두절은 모두 거짓 */ }

        action '앞길 순찰조 탐지' {   // 활동 8, 수행: 정찰 임무 시스템
            in item inE12 : E12;
        }
        action '회피 가능성 판단' {   // 활동 9, 수행: 공격 임무 시스템
        }
        decide '피할 수 있나';
        action '우회 경로 재계획' {   // 활동 8, 수행: 정찰 임무 시스템
        }
        action '교전 승인 요청 작성' {   // 활동 9, 수행: 공격 임무 시스템
            out item outE22 : E22;
        }
        fork '요청 분기';
        action '교전 규칙 확인, 승인 판단' {   // 활동 10, 수행: 임무 지휘관
            in item inE22 : E22;
            out item outE21 : E21;
        }
        action '정해진 시간까지 응답 대기' {   // 활동 9, 수행: 공격 임무 시스템
            in item inE21 : E21;
        }
        decide '시간 안에 승인 받았나';
        action '순찰조 접근 저지' {   // 활동 11, 수행: 공격 임무 시스템
        }
        action '결과 보고' {   // 활동 11, 수행: 공격 임무 시스템
            out item outE22 : E22;
        }
        action '은신 지점 안내' {   // 활동 12, 수행: 보급 임무 시스템
            out item outE14 : E14;
        }
        action '은신 대기' {   // 활동 12, 수행: 고립 대상
            in item inE14 : E14;
        }
        action '순찰조 통과 감시, 우회 판단' {   // 활동 12, 수행: 정찰 임무 시스템
            out item outE22 : E22;
        }
        merge '기록 합류';
        action '교전 기록 작성' {   // 활동 10, 수행: 운용인원과 통제장비
            in item inE22 : E22;
        }

        // 제어 흐름
        first start then '앞길 순찰조 탐지';
        first '앞길 순찰조 탐지' then '회피 가능성 판단';
        first '회피 가능성 판단' then '피할 수 있나';
        first '피할 수 있나' if '회피 가능' then '우회 경로 재계획';
        first '우회 경로 재계획' then done;
        first '피할 수 있나' if not '회피 가능' then '교전 승인 요청 작성';
        first '교전 승인 요청 작성' then '요청 분기';
        first '요청 분기' then '교전 규칙 확인, 승인 판단';
        first '요청 분기' then '정해진 시간까지 응답 대기';
        first '정해진 시간까지 응답 대기' then '시간 안에 승인 받았나';
        first '시간 안에 승인 받았나' if '시간 안 승인' then '순찰조 접근 저지';
        first '시간 안에 승인 받았나' if not '시간 안 승인' then '은신 지점 안내';
        first '순찰조 접근 저지' then '결과 보고';
        first '결과 보고' then '기록 합류';
        first '은신 지점 안내' then '은신 대기';
        first '은신 대기' then '순찰조 통과 감시, 우회 판단';
        first '순찰조 통과 감시, 우회 판단' then '기록 합류';
        first '기록 합류' then '교전 기록 작성';
        first '교전 기록 작성' then done;

        // 항목 흐름 (OV-3 교환 번호)
        flow from '교전 승인 요청 작성'.outE22 to '교전 규칙 확인, 승인 판단'.inE22;   // 중계: E05
        flow from '교전 규칙 확인, 승인 판단'.outE21 to '정해진 시간까지 응답 대기'.inE21;   // 승인 또는 불허. 중계: E04
        flow from '은신 지점 안내'.outE14 to '은신 대기'.inE14;
        flow from '결과 보고'.outE22 to '교전 기록 작성'.inE22;   // 중계: E05
        flow from '순찰조 통과 감시, 우회 판단'.outE22 to '교전 기록 작성'.inE22;   // 중계: E05
    }
}
