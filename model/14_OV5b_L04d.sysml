// L04d 호위와 인계
package OV5b_L04d {
    private import ScalarValues::*;
    private import OV1_Context::*;

    action def 'L04d 호위와 인계' {
        doc /* 03:45~05:50. 호위 한 주기를 집결지에 닿을 때까지 되풀이하고, 피할 수 없는 위협이면 L04c를 수행한다. */

        attribute '집결지 도착 여부' : Boolean { doc /* 주기마다 판정 */ }
        attribute '경로 위협 접근' : Boolean { doc /* 참이면 L04c 수행 */ }

        action '이동 경로 확인' {   // 활동 6, 수행: 임무 지휘관
            out item outE21 : E21;
        }
        action '호위 대형 편성' {   // 활동 8, 수행: 소형 드론
            in item inE21 : E21;
        }
        merge '호위 반복';
        fork '호위 주기 시작';
        action '남은 에너지 예측, 교대 계획' {   // 활동 8, 수행: 소형 드론
        }
        action '다음 기체 정위치 뒤 앞 기체 귀환' {   // 활동 8, 수행: 소형 드론
            out item outE22 : E22;
        }
        action '앞 기체 회수와 충전' {   // 활동 8, 수행: 공중 모선
            in item inE22 : E22;
        }
        action '앞길 정찰' {   // 활동 8, 수행: 정찰 임무 시스템
        }
        action '경로와 도착 시각 재예측' {   // 활동 8, 수행: 정찰 임무 시스템
            out item outE22 : E22;
        }
        action '경로 확인' {   // 활동 8, 수행: 임무 지휘관
            in item inE22 : E22;
        }
        action '도착 예상 시각 통보' {   // 활동 8, 수행: 운용인원과 통제장비
            out item outE07 : E07;
        }
        action '수용 준비' {   // 활동 8, 수행: 인계 수용 부대
            in item inE07 : E07;
        }
        action '후방 경계' {   // 활동 8, 수행: 공격 임무 시스템
        }
        action '방향과 속도 안내' {   // 활동 8, 수행: 보급 임무 시스템
            out item outE14 : E14;
        }
        action '안내를 따라 도보 이동' {   // 활동 8, 수행: 고립 대상
            in item inE14 : E14;
        }
        action '위성항법 없이 영상과 지형으로 위치 유지' {   // 활동 8, 수행: 소형 드론
            in item inE11 : E11;
            in item inE09 : E09;
        }
        action '고도를 낮추고 간격 좁힘' {   // 활동 8, 수행: 소형 드론
            in item inE10 : E10;
        }
        join '호위 주기 종료';
        decide '호위 상태';
        action '경로 위협 대응' : OV5b_L04c::'L04c 경로 위협 대응';   // 활동 9~12
        action '집결지 도착' {   // 활동 13, 수행: 고립 대상
            out item outE16 : E16;
        }
        action '신원 확인, 의무병 처치 시작' {   // 활동 13, 수행: 인계 수용 부대
            in item inE16 : E16;
            out item outE08 : E08;
        }
        action '인계 확인과 임무 종료 판단' {   // 활동 14, 수행: 임무 지휘관
            in item inE08 : E08;
        }
        action '결과와 교전 기록 보고' {   // 활동 14, 수행: 임무 지휘관
            out item outE02 : E02;
        }

        // 제어 흐름
        first start then '이동 경로 확인';
        first '이동 경로 확인' then '호위 대형 편성';
        first '호위 대형 편성' then '호위 반복';
        first '호위 반복' then '호위 주기 시작';
        first '호위 주기 시작' then '남은 에너지 예측, 교대 계획';
        first '남은 에너지 예측, 교대 계획' then '다음 기체 정위치 뒤 앞 기체 귀환';
        first '다음 기체 정위치 뒤 앞 기체 귀환' then '앞 기체 회수와 충전';
        first '앞 기체 회수와 충전' then '호위 주기 종료';
        first '호위 주기 시작' then '앞길 정찰';
        first '앞길 정찰' then '경로와 도착 시각 재예측';
        first '경로와 도착 시각 재예측' then '경로 확인';
        first '경로 확인' then '도착 예상 시각 통보';
        first '도착 예상 시각 통보' then '수용 준비';
        first '수용 준비' then '호위 주기 종료';
        first '호위 주기 시작' then '후방 경계';
        first '후방 경계' then '호위 주기 종료';
        first '호위 주기 시작' then '방향과 속도 안내';
        first '방향과 속도 안내' then '안내를 따라 도보 이동';
        first '안내를 따라 도보 이동' then '호위 주기 종료';
        first '호위 주기 시작' then '위성항법 없이 영상과 지형으로 위치 유지';
        first '위성항법 없이 영상과 지형으로 위치 유지' then '고도를 낮추고 간격 좁힘';
        first '고도를 낮추고 간격 좁힘' then '호위 주기 종료';
        first '호위 주기 종료' then '호위 상태';
        first '호위 상태' if '집결지 도착 여부' then '집결지 도착';
        first '호위 상태' if not '집결지 도착 여부' and '경로 위협 접근' then '경로 위협 대응';
        first '호위 상태' if not '집결지 도착 여부' and not '경로 위협 접근' then '호위 반복';
        first '경로 위협 대응' then '호위 반복';
        first '집결지 도착' then '신원 확인, 의무병 처치 시작';
        first '신원 확인, 의무병 처치 시작' then '인계 확인과 임무 종료 판단';
        first '인계 확인과 임무 종료 판단' then '결과와 교전 기록 보고';
        first '결과와 교전 기록 보고' then done;

        // 항목 흐름 (OV-3 교환 번호)
        flow from '이동 경로 확인'.outE21 to '호위 대형 편성'.inE21;   // 중계: E04
        flow from '방향과 속도 안내'.outE14 to '안내를 따라 도보 이동'.inE14;
        flow from '다음 기체 정위치 뒤 앞 기체 귀환'.outE22 to '앞 기체 회수와 충전'.inE22;
        flow from '경로와 도착 시각 재예측'.outE22 to '경로 확인'.inE22;   // 중계: E05
        flow from '도착 예상 시각 통보'.outE07 to '수용 준비'.inE07;
        flow from '집결지 도착'.outE16 to '신원 확인, 의무병 처치 시작'.inE16;
        flow from '신원 확인, 의무병 처치 시작'.outE08 to '인계 확인과 임무 종료 판단'.inE08;
    }
}
