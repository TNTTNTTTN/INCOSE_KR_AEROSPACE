// L01-L02 접수와 출동 (OV-5a, OV-5b)
package OA_L01_L02 {
    private import ScalarValues::*;
    private import OA_Exchange::*;

    action def 'L01-L02 접수와 출동' {
        doc /* 접수 0분~8분. 조난 신고부터 소형 드론이 탐색 구역에 닿을 때까지. 산악구조대는 드론과 같은 때 출발한다. 매몰자가 있으면 동행자가 119 안내를 받아 먼저 찾기 시작한다. 접수 전의 입산 신고, 특보 때 남은 사람 확인, 비상 전화, 미하산 통보도 여기에 담는다 (R35, R36). */

        // ---- 분기 조건. 한 분기에서는 하나만 참이다 ----
        attribute '드론 시스템을 보내나: 보류' : Boolean;
        attribute '드론 시스템을 보내나: 투입' : Boolean;
        attribute '통화가 끊겼나: 끊김' : Boolean;
        attribute '통화가 끊겼나: 이어짐' : Boolean;
        attribute '직접 신고할 수 있나: 가능' : Boolean;
        attribute '직접 신고할 수 있나: 불가능' : Boolean;
        attribute '휴대전화가 되나: 됨' : Boolean;
        attribute '휴대전화가 되나: 안 됨' : Boolean;
        attribute '통화를 이어 가나: 끄고 찾음' : Boolean;
        attribute '통화를 이어 가나: 이어 감' : Boolean;
        attribute '통화를 이어 가나: 해당 없음' : Boolean;
        attribute '교대할 때인가: 예' : Boolean;
        attribute '교대할 때인가: 아니오' : Boolean;

        // ---- 활동. 수행 주체는 trace/OA_Allocation에 적는다 ----
        action '조난 신고' {   // M1-01
            out item outE29 : E29;
        }
        action '신고 접수, 출동 지령' {   // M1-02
            in item inE29 : E29;
            in item inE55 : E55;
            out item outE30 : E30;
        }
        action '기상과 눈사태 위험 제공' {   // M1-03
            out item outE32 : E32;
        }
        action '위험 정보 확인, 투입 근거 정리' {   // M1-04
            in item inE32 : E32;
            out item outE46 : E46;
        }
        action '지령 접수, 사고 상황 확인' {   // M1-05
            in item inE30 : E30;
        }
        action '투입 판단' {   // M1-06
            in item inE46 : E46;
            out item outE47 : E47;
        }
        action '지상 수색으로 전환 보고' {   // M1-07
            out item outE31 : E31;
        }
        action '전환 보고 접수' {   // M1-08
            in item inE31 : E31;
        }
        action '임무 계획 선택' {   // M1-09
            in item inE47 : E47;
            out item outE28 : E28;
        }
        action '비행 승인' {   // M1-10
            in item inE28 : E28;
            out item outE03 : E03;
        }
        action '공역 승인 확인, 임무 명령 송신' {   // M1-11
            in item inE03 : E03;
            out item outE33 : E33;
        }
        action '임무 시스템 장착 상태 확인';   // M1-12
        action '명령 수신, 임무 분배, 발진' {   // M1-13
            in item inE33 : E33;
            out item outE21 : E21;
        }
        action '탐색 구역으로 이동' {   // M1-14
            in item inE21 : E21;
        }
        action '구조대 출동 지시' {   // M1-15
            out item outE42 : E42;
        }
        action '구조대 출발' {   // M1-16
            in item inE42 : E42;
        }
        action '동행자에게 발굴 안내' {   // M1-17
            out item outE48 : E48;
        }
        action '동행자 탐색과 발굴 시작' {   // M1-18
            in item inE48 : E48;
        }
        action '되걸기와 문자로 안내 잇기' {   // M1-19
            out item outE48 : E48;
        }
        action '입산 신고' {   // M1-20
            in item inE64 : E64;
            out item outE54 : E54;
        }
        action '입산 기록, 하산 확인' {   // M1-21
            in item inE54 : E54;
        }
        action '대설특보 알림' {   // M1-22
            out item outE56 : E56;
            out item outE32 : E32;
        }
        action '남은 사람 확인' {   // M1-23
            in item inE56 : E56;
            out item outE57 : E57;
        }
        action '안내에 따라 하산' {   // M1-24
            in item inE57 : E57;
        }
        action '비상 전화로 신고' {   // M1-25
            out item outE29 : E29;
        }
        action '미하산 확인, 119 통보' {   // M1-26
            out item outE55 : E55;
        }
        action '위치와 인원 먼저 받기' {   // M1-27
            in item inE29 : E29;
        }
        action '통화와 탐색 나누기' {   // M1-28
            in item inE48 : E48;
        }
        action '전화 끄고 찾게 안내' {   // M1-29
            out item outE48 : E48;
        }
        action '혼자 탐색과 발굴 시작' {   // M1-30
            in item inE48 : E48;
        }
        action '촬영과 신호 안내' {   // M1-31
            out item outE64 : E64;
        }
        action '대기 위치 고르기' {   // M1-32
            in item inE32 : E32;
            out item outE46 : E46;
        }
        action '전진 대기 지시' {   // M1-33
            in item inE46 : E46;
            out item outE42 : E42;
        }
        action '전진 대기' {   // M1-34
            in item inE42 : E42;
        }
        action '대기 조 교대';   // M1-35
        action '쉬던 조 출발 준비' {   // M1-36
            in item inE42 : E42;
        }

        // ---- 분기, 합류, 병행 ----
        fork '나란히 시작 1';
        decide '직접 신고할 수 있나';
        merge '합류 1';
        decide '휴대전화가 되나';
        decide '교대할 때인가';
        merge '합류 2';
        fork '나란히 시작 2';
        fork '나란히 시작 3';
        decide '통화를 이어 가나';
        join '모두 끝남 1';
        decide '통화가 끊겼나';
        decide '드론 시스템을 보내나';
        fork '나란히 시작 4';
        merge '합류 3';
        merge '합류 4';
        join '모두 끝남 2';
        fork '나란히 시작 5';
        join '모두 끝남 3';
        join '모두 끝남 4';

        // ---- 제어 흐름 ----
        first start then '촬영과 신호 안내';
        first '촬영과 신호 안내' then '입산 신고';
        first '입산 신고' then '입산 기록, 하산 확인';
        first '입산 기록, 하산 확인' then '대설특보 알림';
        first '대설특보 알림' then '나란히 시작 1';
        first '나란히 시작 1' then '남은 사람 확인';
        first '나란히 시작 1' then '대기 위치 고르기';
        first '남은 사람 확인' then '안내에 따라 하산';
        first '대기 위치 고르기' then '전진 대기 지시';
        first '안내에 따라 하산' then '직접 신고할 수 있나';
        first '전진 대기 지시' then '합류 1';
        first '직접 신고할 수 있나' if '직접 신고할 수 있나: 가능' then '휴대전화가 되나';
        first '직접 신고할 수 있나' if '직접 신고할 수 있나: 불가능' then '미하산 확인, 119 통보';
        first '합류 1' then '전진 대기';
        first '미하산 확인, 119 통보' then '합류 2';
        first '전진 대기' then '교대할 때인가';
        first '휴대전화가 되나' if '휴대전화가 되나: 됨' then '조난 신고';
        first '휴대전화가 되나' if '휴대전화가 되나: 안 됨' then '비상 전화로 신고';
        first '조난 신고' then '합류 2';
        first '교대할 때인가' if '교대할 때인가: 예' then '대기 조 교대';
        first '교대할 때인가' if '교대할 때인가: 아니오' then '모두 끝남 3';
        first '비상 전화로 신고' then '합류 2';
        first '대기 조 교대' then '합류 1';   // 되돌아감
        first '합류 2' then '위치와 인원 먼저 받기';
        first '위치와 인원 먼저 받기' then '나란히 시작 2';
        first '나란히 시작 2' then '신고 접수, 출동 지령';
        first '나란히 시작 2' then '통화를 이어 가나';
        first '신고 접수, 출동 지령' then '나란히 시작 3';
        first '나란히 시작 3' then '지령 접수, 사고 상황 확인';
        first '나란히 시작 3' then '기상과 눈사태 위험 제공';
        first '지령 접수, 사고 상황 확인' then '모두 끝남 1';
        first '기상과 눈사태 위험 제공' then '위험 정보 확인, 투입 근거 정리';
        first '통화를 이어 가나' if '통화를 이어 가나: 끄고 찾음' then '전화 끄고 찾게 안내';
        first '통화를 이어 가나' if '통화를 이어 가나: 이어 감' then '동행자에게 발굴 안내';
        first '통화를 이어 가나' if '통화를 이어 가나: 해당 없음' then '합류 4';
        first '전화 끄고 찾게 안내' then '혼자 탐색과 발굴 시작';
        first '위험 정보 확인, 투입 근거 정리' then '모두 끝남 1';
        first '혼자 탐색과 발굴 시작' then '합류 4';
        first '동행자에게 발굴 안내' then '통화와 탐색 나누기';
        first '모두 끝남 1' then '투입 판단';
        first '통화와 탐색 나누기' then '통화가 끊겼나';
        first '투입 판단' then '드론 시스템을 보내나';
        first '통화가 끊겼나' if '통화가 끊겼나: 끊김' then '되걸기와 문자로 안내 잇기';
        first '통화가 끊겼나' if '통화가 끊겼나: 이어짐' then '합류 3';
        first '드론 시스템을 보내나' if '드론 시스템을 보내나: 보류' then '지상 수색으로 전환 보고';
        first '드론 시스템을 보내나' if '드론 시스템을 보내나: 투입' then '임무 계획 선택';
        first '되걸기와 문자로 안내 잇기' then '합류 3';
        first '지상 수색으로 전환 보고' then '전환 보고 접수';
        first '임무 계획 선택' then '나란히 시작 4';
        first '전환 보고 접수' then done;
        first '나란히 시작 4' then '구조대 출동 지시';
        first '나란히 시작 4' then '비행 승인';
        first '나란히 시작 4' then '임무 시스템 장착 상태 확인';
        first '구조대 출동 지시' then '나란히 시작 5';
        first '비행 승인' then '공역 승인 확인, 임무 명령 송신';
        first '임무 시스템 장착 상태 확인' then '모두 끝남 2';
        first '합류 3' then '동행자 탐색과 발굴 시작';
        first '동행자 탐색과 발굴 시작' then '합류 4';
        first '공역 승인 확인, 임무 명령 송신' then '모두 끝남 2';
        first '합류 4' then '모두 끝남 4';
        first '모두 끝남 2' then '명령 수신, 임무 분배, 발진';
        first '명령 수신, 임무 분배, 발진' then '탐색 구역으로 이동';
        first '탐색 구역으로 이동' then '모두 끝남 4';
        first '나란히 시작 5' then '쉬던 조 출발 준비';
        first '나란히 시작 5' then '모두 끝남 3';
        first '쉬던 조 출발 준비' then '모두 끝남 4';
        first '모두 끝남 3' then '구조대 출발';
        first '구조대 출발' then '모두 끝남 4';
        first '모두 끝남 4' then done;

        // ---- 항목 흐름 (OV-3) ----
        flow of E29
            from '조난 신고'.outE29 to '신고 접수, 출동 지령'.inE29;
        flow of E29
            from '조난 신고'.outE29 to '위치와 인원 먼저 받기'.inE29;
        flow of E30
            from '신고 접수, 출동 지령'.outE30 to '지령 접수, 사고 상황 확인'.inE30;
        flow of E32
            from '기상과 눈사태 위험 제공'.outE32 to '위험 정보 확인, 투입 근거 정리'.inE32;
        flow of E46
            from '위험 정보 확인, 투입 근거 정리'.outE46 to '투입 판단'.inE46;
        flow of E47
            from '투입 판단'.outE47 to '임무 계획 선택'.inE47;
        flow of E31
            from '지상 수색으로 전환 보고'.outE31 to '전환 보고 접수'.inE31;
        flow of E28
            from '임무 계획 선택'.outE28 to '비행 승인'.inE28;
        flow of E03
            from '비행 승인'.outE03 to '공역 승인 확인, 임무 명령 송신'.inE03;
        flow of E33
            from '공역 승인 확인, 임무 명령 송신'.outE33 to '명령 수신, 임무 분배, 발진'.inE33;
        flow of E21
            from '명령 수신, 임무 분배, 발진'.outE21 to '탐색 구역으로 이동'.inE21;
        flow of E42
            from '구조대 출동 지시'.outE42 to '구조대 출발'.inE42;
        flow of E42
            from '구조대 출동 지시'.outE42 to '쉬던 조 출발 준비'.inE42;
        flow of E48
            from '동행자에게 발굴 안내'.outE48 to '동행자 탐색과 발굴 시작'.inE48;
        flow of E48
            from '동행자에게 발굴 안내'.outE48 to '통화와 탐색 나누기'.inE48;
        flow of E48
            from '되걸기와 문자로 안내 잇기'.outE48 to '동행자 탐색과 발굴 시작'.inE48;
        flow of E54
            from '입산 신고'.outE54 to '입산 기록, 하산 확인'.inE54;
        flow of E32
            from '대설특보 알림'.outE32 to '대기 위치 고르기'.inE32;
        flow of E56
            from '대설특보 알림'.outE56 to '남은 사람 확인'.inE56;
        flow of E57
            from '남은 사람 확인'.outE57 to '안내에 따라 하산'.inE57;
        flow of E29
            from '비상 전화로 신고'.outE29 to '신고 접수, 출동 지령'.inE29;
        flow of E29
            from '비상 전화로 신고'.outE29 to '위치와 인원 먼저 받기'.inE29;
        flow of E55
            from '미하산 확인, 119 통보'.outE55 to '신고 접수, 출동 지령'.inE55;
        flow of E48
            from '전화 끄고 찾게 안내'.outE48 to '혼자 탐색과 발굴 시작'.inE48;
        flow of E64
            from '촬영과 신호 안내'.outE64 to '입산 신고'.inE64;
        flow of E46
            from '대기 위치 고르기'.outE46 to '전진 대기 지시'.inE46;
        flow of E42
            from '전진 대기 지시'.outE42 to '전진 대기'.inE42;
    }
}
