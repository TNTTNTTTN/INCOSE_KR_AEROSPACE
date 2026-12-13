// OV-5b 임무 전체 흐름과 수행 배정
package OV5b_Mission {
    private import OV1_Context::*;

    action def '고립 인원 구출 임무' {
        doc /* L01~L06 연결. L05 감시는 순서 없이 임무와 함께 돈다. L04c는 L04d 안에서 호출한다. */

        action '접수와 출동' : OV5b_L01_L02::'L01-L02 접수와 출동';
        action '탐색과 확인' : OV5b_L03_L04a::'L03-L04a 탐색과 확인';
        action '접촉과 지원' : OV5b_L04b::'L04b 접촉과 지원';
        action '호위와 인계' : OV5b_L04d::'L04d 호위와 인계';
        action '운용 한계 감시' : OV5b_L05::'L05 운용 한계 경고와 최소위험기동';
        action '복귀와 재출동' : OV5b_L06::'L06 복귀와 재출동 준비';

        decide '투입했나';
        decide '찾았나';
        decide '걸을 수 있나';

        first start then '접수와 출동';
        first '접수와 출동' then '투입했나';
        first '투입했나' if '접수와 출동'.'투입 여부' then '탐색과 확인';
        first '투입했나' if not '접수와 출동'.'투입 여부' then done;
        first '탐색과 확인' then '찾았나';
        first '찾았나' if '탐색과 확인'.'시간 안 발견' then '접촉과 지원';
        first '찾았나' if not '탐색과 확인'.'시간 안 발견' then '복귀 합류';
        first '접촉과 지원' then '걸을 수 있나';
        first '걸을 수 있나' if '접촉과 지원'.'도보 이동' then '호위와 인계';
        first '걸을 수 있나' if not '접촉과 지원'.'도보 이동' then '복귀 합류';
        merge '복귀 합류';
        first '호위와 인계' then '복귀 합류';
        first '복귀 합류' then '복귀와 재출동';
        first '복귀와 재출동' then done;
    }

    // ---- 수행 배정 (수영레인) ----
    part '구출 운용 배정' {
        part ctx : '구출 운용';
        action mission : '고립 인원 구출 임무';

        // L01-L02 접수와 출동
        allocate mission.'접수와 출동'.'작전 명령과 교전 규칙 하달' to ctx.'상급 지휘통제소';
        allocate mission.'접수와 출동'.'분대장 고립 보고' to ctx.'상황 인식';
        allocate mission.'접수와 출동'.'고립 보고 접수, 명령과 규칙 확인' to ctx.'임무 지휘관';
        allocate mission.'접수와 출동'.'투입 결정, 탐색 구역과 집결지 지정' to ctx.'임무 지휘관';
        allocate mission.'접수와 출동'.'임무 계획' to ctx.'운용인원과 통제장비';
        allocate mission.'접수와 출동'.'비행 허가' to ctx.'군 공역 통제 기관';
        allocate mission.'접수와 출동'.'공역 승인 확인' to ctx.'운용인원과 통제장비';
        allocate mission.'접수와 출동'.'임무 명령 송신' to ctx.'운용인원과 통제장비';
        allocate mission.'접수와 출동'.'임무 시스템 장착' to ctx.'모선 기지';
        allocate mission.'접수와 출동'.'장착 상태 확인 뒤 모선에 탑재' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'접수와 출동'.'명령 수신, 대공 감시 범위 밖으로 이동' to ctx.'공중 모선';
        allocate mission.'접수와 출동'.'임무 분배, 소형 드론 발진' to ctx.'공중 모선';
        allocate mission.'접수와 출동'.'발진, 탐색 구역으로 이동' to ctx.'다목적 드론 시스템'.'소형 드론';
        // L03-L04a 탐색과 확인
        allocate mission.'탐색과 확인'.'탐색 구역 도착, 위치 유지' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'탐색과 확인'.'구역을 나눠 탐색' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'탐색과 확인'.'열 신호 탐지, 확신 정도 판단' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'탐색과 확인'.'영상으로 확인, 미끼 제외' to ctx.'임무 지휘관';
        allocate mission.'탐색과 확인'.'탐색 이어감' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'탐색과 확인'.'탐색 종료, 구역 감시 인계' to ctx.'임무 지휘관';
        allocate mission.'탐색과 확인'.'병사 발견, 아군 식별 신호' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'탐색과 확인'.'약속된 응답 신호' to ctx.'고립 대상';
        allocate mission.'탐색과 확인'.'응답 확인, 위치와 영상 송신' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        // L04b 접촉과 지원
        allocate mission.'접촉과 지원'.'영상으로 병사 최종 확인' to ctx.'임무 지휘관';
        allocate mission.'접촉과 지원'.'보급 지시' to ctx.'임무 지휘관';
        allocate mission.'접촉과 지원'.'보급 임무 시스템 발진' to ctx.'공중 모선';
        allocate mission.'접촉과 지원'.'구호 물품 전달' to ctx.'다목적 드론 시스템'.'보급 임무 시스템';
        allocate mission.'접촉과 지원'.'물품 수령' to ctx.'고립 대상';
        allocate mission.'접촉과 지원'.'상태 질문, 부상 관찰' to ctx.'다목적 드론 시스템'.'보급 임무 시스템';
        allocate mission.'접촉과 지원'.'상태 응답' to ctx.'고립 대상';
        allocate mission.'접촉과 지원'.'보행 가능 추정' to ctx.'다목적 드론 시스템'.'보급 임무 시스템';
        allocate mission.'접촉과 지원'.'지원 방식 결정' to ctx.'임무 지휘관';
        allocate mission.'접촉과 지원'.'이동 경로 선정' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'접촉과 지원'.'구출 인원 파견 결정' to ctx.'임무 지휘관';
        allocate mission.'접촉과 지원'.'병사 위치를 수용 부대에 넘김' to ctx.'운용인원과 통제장비';
        allocate mission.'접촉과 지원'.'구출 인원 출동' to ctx.'인계 수용 부대';
        allocate mission.'접촉과 지원'.'추가 전달, 교대로 머물며 감시' to ctx.'다목적 드론 시스템'.'보급 임무 시스템';
        // L04c 경로 위협 대응
        allocate mission.'호위와 인계'.'경로 위협 대응'.'앞길 순찰조 탐지' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'회피 가능성 판단' to ctx.'다목적 드론 시스템'.'공격 임무 시스템';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'우회 경로 재계획' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'교전 승인 요청 작성' to ctx.'다목적 드론 시스템'.'공격 임무 시스템';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'교전 규칙 확인, 승인 판단' to ctx.'임무 지휘관';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'정해진 시간까지 응답 대기' to ctx.'다목적 드론 시스템'.'공격 임무 시스템';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'순찰조 접근 저지' to ctx.'다목적 드론 시스템'.'공격 임무 시스템';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'결과 보고' to ctx.'다목적 드론 시스템'.'공격 임무 시스템';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'은신 지점 안내' to ctx.'다목적 드론 시스템'.'보급 임무 시스템';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'은신 대기' to ctx.'고립 대상';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'순찰조 통과 감시, 우회 판단' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'호위와 인계'.'경로 위협 대응'.'교전 기록 작성' to ctx.'운용인원과 통제장비';
        // L04d 호위와 인계
        allocate mission.'호위와 인계'.'이동 경로 확인' to ctx.'임무 지휘관';
        allocate mission.'호위와 인계'.'호위 대형 편성' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'호위와 인계'.'남은 에너지 예측, 교대 계획' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'호위와 인계'.'다음 기체 정위치 뒤 앞 기체 귀환' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'호위와 인계'.'앞 기체 회수와 충전' to ctx.'공중 모선';
        allocate mission.'호위와 인계'.'앞길 정찰' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'호위와 인계'.'경로와 도착 시각 재예측' to ctx.'다목적 드론 시스템'.'정찰 임무 시스템';
        allocate mission.'호위와 인계'.'경로 확인' to ctx.'임무 지휘관';
        allocate mission.'호위와 인계'.'도착 예상 시각 통보' to ctx.'운용인원과 통제장비';
        allocate mission.'호위와 인계'.'수용 준비' to ctx.'인계 수용 부대';
        allocate mission.'호위와 인계'.'후방 경계' to ctx.'다목적 드론 시스템'.'공격 임무 시스템';
        allocate mission.'호위와 인계'.'방향과 속도 안내' to ctx.'다목적 드론 시스템'.'보급 임무 시스템';
        allocate mission.'호위와 인계'.'안내를 따라 도보 이동' to ctx.'고립 대상';
        allocate mission.'호위와 인계'.'위성항법 없이 영상과 지형으로 위치 유지' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'호위와 인계'.'고도를 낮추고 간격 좁힘' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'호위와 인계'.'집결지 도착' to ctx.'고립 대상';
        allocate mission.'호위와 인계'.'신원 확인, 의무병 처치 시작' to ctx.'인계 수용 부대';
        allocate mission.'호위와 인계'.'인계 확인과 임무 종료 판단' to ctx.'임무 지휘관';
        allocate mission.'호위와 인계'.'결과와 교전 기록 보고' to ctx.'임무 지휘관';
        // L05 운용 한계 경고와 최소위험기동
        allocate mission.'운용 한계 감시'.'운용 조건 감시' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'운용 한계 감시'.'한계 접근 판단' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'운용 한계 감시'.'경고 검토, 대응 지시' to ctx.'운용인원과 통제장비';
        allocate mission.'운용 한계 감시'.'정해진 시간까지 대응 지시 대기' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'운용 한계 감시'.'지시 이행' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'운용 한계 감시'.'병사에게 은신 대기 안내' to ctx.'다목적 드론 시스템'.'보급 임무 시스템';
        allocate mission.'운용 한계 감시'.'은신 대기' to ctx.'고립 대상';
        allocate mission.'운용 한계 감시'.'최소위험기동' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'운용 한계 감시'.'통신 복구 뒤 마지막 병사 위치와 상태 송신' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'운용 한계 감시'.'위치와 상태 수신' to ctx.'운용인원과 통제장비';
        // L06 복귀와 재출동 준비
        allocate mission.'복귀와 재출동'.'복귀 명령' to ctx.'운용인원과 통제장비';
        allocate mission.'복귀와 재출동'.'복귀 명령 전달' to ctx.'공중 모선';
        allocate mission.'복귀와 재출동'.'모선으로 복귀' to ctx.'다목적 드론 시스템'.'소형 드론';
        allocate mission.'복귀와 재출동'.'소형 드론 회수' to ctx.'공중 모선';
        allocate mission.'복귀와 재출동'.'모선 기지로 돌아가 착륙' to ctx.'공중 모선';
        allocate mission.'복귀와 재출동'.'모선 회수와 재급유' to ctx.'모선 기지';
        allocate mission.'복귀와 재출동'.'충전, 재적재, 공격 임무 시스템 안전 점검' to ctx.'모선 기지';
        allocate mission.'복귀와 재출동'.'기체와 임무 시스템 점검, 정비' to ctx.'교육과 정비';
        allocate mission.'복귀와 재출동'.'정비 결과 반영, 재출동 준비' to ctx.'모선 기지';
        allocate mission.'복귀와 재출동'.'출동 대기 상태 보고' to ctx.'공중 모선';
        allocate mission.'복귀와 재출동'.'출동 가능 확인' to ctx.'운용인원과 통제장비';
        allocate mission.'복귀와 재출동'.'운용인원 교육' to ctx.'교육과 정비';
        allocate mission.'복귀와 재출동'.'교육 반영' to ctx.'운용인원과 통제장비';
        allocate mission.'복귀와 재출동'.'임무 기록으로 모델 개선과 검증' to ctx.'데이터와 모델 관리';
        allocate mission.'복귀와 재출동'.'기존 모델 유지' to ctx.'데이터와 모델 관리';
        allocate mission.'복귀와 재출동'.'검증한 모델 넘김' to ctx.'데이터와 모델 관리';
        allocate mission.'복귀와 재출동'.'다음 출동 전 모델 탑재' to ctx.'모선 기지';
    }
}
