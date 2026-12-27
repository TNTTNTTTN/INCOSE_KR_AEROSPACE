// L05 운용 한계 경고와 안전 복귀 (OV-5a, OV-5b)
package OA_L05 {
    private import ScalarValues::*;
    private import OA_Exchange::*;

    action def 'L05 운용 한계 경고와 안전 복귀' {
        doc /* 임무 내내 되풀이한다. 배터리, 결빙, 바람, 위치 오차, 통신 상태가 한계에 가까워지면 경고하고, 지시가 없으면 스스로 안전한 쪽을 고른다 (R13, R21, R24). 받은 지시는 보낸 쪽과 내용이 확인된 것만 따른다 (R27). 드론 스테이션은 외부 전기가 끊겼는지 나란히 살피며, 이 감시는 임무가 없을 때도 대설특보 동안 이어 간다 (R29). 통신중계가 끊기면 위성으로 잇고 (R31), 드론 위치와 현장 관측을 항공 교통 당국, 구조 헬기, 기상 기관과 나눈다 (R33, R34). 운용인원의 근무 시간과 지휘관이 답하는지도 함께 살핀다 (R39, R40). */

        // ---- 분기 조건. 한 분기에서는 하나만 참이다 ----
        attribute '한계에 가까운가: 가까움' : Boolean;
        attribute '한계에 가까운가: 정상' : Boolean;
        attribute '바로 돌아와야 하나: 아직 아님' : Boolean;
        attribute '바로 돌아와야 하나: 바로 복귀' : Boolean;
        attribute '지시를 받았나: 받음' : Boolean;
        attribute '지시를 받았나: 못 받음' : Boolean;
        attribute '자율로 이어 갈 수 있나: 10분 안' : Boolean;
        attribute '자율로 이어 갈 수 있나: 10분 넘음' : Boolean;
        attribute '확인된 지시인가: 확인됨' : Boolean;
        attribute '확인된 지시인가: 확인 안 됨' : Boolean;
        attribute '외부 전기가 끊겼나: 끊김' : Boolean;
        attribute '외부 전기가 끊겼나: 정상' : Boolean;
        attribute '주 통신이 끊겼나: 끊김' : Boolean;
        attribute '주 통신이 끊겼나: 정상' : Boolean;
        attribute '구조 헬기가 들어오나: 들어옴' : Boolean;
        attribute '구조 헬기가 들어오나: 없음' : Boolean;
        attribute '자리를 넘길 때인가: 넘김' : Boolean;
        attribute '자리를 넘길 때인가: 아직' : Boolean;
        attribute '지휘관이 답하나: 답 없음' : Boolean;
        attribute '지휘관이 답하나: 답함' : Boolean;

        // ---- 활동. 수행 주체는 trace/OA_Allocation에 적는다 ----
        action '기체, 링크, 위치 상태 감시';   // M5-01
        action '한계 경고, 원인 보고' {   // M5-02
            out item outE22 : E22;
        }
        action '경고 전달' {   // M5-03
            in item inE22 : E22;
            out item outE34 : E34;
        }
        action '경고 검토, 대응 지시' {   // M5-04
            in item inE34 : E34;
            out item outE33 : E33;
        }
        action '대응 지시 전달' {   // M5-05
            in item inE33 : E33;
            out item outE21 : E21;
        }
        action '지시 수행';   // M5-06
        action '하달받은 임무 자율 지속';   // M5-07
        action '안전 지점 대기';   // M5-08
        action '즉시 복귀';   // M5-09
        action '지시 보낸 쪽, 내용 확인' {   // M5-10
            in item inE21 : E21;
        }
        action '확인 안 된 지시 거부';   // M5-11
        action '스테이션 전원 감시';   // M5-12
        action '예비 전원 전환, 남은 시간 보고' {   // M5-13
            out item outE34 : E34;
        }
        action '남은 시간 확인, 전력 사용 계획' {   // M5-14
            in item inE34 : E34;
        }
        action '통제장비와 이어진 길 감시';   // M5-15
        action '위성 예비 경로로 전환' {   // M5-16
            out item outE34 : E34;
        }
        action '예비 경로 확인, 보낼 순서 정하기' {   // M5-17
            in item inE34 : E34;
        }
        action '드론 위치와 현장 관측 보내기' {   // M5-18
            out item outE50 : E50;
            out item outE53 : E53;
        }
        action '드론 위치 확인' {   // M5-19
            in item inE50 : E50;
        }
        action '구조 헬기 진입 통보' {   // M5-20
            out item outE51 : E51;
        }
        action '헬기 구역 비우기 지시' {   // M5-21
            in item inE51 : E51;
            out item outE33 : E33;
        }
        action '비우기 명령 전달' {   // M5-22
            in item inE33 : E33;
            out item outE21 : E21;
        }
        action '헬기 구역 비우기' {   // M5-23
            in item inE21 : E21;
        }
        action '비움 확인, 알림' {   // M5-24
            out item outE52 : E52;
        }
        action '헬기 구역 진입' {   // M5-25
            in item inE52 : E52;
        }
        action '현장 관측 반영' {   // M5-26
            in item inE53 : E53;
        }
        action '근무 시간 확인';   // M5-27
        action '함께 보며 넘겨주기';   // M5-28
        action '지휘관 응답 확인';   // M5-29
        action '지휘 넘겨받기, 알림' {   // M5-30
            out item outE62 : E62;
        }
        action '지휘 대행 기록' {   // M5-31
            in item inE62 : E62;
        }
        action '지휘 대행 복창' {   // M5-32
            in item inE62 : E62;
        }

        // ---- 분기, 합류, 병행 ----
        fork '나란히 시작 1';
        decide '외부 전기가 끊겼나';
        decide '한계에 가까운가';
        fork '나란히 시작 2';
        decide '바로 돌아와야 하나';
        decide '구조 헬기가 들어오나';
        decide '주 통신이 끊겼나';
        merge '합류 1';
        merge '합류 2';
        decide '자리를 넘길 때인가';
        merge '합류 3';
        decide '지시를 받았나';
        merge '합류 4';
        decide '확인된 지시인가';
        decide '지휘관이 답하나';
        merge '합류 5';
        decide '자율로 이어 갈 수 있나';
        merge '합류 6';
        fork '나란히 시작 3';
        join '모두 끝남 1';
        merge '합류 7';
        join '모두 끝남 2';

        // ---- 제어 흐름 ----
        first start then '나란히 시작 1';
        first '나란히 시작 1' then '드론 위치와 현장 관측 보내기';
        first '나란히 시작 1' then '근무 시간 확인';
        first '나란히 시작 1' then '지휘관 응답 확인';
        first '나란히 시작 1' then '스테이션 전원 감시';
        first '나란히 시작 1' then '통제장비와 이어진 길 감시';
        first '나란히 시작 1' then '기체, 링크, 위치 상태 감시';
        first '드론 위치와 현장 관측 보내기' then '나란히 시작 2';
        first '스테이션 전원 감시' then '외부 전기가 끊겼나';
        first '기체, 링크, 위치 상태 감시' then '한계에 가까운가';
        first '외부 전기가 끊겼나' if '외부 전기가 끊겼나: 정상' then '합류 1';
        first '외부 전기가 끊겼나' if '외부 전기가 끊겼나: 끊김' then '예비 전원 전환, 남은 시간 보고';
        first '한계에 가까운가' if '한계에 가까운가: 가까움' then '바로 돌아와야 하나';
        first '한계에 가까운가' if '한계에 가까운가: 정상' then '합류 6';
        first '나란히 시작 2' then '현장 관측 반영';
        first '나란히 시작 2' then '드론 위치 확인';
        first '현장 관측 반영' then '모두 끝남 2';
        first '근무 시간 확인' then '자리를 넘길 때인가';
        first '드론 위치 확인' then '구조 헬기가 들어오나';
        first '예비 전원 전환, 남은 시간 보고' then '남은 시간 확인, 전력 사용 계획';
        first '바로 돌아와야 하나' if '바로 돌아와야 하나: 아직 아님' then '한계 경고, 원인 보고';
        first '바로 돌아와야 하나' if '바로 돌아와야 하나: 바로 복귀' then '즉시 복귀';
        first '남은 시간 확인, 전력 사용 계획' then '합류 1';
        first '통제장비와 이어진 길 감시' then '주 통신이 끊겼나';
        first '한계 경고, 원인 보고' then '경고 전달';
        first '구조 헬기가 들어오나' if '구조 헬기가 들어오나: 들어옴' then '구조 헬기 진입 통보';
        first '구조 헬기가 들어오나' if '구조 헬기가 들어오나: 없음' then '합류 3';
        first '구조 헬기 진입 통보' then '헬기 구역 비우기 지시';
        first '즉시 복귀' then '합류 6';
        first '주 통신이 끊겼나' if '주 통신이 끊겼나: 정상' then '합류 2';
        first '주 통신이 끊겼나' if '주 통신이 끊겼나: 끊김' then '위성 예비 경로로 전환';
        first '합류 1' then '모두 끝남 2';
        first '헬기 구역 비우기 지시' then '비우기 명령 전달';
        first '위성 예비 경로로 전환' then '예비 경로 확인, 보낼 순서 정하기';
        first '예비 경로 확인, 보낼 순서 정하기' then '합류 2';
        first '비우기 명령 전달' then '헬기 구역 비우기';
        first '경고 전달' then '경고 검토, 대응 지시';
        first '헬기 구역 비우기' then '비움 확인, 알림';
        first '합류 2' then '모두 끝남 2';
        first '비움 확인, 알림' then '헬기 구역 진입';
        first '경고 검토, 대응 지시' then '대응 지시 전달';
        first '헬기 구역 진입' then '합류 3';
        first '대응 지시 전달' then '지시를 받았나';
        first '자리를 넘길 때인가' if '자리를 넘길 때인가: 넘김' then '함께 보며 넘겨주기';
        first '자리를 넘길 때인가' if '자리를 넘길 때인가: 아직' then '합류 4';
        first '합류 3' then '모두 끝남 2';
        first '함께 보며 넘겨주기' then '합류 4';
        first '지시를 받았나' if '지시를 받았나: 받음' then '지시 보낸 쪽, 내용 확인';
        first '지시를 받았나' if '지시를 받았나: 못 받음' then '합류 5';
        first '지시 보낸 쪽, 내용 확인' then '확인된 지시인가';
        first '합류 4' then '모두 끝남 2';
        first '지휘관 응답 확인' then '지휘관이 답하나';
        first '확인된 지시인가' if '확인된 지시인가: 확인됨' then '지시 수행';
        first '확인된 지시인가' if '확인된 지시인가: 확인 안 됨' then '확인 안 된 지시 거부';
        first '지시 수행' then '합류 6';
        first '지휘관이 답하나' if '지휘관이 답하나: 답 없음' then '지휘 넘겨받기, 알림';
        first '지휘관이 답하나' if '지휘관이 답하나: 답함' then '합류 7';
        first '지휘 넘겨받기, 알림' then '나란히 시작 3';
        first '확인 안 된 지시 거부' then '합류 5';
        first '합류 5' then '자율로 이어 갈 수 있나';
        first '자율로 이어 갈 수 있나' if '자율로 이어 갈 수 있나: 10분 안' then '하달받은 임무 자율 지속';
        first '자율로 이어 갈 수 있나' if '자율로 이어 갈 수 있나: 10분 넘음' then '안전 지점 대기';
        first '하달받은 임무 자율 지속' then '합류 6';
        first '안전 지점 대기' then '합류 6';
        first '합류 6' then '모두 끝남 2';
        first '나란히 시작 3' then '지휘 대행 기록';
        first '나란히 시작 3' then '지휘 대행 복창';
        first '지휘 대행 기록' then '모두 끝남 1';
        first '지휘 대행 복창' then '모두 끝남 1';
        first '모두 끝남 1' then '합류 7';
        first '합류 7' then '모두 끝남 2';
        first '모두 끝남 2' then done;

        // ---- 항목 흐름 (OV-3) ----
        flow of E22
            from '한계 경고, 원인 보고'.outE22 to '경고 전달'.inE22;
        flow of E34
            from '경고 전달'.outE34 to '경고 검토, 대응 지시'.inE34;
        flow of E33
            from '경고 검토, 대응 지시'.outE33 to '대응 지시 전달'.inE33;
        flow of E21
            from '대응 지시 전달'.outE21 to '지시 보낸 쪽, 내용 확인'.inE21;
        flow of E34
            from '예비 전원 전환, 남은 시간 보고'.outE34 to '남은 시간 확인, 전력 사용 계획'.inE34;
        flow of E34
            from '위성 예비 경로로 전환'.outE34 to '예비 경로 확인, 보낼 순서 정하기'.inE34;
        flow of E50
            from '드론 위치와 현장 관측 보내기'.outE50 to '드론 위치 확인'.inE50;
        flow of E53
            from '드론 위치와 현장 관측 보내기'.outE53 to '현장 관측 반영'.inE53;
        flow of E51
            from '구조 헬기 진입 통보'.outE51 to '헬기 구역 비우기 지시'.inE51;
        flow of E33
            from '헬기 구역 비우기 지시'.outE33 to '비우기 명령 전달'.inE33;
        flow of E21
            from '비우기 명령 전달'.outE21 to '헬기 구역 비우기'.inE21;
        flow of E52
            from '비움 확인, 알림'.outE52 to '헬기 구역 진입'.inE52;
        flow of E62
            from '지휘 넘겨받기, 알림'.outE62 to '지휘 대행 기록'.inE62;
        flow of E62
            from '지휘 넘겨받기, 알림'.outE62 to '지휘 대행 복창'.inE62;
    }
}
