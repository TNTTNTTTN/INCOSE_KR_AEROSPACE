// AV-1 개요와 운용 조건
package AV1_Overview {
    private import ScalarValues::*;
    private import Common::*;
    private import OV1_Context::*;

    doc /*
     * 명칭: 다목적 드론 시스템 아키텍처. 2035년 목표(To-Be) 레퍼런스 아키텍처.
     * 목적: 적 지역에 고립된 부상 병사를 찾아 확인하고 아군 집결지까지 호위해 06:30 전에 인계하는
     *       운용 개념에서 설계 기준을 끌어낸다.
     * 범위: SoI = 소형 드론 + 정찰, 보급, 공격 임무 시스템. 통제센터, 통신중계, 공중 모선은 경계 밖.
     * 분해: 서브시스템 수준까지. 고충실도 해석 없음.
     * 가정: 군 공역 통제 안 비가시권 운용, 교전은 사람이 승인, 드론은 사람을 옮기지 않음,
     *       임무 중 모델 변경 없음.
     * 공개 범위(제안): 개념 수준의 가상 체계이며 실제 무기체계 사업, 작전 정보, 소속 기관 정보는 담지 않는다.
     * 주의: AV-1 원문 v0.3은 이전 경계와 명칭을 담고 있어, 이 패키지는 이후 결정을 반영했다.
     */

    part def '운용 장소 그룹';
    part '그룹 A 공칭' : '운용 장소 그룹' { doc /* 아군 지역. 통신과 위성항법 안정 */ }
    part '그룹 B 복합' : '운용 장소 그룹' { doc /* 야간 산악, 적 순찰과 초소, 미끼와 위장. MoE 측정 기준 조건 */ }

    part def '극한 운용 조건' :> '운용 장소 그룹' {
        doc /* 한계값이 아니라 운용 조건이다. 이 범위 전체에서 MOE 한계값 이상이 나와야 한다 (2026-12-06 결정 2). */
        attribute '평균풍속상한_mps' : Real;
        attribute '순간풍속상한_mps' : Real;
        attribute '강우강도상한_mmph' : Real;
        attribute '기온하한_degC' : Real;
        attribute '기온상한_degC' : Real;
        attribute '시정하한_km' : Real;
        attribute '위성항법교란구간_pct' : Real;
        attribute '통신교란구간_pct' : Real;
        attribute '교란구간링크단절배수' : Real;
        attribute '데이터링크연속두절상한_min' : Real;
        attribute '순찰조조우횟수_회' : Real;
        attribute '순찰조접근속도_mps' : Real;
        attribute '교전필요조우비율_pct' : Real;
        attribute '탐색구역초소수_개' : Integer;
        attribute '병사보행속도하한_kmph' : Real;
        attribute '인계지점거리_km' : Real;
        attribute '탐색구역면적_km2' : Real;
        attribute '허용기체손실_기' : Integer;
        attribute '야간' : Boolean;
    }

    part '그룹 C 극한' : '극한 운용 조건' {
        doc /*
         * 2026-12-18 갱신: mission-engineering 도구(dawun 브랜치, missions/ipr/conditions.json)의 최악값(worst)으로 전면 수정.
         * 도구에 없는 순간풍속, 기온 상한, 허용 기체 손실, 야간은 이전 제안값을 유지한다.
         * 위성항법은 연속 두절 시간 대신 교란 구간 비율(100% = 임무 전 구간)로 바꿨다.
         */
        @Basis { kind = BasisKind::proposed; }
        :>> '평균풍속상한_mps' = 13.0;
        :>> '순간풍속상한_mps' = 15.0;
        :>> '강우강도상한_mmph' = 30.0;
        :>> '기온하한_degC' = -10.0;
        :>> '기온상한_degC' = 40.0;
        :>> '시정하한_km' = 0.5;
        :>> '위성항법교란구간_pct' = 100.0;
        :>> '통신교란구간_pct' = 60.0;
        :>> '교란구간링크단절배수' = 10.0;
        :>> '데이터링크연속두절상한_min' = 30.0;
        :>> '순찰조조우횟수_회' = 4.0;
        :>> '순찰조접근속도_mps' = 1.6;
        :>> '교전필요조우비율_pct' = 80.0;
        :>> '탐색구역초소수_개' = 3;
        :>> '병사보행속도하한_kmph' = 1.2;
        :>> '인계지점거리_km' = 5.0;
        :>> '탐색구역면적_km2' = 4.0;
        :>> '허용기체손실_기' = 1;
        :>> '야간' = true;
    }

    // ---- 이해관계자 관심사 ----
    concern def '기한 안 구출' { stakeholder s : '임무 지휘관'; }
    concern def '추가 피해 없음' { stakeholder s : '고립 대상'; }
    concern def '교전 통제와 책임' { stakeholder s : '상급 지휘통제소'; }
    concern def '기체 보존' { stakeholder s : '모선 기지'; }
    concern def '아군 위험 최소화' { stakeholder s : '인계 수용 부대'; }
    concern def '처치 도달' { stakeholder s : '인계 수용 부대'; }
    concern def '지휘 부담' { stakeholder s : '운용인원과 통제장비'; }
}
