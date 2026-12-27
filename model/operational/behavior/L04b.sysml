// L04b 접촉과 지원 (OV-5a, OV-5b)
package OA_L04b {
    private import ScalarValues::*;
    private import OA_Exchange::*;

    action def 'L04b 접촉과 지원' {
        doc /* 접수 20분~40분. 구조대가 닿기 전에 보온 물품을 전하고 상태를 물어 이동 방식을 정한다. */

        // ---- 분기 조건. 한 분기에서는 하나만 참이다 ----
        attribute '스스로 걸을 수 있나: 걸을 수 있음' : Boolean;
        attribute '스스로 걸을 수 있나: 못 걸음' : Boolean;
        attribute '말로 묻고 답할 수 있나: 가능' : Boolean;
        attribute '말로 묻고 답할 수 있나: 불가능' : Boolean;

        // ---- 활동. 수행 주체는 trace/OA_Allocation에 적는다 ----
        action '지원 지시' {   // M4b-01
            out item outE47 : E47;
        }
        action '지원 명령 송신' {   // M4b-02
            in item inE47 : E47;
            out item outE33 : E33;
        }
        action '지원 임무 시스템 발진' {   // M4b-03
            in item inE33 : E33;
            out item outE21 : E21;
        }
        action '현장 도착, 투하 지점 확인' {   // M4b-04
            in item inE21 : E21;
        }
        action '구호 물품 전달, 음성 연결' {   // M4b-05
            out item outE14 : E14;
        }
        action '물품 수령, 보온' {   // M4b-06
            in item inE14 : E14;
        }
        action '부상과 보행 상태 응답' {   // M4b-07
            out item outE45 : E45;
        }
        action '상태 추정, 근거 정리' {   // M4b-08
            in item inE45 : E45;
        }
        action '상태 보고 송신' {   // M4b-09
            out item outE22 : E22;
        }
        action '상태 보고 중계' {   // M4b-10
            in item inE22 : E22;
            out item outE34 : E34;
        }
        action '이동 방식 판단 요청' {   // M4b-11
            in item inE34 : E34;
            out item outE46 : E46;
        }
        action '이동 방식 결정' {   // M4b-12
            in item inE46 : E46;
        }
        action '가까운 안전 지점으로 안내';   // M4b-13
        action '제자리 보온 대기 안내';   // M4b-14
        action '조난자 곁에서 위치 알림과 조명 유지';   // M4b-15
        action '그림과 불빛으로 묻기' {   // M4b-16
            out item outE14 : E14;
        }
        action '팔 신호나 카드로 답하기' {   // M4b-17
            in item inE14 : E14;
            out item outE45 : E45;
        }
        action '답 읽기, 다시 묻기' {   // M4b-18
            in item inE45 : E45;
        }

        // ---- 분기, 합류, 병행 ----
        decide '말로 묻고 답할 수 있나';
        merge '합류 1';
        decide '스스로 걸을 수 있나';
        merge '합류 2';

        // ---- 제어 흐름 ----
        first start then '지원 지시';
        first '지원 지시' then '지원 명령 송신';
        first '지원 명령 송신' then '지원 임무 시스템 발진';
        first '지원 임무 시스템 발진' then '현장 도착, 투하 지점 확인';
        first '현장 도착, 투하 지점 확인' then '구호 물품 전달, 음성 연결';
        first '구호 물품 전달, 음성 연결' then '물품 수령, 보온';
        first '물품 수령, 보온' then '말로 묻고 답할 수 있나';
        first '말로 묻고 답할 수 있나' if '말로 묻고 답할 수 있나: 불가능' then '그림과 불빛으로 묻기';
        first '말로 묻고 답할 수 있나' if '말로 묻고 답할 수 있나: 가능' then '부상과 보행 상태 응답';
        first '그림과 불빛으로 묻기' then '팔 신호나 카드로 답하기';
        first '부상과 보행 상태 응답' then '합류 1';
        first '팔 신호나 카드로 답하기' then '답 읽기, 다시 묻기';
        first '답 읽기, 다시 묻기' then '합류 1';
        first '합류 1' then '상태 추정, 근거 정리';
        first '상태 추정, 근거 정리' then '상태 보고 송신';
        first '상태 보고 송신' then '상태 보고 중계';
        first '상태 보고 중계' then '이동 방식 판단 요청';
        first '이동 방식 판단 요청' then '이동 방식 결정';
        first '이동 방식 결정' then '스스로 걸을 수 있나';
        first '스스로 걸을 수 있나' if '스스로 걸을 수 있나: 걸을 수 있음' then '가까운 안전 지점으로 안내';
        first '스스로 걸을 수 있나' if '스스로 걸을 수 있나: 못 걸음' then '제자리 보온 대기 안내';
        first '가까운 안전 지점으로 안내' then '합류 2';
        first '제자리 보온 대기 안내' then '합류 2';
        first '합류 2' then '조난자 곁에서 위치 알림과 조명 유지';
        first '조난자 곁에서 위치 알림과 조명 유지' then done;

        // ---- 항목 흐름 (OV-3) ----
        flow of E47
            from '지원 지시'.outE47 to '지원 명령 송신'.inE47;
        flow of E33
            from '지원 명령 송신'.outE33 to '지원 임무 시스템 발진'.inE33;
        flow of E21
            from '지원 임무 시스템 발진'.outE21 to '현장 도착, 투하 지점 확인'.inE21;
        flow of E14
            from '구호 물품 전달, 음성 연결'.outE14 to '물품 수령, 보온'.inE14;
        flow of E45
            from '부상과 보행 상태 응답'.outE45 to '상태 추정, 근거 정리'.inE45;
        flow of E22
            from '상태 보고 송신'.outE22 to '상태 보고 중계'.inE22;
        flow of E34
            from '상태 보고 중계'.outE34 to '이동 방식 판단 요청'.inE34;
        flow of E46
            from '이동 방식 판단 요청'.outE46 to '이동 방식 결정'.inE46;
        flow of E14
            from '그림과 불빛으로 묻기'.outE14 to '팔 신호나 카드로 답하기'.inE14;
        flow of E45
            from '팔 신호나 카드로 답하기'.outE45 to '답 읽기, 다시 묻기'.inE45;
    }
}
