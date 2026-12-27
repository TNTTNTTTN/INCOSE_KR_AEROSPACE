// L04d 구조대 안내와 인계 (OV-5a, OV-5b)
package OA_L04d {
    private import ScalarValues::*;
    private import OA_Exchange::*;
    private import OA_L04e::*;

    action def 'L04d 구조대 안내와 인계' {
        doc /* 접수 20분~140분. 구조대는 이미 이동 중이며, 확정한 위치와 안전 경로를 받아 현장에 닿고 의료기관에 넘긴다. */

        // ---- 분기 조건. 한 분기에서는 하나만 참이다 ----
        attribute '경로가 안전한가: 안전' : Boolean;
        attribute '경로가 안전한가: 위험' : Boolean;
        attribute '지원이 더 필요한가: 계속' : Boolean;
        attribute '지원이 더 필요한가: 끝남' : Boolean;
        attribute '받을 수 있나: 가능' : Boolean;
        attribute '받을 수 있나: 불가능' : Boolean;
        attribute '위험 구역 안인가: 안' : Boolean;
        attribute '위험 구역 안인가: 밖' : Boolean;
        attribute '들것이 더 필요한가: 예' : Boolean;
        attribute '들것이 더 필요한가: 아니오' : Boolean;

        // ---- 활동. 수행 주체는 trace/OA_Allocation에 적는다 ----
        action '안전 경로 산출, 전달' {   // M4d-01
            out item outE37 : E37;
        }
        action '경로 선행 정찰';   // M4d-02
        action '구조대 접근' {   // M4d-03
            in item inE37 : E37;
        }
        action '현장 도착, 발굴과 응급 처치' {   // M4d-04
            out item outE40 : E40;
        }
        action '처치 받음' {   // M4d-05
            in item inE40 : E40;
        }
        action '상태와 처치 기록 전송' {   // M4d-06
            out item outE41 : E41;
        }
        action '도착 예상 시각 통보' {   // M4d-07
            in item inE41 : E41;
            in item inE47 : E47;
            out item outE07 : E07;
        }
        action '인계 준비' {   // M4d-08
            in item inE07 : E07;
        }
        action '조난자 이송' {   // M4d-09
            in item inE42 : E42;
        }
        action '환자 인계' {   // M4d-10
            out item outE44 : E44;
        }
        action '인계 확인' {   // M4d-11
            in item inE44 : E44;
            out item outE08 : E08;
        }
        action '종료 보고' {   // M4d-12
            in item inE08 : E08;
            out item outE31 : E31;
        }
        action '종료 접수' {   // M4d-13
            in item inE31 : E31;
        }
        action '통신 중계와 조명 유지';   // M4d-14
        action '다음 기체 발진, 자리 인계' {   // M4d-15
            out item outE21 : E21;
        }
        action '다음 기체 자리 잡음, 앞 기체 회수' {   // M4d-16
            in item inE21 : E21;
        }
        action '배터리 교체, 재발진 준비';   // M4d-17
        action '이송할 병원 문의' {   // M4d-18
            out item outE58 : E58;
        }
        action '받을 수 있는지 회신' {   // M4d-19
            in item inE58 : E58;
            out item outE59 : E59;
        }
        action '이송할 병원 확정, 알림' {   // M4d-20
            in item inE59 : E59;
            out item outE60 : E60;
        }
        action '이송할 병원 전파' {   // M4d-21
            in item inE60 : E60;
            out item outE42 : E42;
            out item outE47 : E47;
        }
        action '위치 자동 보고' {   // M4d-22
            out item outE61 : E61;
        }
        action '구조대 위치 확인' {   // M4d-23
            in item inE61 : E61;
        }
        action '위험 구역 밖으로 옮기기';   // M4d-24
        action '남은 처치, 이송 준비';   // M4d-25
        action '위험 구역 입구까지 이동' {   // M4d-26
            in item inE37 : E37;
        }
        action '통과 확인 보내기' {   // M4d-27
            out item outE37 : E37;
        }
        action '쉬던 조 출동 지시' {   // M4d-28
            out item outE42 : E42;
        }
        action '두 번째 들것 구조와 인계' {   // M4d-29
            in item inE42 : E42;
        }
        action '눈사태 길목 표시';   // M4d-30
        action '한 사람씩 현장에 들어가기';   // M4d-31
        action '안전 지점에서 지켜보기';   // M4d-32
        action '위험 감시' : 'L04e 2차 눈사태 감시와 대피';   // L04e 호출

        // ---- 분기, 합류, 병행 ----
        fork '나란히 시작 1';
        decide '들것이 더 필요한가';
        merge '합류 1';
        merge '합류 2';
        merge '합류 3';
        decide '경로가 안전한가';
        decide '받을 수 있나';
        merge '합류 4';
        fork '나란히 시작 2';
        join '모두 끝남 1';
        join '모두 끝남 2';
        fork '나란히 시작 3';
        decide '지원이 더 필요한가';
        join '모두 끝남 3';
        decide '위험 구역 안인가';
        merge '합류 5';
        join '모두 끝남 4';
        join '모두 끝남 5';
        join '모두 끝남 6';

        // ---- 제어 흐름 ----
        first start then '나란히 시작 1';
        first '나란히 시작 1' then '합류 1';
        first '나란히 시작 1' then '합류 2';
        first '나란히 시작 1' then '위험 감시';
        first '나란히 시작 1' then '합류 3';
        first '나란히 시작 1' then '위험 구역 입구까지 이동';
        first '나란히 시작 1' then '위치 자동 보고';
        first '나란히 시작 1' then '들것이 더 필요한가';
        first '위험 감시' then '모두 끝남 6';
        first '들것이 더 필요한가' if '들것이 더 필요한가: 예' then '쉬던 조 출동 지시';
        first '들것이 더 필요한가' if '들것이 더 필요한가: 아니오' then '합류 4';
        first '합류 1' then '이송할 병원 문의';
        first '합류 2' then '안전 경로 산출, 전달';
        first '이송할 병원 문의' then '받을 수 있는지 회신';
        first '쉬던 조 출동 지시' then '두 번째 들것 구조와 인계';
        first '안전 경로 산출, 전달' then '경로 선행 정찰';
        first '위험 구역 입구까지 이동' then '모두 끝남 1';
        first '합류 3' then '나란히 시작 2';
        first '경로 선행 정찰' then '경로가 안전한가';
        first '두 번째 들것 구조와 인계' then '합류 4';
        first '받을 수 있는지 회신' then '받을 수 있나';
        first '경로가 안전한가' if '경로가 안전한가: 안전' then '눈사태 길목 표시';
        first '경로가 안전한가' if '경로가 안전한가: 위험' then '합류 2';   // 되돌아감
        first '받을 수 있나' if '받을 수 있나: 가능' then '이송할 병원 확정, 알림';
        first '받을 수 있나' if '받을 수 있나: 불가능' then '합류 1';   // 되돌아감
        first '합류 4' then '모두 끝남 6';
        first '이송할 병원 확정, 알림' then '이송할 병원 전파';
        first '눈사태 길목 표시' then '통과 확인 보내기';
        first '위치 자동 보고' then '구조대 위치 확인';
        first '나란히 시작 2' then '배터리 교체, 재발진 준비';
        first '나란히 시작 2' then '통신 중계와 조명 유지';
        first '이송할 병원 전파' then '모두 끝남 5';
        first '통과 확인 보내기' then '모두 끝남 1';
        first '배터리 교체, 재발진 준비' then '모두 끝남 2';
        first '통신 중계와 조명 유지' then '모두 끝남 2';
        first '모두 끝남 1' then '구조대 접근';
        first '구조대 위치 확인' then '모두 끝남 6';
        first '구조대 접근' then '나란히 시작 3';
        first '모두 끝남 2' then '다음 기체 발진, 자리 인계';
        first '다음 기체 발진, 자리 인계' then '다음 기체 자리 잡음, 앞 기체 회수';
        first '나란히 시작 3' then '안전 지점에서 지켜보기';
        first '나란히 시작 3' then '한 사람씩 현장에 들어가기';
        first '나란히 시작 3' then '현장 도착, 발굴과 응급 처치';
        first '다음 기체 자리 잡음, 앞 기체 회수' then '지원이 더 필요한가';
        first '안전 지점에서 지켜보기' then '모두 끝남 4';
        first '한 사람씩 현장에 들어가기' then '모두 끝남 3';
        first '지원이 더 필요한가' if '지원이 더 필요한가: 끝남' then '모두 끝남 6';
        first '지원이 더 필요한가' if '지원이 더 필요한가: 계속' then '합류 3';   // 되돌아감
        first '현장 도착, 발굴과 응급 처치' then '처치 받음';
        first '처치 받음' then '모두 끝남 3';
        first '모두 끝남 3' then '위험 구역 안인가';
        first '위험 구역 안인가' if '위험 구역 안인가: 안' then '위험 구역 밖으로 옮기기';
        first '위험 구역 안인가' if '위험 구역 안인가: 밖' then '합류 5';
        first '위험 구역 밖으로 옮기기' then '합류 5';
        first '합류 5' then '모두 끝남 4';
        first '모두 끝남 4' then '남은 처치, 이송 준비';
        first '남은 처치, 이송 준비' then '상태와 처치 기록 전송';
        first '상태와 처치 기록 전송' then '모두 끝남 5';
        first '모두 끝남 5' then '도착 예상 시각 통보';
        first '도착 예상 시각 통보' then '인계 준비';
        first '인계 준비' then '조난자 이송';
        first '조난자 이송' then '환자 인계';
        first '환자 인계' then '인계 확인';
        first '인계 확인' then '종료 보고';
        first '종료 보고' then '종료 접수';
        first '종료 접수' then '모두 끝남 6';
        first '모두 끝남 6' then done;

        // ---- 항목 흐름 (OV-3) ----
        flow of E37
            from '안전 경로 산출, 전달'.outE37 to '위험 구역 입구까지 이동'.inE37;
        flow of E40
            from '현장 도착, 발굴과 응급 처치'.outE40 to '처치 받음'.inE40;
        flow of E41
            from '상태와 처치 기록 전송'.outE41 to '도착 예상 시각 통보'.inE41;
        flow of E07
            from '도착 예상 시각 통보'.outE07 to '인계 준비'.inE07;
        flow of E44
            from '환자 인계'.outE44 to '인계 확인'.inE44;
        flow of E08
            from '인계 확인'.outE08 to '종료 보고'.inE08;
        flow of E31
            from '종료 보고'.outE31 to '종료 접수'.inE31;
        flow of E21
            from '다음 기체 발진, 자리 인계'.outE21 to '다음 기체 자리 잡음, 앞 기체 회수'.inE21;
        flow of E58
            from '이송할 병원 문의'.outE58 to '받을 수 있는지 회신'.inE58;
        flow of E59
            from '받을 수 있는지 회신'.outE59 to '이송할 병원 확정, 알림'.inE59;
        flow of E60
            from '이송할 병원 확정, 알림'.outE60 to '이송할 병원 전파'.inE60;
        flow of E42
            from '이송할 병원 전파'.outE42 to '조난자 이송'.inE42;
        flow of E47
            from '이송할 병원 전파'.outE47 to '도착 예상 시각 통보'.inE47;
        flow of E61
            from '위치 자동 보고'.outE61 to '구조대 위치 확인'.inE61;
        flow of E37
            from '통과 확인 보내기'.outE37 to '구조대 접근'.inE37;
        flow of E42
            from '쉬던 조 출동 지시'.outE42 to '두 번째 들것 구조와 인계'.inE42;
    }
}
