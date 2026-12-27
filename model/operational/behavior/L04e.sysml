// L04e 2차 눈사태 감시와 대피 (OV-5a, OV-5b)
package OA_L04e {
    private import ScalarValues::*;
    private import OA_Exchange::*;

    action def 'L04e 2차 눈사태 감시와 대피' {
        doc /* 사람이 위험 구역에 있는 동안 되풀이한다. L04d 안에서 호출한다. 경보는 사람 승인 없이 먼저 나가고, 다시 들어가는 것은 사람이 정한다 (R19). 징후 단계이면 걷지 못하는 조난자와 함께 피하고, 눈이 이미 쏟아지면 대원부터 피한다 (R43). */

        // ---- 분기 조건. 한 분기에서는 하나만 참이다 ----
        attribute '위험 징후가 있나: 없음' : Boolean;
        attribute '위험 징후가 있나: 징후 있음' : Boolean;
        attribute '다시 들어가나: 재개' : Boolean;
        attribute '다시 들어가나: 중단' : Boolean;
        attribute '어떻게 피하나: 쏟아짐' : Boolean;
        attribute '어떻게 피하나: 징후, 들것' : Boolean;
        attribute '어떻게 피하나: 징후' : Boolean;

        // ---- 활동. 수행 주체는 trace/OA_Allocation에 적는다 ----
        action '사면 영상과 변위 관측';   // M4e-01
        action '관측 기록';   // M4e-02
        action '대피 경보 발령' {   // M4e-03
            out item outE38 : E38;
        }
        action '구조대 대피, 인원 확인' {   // M4e-04
            in item inE38 : E38;
            out item outE43 : E43;
        }
        action '조난자 대피 안내' {   // M4e-05
            out item outE14 : E14;
        }
        action '경보 원인과 사면 상태 정리' {   // M4e-06
            out item outE46 : E46;
        }
        action '재진입 판단' {   // M4e-07
            in item inE43 : E43;
            in item inE46 : E46;
            out item outE42 : E42;
        }
        action '구조 작업 재개';   // M4e-08
        action '안전 지점 대기';   // M4e-09
        action '재개 지시 접수' {   // M4e-10
            in item inE42 : E42;
        }
        action '경보 확인 응답' {   // M4e-11
            in item inE38 : E38;
            out item outE61 : E61;
        }
        action '응답 없는 대원 확인' {   // M4e-12
            in item inE61 : E61;
        }
        action '불빛 따라 대피' {   // M4e-13
            in item inE14 : E14;
        }
        action '들것과 함께 대피' {   // M4e-14
            in item inE38 : E38;
        }
        action '대원부터 피하기' {   // M4e-15
            in item inE38 : E38;
        }
        action '남은 조난자 위치 잡아 두기';   // M4e-16

        // ---- 분기, 합류, 병행 ----
        decide '위험 징후가 있나';
        fork '나란히 시작 1';
        decide '어떻게 피하나';
        merge '합류 1';
        join '모두 끝남 1';
        decide '다시 들어가나';

        // ---- 제어 흐름 ----
        first start then '사면 영상과 변위 관측';
        first '사면 영상과 변위 관측' then '위험 징후가 있나';
        first '위험 징후가 있나' if '위험 징후가 있나: 없음' then '관측 기록';
        first '위험 징후가 있나' if '위험 징후가 있나: 징후 있음' then '대피 경보 발령';
        first '관측 기록' then done;
        first '대피 경보 발령' then '나란히 시작 1';
        first '나란히 시작 1' then '경보 원인과 사면 상태 정리';
        first '나란히 시작 1' then '조난자 대피 안내';
        first '나란히 시작 1' then '어떻게 피하나';
        first '나란히 시작 1' then '경보 확인 응답';
        first '경보 원인과 사면 상태 정리' then '모두 끝남 1';
        first '조난자 대피 안내' then '불빛 따라 대피';
        first '경보 확인 응답' then '응답 없는 대원 확인';
        first '어떻게 피하나' if '어떻게 피하나: 징후' then '합류 1';
        first '어떻게 피하나' if '어떻게 피하나: 쏟아짐' then '대원부터 피하기';
        first '어떻게 피하나' if '어떻게 피하나: 징후, 들것' then '들것과 함께 대피';
        first '응답 없는 대원 확인' then '모두 끝남 1';
        first '불빛 따라 대피' then '모두 끝남 1';
        first '대원부터 피하기' then '남은 조난자 위치 잡아 두기';
        first '남은 조난자 위치 잡아 두기' then '합류 1';
        first '들것과 함께 대피' then '합류 1';
        first '합류 1' then '구조대 대피, 인원 확인';
        first '구조대 대피, 인원 확인' then '모두 끝남 1';
        first '모두 끝남 1' then '재진입 판단';
        first '재진입 판단' then '재개 지시 접수';
        first '재개 지시 접수' then '다시 들어가나';
        first '다시 들어가나' if '다시 들어가나: 재개' then '구조 작업 재개';
        first '다시 들어가나' if '다시 들어가나: 중단' then '안전 지점 대기';
        first '구조 작업 재개' then done;
        first '안전 지점 대기' then done;

        // ---- 항목 흐름 (OV-3) ----
        flow of E38
            from '대피 경보 발령'.outE38 to '구조대 대피, 인원 확인'.inE38;
        flow of E38
            from '대피 경보 발령'.outE38 to '경보 확인 응답'.inE38;
        flow of E38
            from '대피 경보 발령'.outE38 to '들것과 함께 대피'.inE38;
        flow of E38
            from '대피 경보 발령'.outE38 to '대원부터 피하기'.inE38;
        flow of E43
            from '구조대 대피, 인원 확인'.outE43 to '재진입 판단'.inE43;
        flow of E14
            from '조난자 대피 안내'.outE14 to '불빛 따라 대피'.inE14;
        flow of E46
            from '경보 원인과 사면 상태 정리'.outE46 to '재진입 판단'.inE46;
        flow of E42
            from '재진입 판단'.outE42 to '재개 지시 접수'.inE42;
        flow of E61
            from '경보 확인 응답'.outE61 to '응답 없는 대원 확인'.inE61;
    }
}
