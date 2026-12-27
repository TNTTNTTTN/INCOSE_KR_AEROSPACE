// L06 복귀와 재출동 준비 (OV-5a, OV-5b)
package OA_L06 {
    private import ScalarValues::*;
    private import OA_Exchange::*;

    action def 'L06 복귀와 재출동 준비' {
        doc /* 인계나 탐색 종료 뒤. 폭설이 이어지면 다음 신고에 바로 나갈 수 있게 준비를 먼저 끝내고, 기록 분석과 교육은 뒤에 한다. 철이 바뀌어 구성을 바꿀 때도 이 구간의 정비 쪽을 돈다 (R46). */

        // ---- 분기 조건. 한 분기에서는 하나만 참이다 ----
        attribute '검증을 통과했나: 통과' : Boolean;
        attribute '검증을 통과했나: 탈락' : Boolean;
        attribute '더 보관할 부분이 있나: 있음' : Boolean;
        attribute '더 보관할 부분이 있나: 없음' : Boolean;
        attribute '구성을 바꿀 때인가: 예' : Boolean;
        attribute '구성을 바꿀 때인가: 아니오' : Boolean;

        // ---- 활동. 수행 주체는 trace/OA_Allocation에 적는다 ----
        action '복귀 명령' {   // M6-01
            out item outE33 : E33;
        }
        action '복귀 명령 전달' {   // M6-02
            in item inE33 : E33;
            out item outE21 : E21;
        }
        action '스테이션으로 복귀, 착륙' {   // M6-03
            in item inE21 : E21;
            out item outE22 : E22;
        }
        action '기체 회수, 충전, 예열' {   // M6-04
            in item inE22 : E22;
        }
        action '스테이션 점검, 보급' {   // M6-05
            out item outE18 : E18;
        }
        action '점검 결과 반영' {   // M6-06
            in item inE18 : E18;
        }
        action '기체와 임무 시스템 정비' {   // M6-07
            out item outE26 : E26;
        }
        action '재출동 장착 지시' {   // M6-08
            out item outE24 : E24;
        }
        action '임무 시스템 장착' {   // M6-09
            in item inE26 : E26;
            in item inE24 : E24;
            out item outE23 : E23;
        }
        action '장착 상태 확인' {   // M6-10
            in item inE23 : E23;
        }
        action '출동 가능 확인';   // M6-11
        action '임무 기록 정리';   // M6-12
        action '임무 기록으로 모델 개선과 검증' {   // M6-13
            in item inE19 : E19;
        }
        action '검증한 모델 넘김' {   // M6-14
            out item outE20 : E20;
        }
        action '다음 출동 전 모델 탑재' {   // M6-15
            in item inE20 : E20;
        }
        action '기존 모델 유지';   // M6-16
        action '운용인원 교육' {   // M6-17
            in item inE27 : E27;
            out item outE17 : E17;
        }
        action '교육 반영' {   // M6-18
            in item inE17 : E17;
        }
        action '얼굴과 이름 가리기' {   // M6-19
            out item outE19 : E19;
            out item outE27 : E27;
        }
        action '필요한 부분만 따로 보관';   // M6-20
        action '원본 영상 지우기';   // M6-21
        action '지운 것 확인';   // M6-22
        action '구성 바꿀 기체 고르기';   // M6-23
        action '비컨 수신 장치 달거나 떼기';   // M6-24
        action '바꾼 구성 시험';   // M6-25

        // ---- 분기, 합류, 병행 ----
        fork '나란히 시작 1';
        decide '구성을 바꿀 때인가';
        merge '합류 1';
        join '모두 끝남 1';
        fork '나란히 시작 2';
        decide '더 보관할 부분이 있나';
        decide '검증을 통과했나';
        merge '합류 2';
        merge '합류 3';
        join '모두 끝남 2';

        // ---- 제어 흐름 ----
        first start then '복귀 명령';
        first '복귀 명령' then '복귀 명령 전달';
        first '복귀 명령 전달' then '스테이션으로 복귀, 착륙';
        first '스테이션으로 복귀, 착륙' then '기체 회수, 충전, 예열';
        first '기체 회수, 충전, 예열' then '나란히 시작 1';
        first '나란히 시작 1' then '구성을 바꿀 때인가';
        first '나란히 시작 1' then '스테이션 점검, 보급';
        first '스테이션 점검, 보급' then '점검 결과 반영';
        first '구성을 바꿀 때인가' if '구성을 바꿀 때인가: 예' then '구성 바꿀 기체 고르기';
        first '구성을 바꿀 때인가' if '구성을 바꿀 때인가: 아니오' then '합류 1';
        first '구성 바꿀 기체 고르기' then '비컨 수신 장치 달거나 떼기';
        first '점검 결과 반영' then '모두 끝남 1';
        first '비컨 수신 장치 달거나 떼기' then '바꾼 구성 시험';
        first '바꾼 구성 시험' then '합류 1';
        first '합류 1' then '기체와 임무 시스템 정비';
        first '기체와 임무 시스템 정비' then '재출동 장착 지시';
        first '재출동 장착 지시' then '임무 시스템 장착';
        first '임무 시스템 장착' then '장착 상태 확인';
        first '장착 상태 확인' then '모두 끝남 1';
        first '모두 끝남 1' then '출동 가능 확인';
        first '출동 가능 확인' then '임무 기록 정리';
        first '임무 기록 정리' then '얼굴과 이름 가리기';
        first '얼굴과 이름 가리기' then '나란히 시작 2';
        first '나란히 시작 2' then '더 보관할 부분이 있나';
        first '나란히 시작 2' then '운용인원 교육';
        first '나란히 시작 2' then '임무 기록으로 모델 개선과 검증';
        first '운용인원 교육' then '교육 반영';
        first '임무 기록으로 모델 개선과 검증' then '검증을 통과했나';
        first '더 보관할 부분이 있나' if '더 보관할 부분이 있나: 있음' then '필요한 부분만 따로 보관';
        first '더 보관할 부분이 있나' if '더 보관할 부분이 있나: 없음' then '합류 2';
        first '교육 반영' then '모두 끝남 2';
        first '필요한 부분만 따로 보관' then '합류 2';
        first '검증을 통과했나' if '검증을 통과했나: 통과' then '검증한 모델 넘김';
        first '검증을 통과했나' if '검증을 통과했나: 탈락' then '기존 모델 유지';
        first '검증한 모델 넘김' then '다음 출동 전 모델 탑재';
        first '합류 2' then '원본 영상 지우기';
        first '원본 영상 지우기' then '지운 것 확인';
        first '기존 모델 유지' then '합류 3';
        first '지운 것 확인' then '모두 끝남 2';
        first '다음 출동 전 모델 탑재' then '합류 3';
        first '합류 3' then '모두 끝남 2';
        first '모두 끝남 2' then done;

        // ---- 항목 흐름 (OV-3) ----
        flow of E33
            from '복귀 명령'.outE33 to '복귀 명령 전달'.inE33;
        flow of E21
            from '복귀 명령 전달'.outE21 to '스테이션으로 복귀, 착륙'.inE21;
        flow of E22
            from '스테이션으로 복귀, 착륙'.outE22 to '기체 회수, 충전, 예열'.inE22;
        flow of E18
            from '스테이션 점검, 보급'.outE18 to '점검 결과 반영'.inE18;
        flow of E26
            from '기체와 임무 시스템 정비'.outE26 to '임무 시스템 장착'.inE26;
        flow of E24
            from '재출동 장착 지시'.outE24 to '임무 시스템 장착'.inE24;
        flow of E23
            from '임무 시스템 장착'.outE23 to '장착 상태 확인'.inE23;
        flow of E20
            from '검증한 모델 넘김'.outE20 to '다음 출동 전 모델 탑재'.inE20;
        flow of E17
            from '운용인원 교육'.outE17 to '교육 반영'.inE17;
        flow of E19
            from '얼굴과 이름 가리기'.outE19 to '임무 기록으로 모델 개선과 검증'.inE19;
        flow of E27
            from '얼굴과 이름 가리기'.outE27 to '운용인원 교육'.inE27;
    }
}
