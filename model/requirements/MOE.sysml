// 대표 척도 (AV-1, AV-2)
package MOE {
    private import ScalarValues::*;
    private import DoDAF_Meta::*;
    doc /* 한계값은 사용자가 주는 과락 기준, 목표값은 팀이 마진을 두고 정하는 값. 모두 팀 제안값이다. 값이 없는 척도는 팀 결정 대기다. 상하 관계는 trace/MOE_Derivation에 적는다. */

    requirement def '척도' {
        attribute '한계값' : Real;
        attribute '목표값' : Real;
        attribute '측정값' : Real;
        attribute '단위' : String;
    }
    requirement def '상한 척도' :> '척도' {
        doc /* 측정값이 한계값 이하여야 통과 */
        require constraint { '측정값' <= '한계값' }
    }
    requirement def '하한 척도' :> '척도' {
        doc /* 측정값이 한계값 이상이어야 통과 */
        require constraint { '측정값' >= '한계값' }
    }

    requirement <'L0'> '조난자 생존 구조율' : '척도' {
        doc /* 신고된 조난자 가운데 180분 안에 살아서 의료기관에 인계된 사람의 비율. 미하산 통보로 알게 된 사람도 센다. 대표 MoE. 한계값: 갈래별로 판정, 목표값: 갈래별로 판정 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'L1'> '고립자 생존 인계' : '상한 척도' {
        doc /* 고립자가 의료기관에 살아서 인계될 확률 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.9;
        :>> '목표값' = 0.95;
        :>> '단위' = "이상";
    }
    requirement <'L2.1'> '적시성' : '상한 척도' {
        doc /* 접수 뒤 180분 안에 의료기관에 넘긴다. 가중치 30 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.9689;
        :>> '목표값' = 0.9848;
        :>> '단위' = "이상";
    }
    requirement <'L2.5'> '2차 피해 방지' : '상한 척도' {
        doc /* 2차 눈사태, 추락, 낙하물로 조난자가 더 다치지 않는다. 가중치 20 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.9792;
        :>> '목표값' = 0.9898;
        :>> '단위' = "이상";
    }
    requirement <'L2.3'> '조난자 상태 유지' : '상한 척도' {
        doc /* 발견 때보다 저체온과 부상이 나빠지지 않고, 확인 뒤 15분 안에 구호 물품이 닿는다. 가중치 30 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.9689;
        :>> '목표값' = 0.9848;
        :>> '단위' = "이상";
    }
    requirement <'L2.6'> '지원 지속성' : '상한 척도' {
        doc /* 위치 추적, 통신 중계, 사면 감시가 60초보다 길게 끊기지 않고 최소 지원 편성(3기)을 유지한다. 가중치 20 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.9792;
        :>> '목표값' = 0.9898;
        :>> '단위' = "이상";
    }
    requirement <'MoE-1'> '기한 안 인계' : '상한 척도' {
        doc /* 접수부터 180분 안에 고립자를 인계한 비율 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.9;
        :>> '목표값' = 0.95;
        :>> '단위' = "이상";
    }
    requirement <'MoE-2'> '대상 안전' : '상한 척도' {
        doc /* 접수부터 인계까지 추가 피해 없이 인계한 비율 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.9;
        :>> '목표값' = 0.95;
        :>> '단위' = "이상";
    }
    requirement <'MoE-4'> '생존성과 회복력' : '상한 척도' {
        doc /* 드론 1기 손실, 통신 두절 10분이 있어도 인계한 비율 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.9;
        :>> '목표값' = 0.95;
        :>> '단위' = "이상";
    }
    requirement <'MoE-5'> '구조 인력 위험' : '상한 척도' {
        doc /* 위험 사면 무단 진입, 경보 없는 2차 눈사태, 드론이 남은 구역으로 들어온 구조 헬기의 건수 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.0;
        :>> '목표값' = 0.0;
        :>> '단위' = "건";
    }
    requirement <'MoE-6'> '처치 도달' : '척도' {
        doc /* 구호 물품, 구조대 처치, 의료기관까지 시간과 인계 기록. 한계값: 팀 결정, 목표값: 기록 100%. 인계 기록은 다섯 항목을 모두 채운다 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'MoE-7'> '지휘 부담과 신뢰' : '척도' {
        doc /* 작업 부하, 판단 요청 수, 권고 수용의 적절성. 한계값: 미정, 목표값: 미정 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'MoE-8'> '매몰자 위치 확정 시간' : '상한 척도' {
        doc /* 접수부터 매몰 위치 표시까지 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 18.0;
        :>> '목표값' = 10.0;
        :>> '단위' = "분";
    }
    requirement <'MoE-9'> '매몰자 생존 구출' : '척도' {
        doc /* 매몰자를 살아 있는 상태로 파낸 비율. 한계값: 팀 결정, 목표값: 팀 결정 */
        @Basis { kind = BasisKind::tbd; }
    }
    requirement <'MoE-10'> '사람 판단 준수' : '상한 척도' {
        doc /* 사람이 정할 일을 시스템이 혼자 정한 건수. 확인 안 된 명령을 실행한 건수(L05-1)도 함께 본다 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.0;
        :>> '목표값' = 0.0;
        :>> '단위' = "건";
    }
}
