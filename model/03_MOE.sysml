// MOE 레벨 트리(박승훈)와 문헌 MoE(김다운) 보완
package MOE_Baseline {
    private import ScalarValues::*;
    private import Common::*;
    private import OV1_Context::*;

    doc /*
     * 2026-12-06 회의 결정 4: 박승훈의 L1~L4 레벨 트리를 기준으로 김다운의 문헌 기반 MoE로 보완.
     * 한계값: 사용자가 주는 과락 기준. 목표값: 팀이 마진을 두고 정하는 값 (결정 1).
     * 한계값은 AV1_Overview 의 극한 운용 조건 전 범위에서 만족해야 한다 (결정 2).
     * 아래 한계값과 목표값은 12/13 팀 검토 전 제안이며 사용자(군) 확정값이 아니다.
     * L3 값은 평균 기준 설계 예산, L4 는 MOP 에 가까운 공학 항목의 예시 값이다.
     */

    requirement def '확률 척도' {
        subject mission : '구출 운용';
        attribute '한계값' : Real;
        attribute '목표값' : Real;
        attribute '측정값' : Real;
        require constraint { '측정값' >= '한계값' }
    }

    requirement def '설계 요구' {
        subject mission : '구출 운용';
    }

    requirement <'L1'> '병사 생존 귀환' : '확률 척도' {
        doc /* 병사가 인계 수용 부대에 생존해 인계될 확률 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.80;
        :>> '목표값' = 0.90;

        requirement <'L2.1'> '적시성' : '확률 척도' {
            doc /* 06:30(접수 후 260분) 이내 인계. 계획 220분, 여유 40분 */
            @Basis { kind = BasisKind::proposed; }
            :>> '한계값' = 0.95;
            :>> '목표값' = 0.98;

            requirement <'L01-1'> '접수에서 투입 결정' : '설계 요구' {
                @Basis { kind = BasisKind::assumed; }
                attribute '상한_min' : Real = 5.0;
                requirement <'L01-1.1'> '고립 보고 전달 지연' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_s' : Real = 60.0; }
                requirement <'L01-1.2'> '상황 판단, 투입 결정' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 4.0; }
            }
            requirement <'L02-1'> '접수에서 임무 하달' : '설계 요구' {
                doc /* 공역 승인 포함 */
                @Basis { kind = BasisKind::ov1Example; }
                attribute '상한_min' : Real = 20.0;
                requirement <'L02-1.1'> '임무 계획 수립' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 8.0; }
                requirement <'L02-1.2'> '공역 승인 소요' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 5.0; }
                requirement <'L02-1.3'> '하달, 중계' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 2.0; }
            }
            requirement <'L02-2'> '하달에서 구역 외곽 도착' : '설계 요구' {
                @Basis { kind = BasisKind::ov1Example; }
                attribute '상한_min' : Real = 20.0;
                requirement <'L02-2.1'> '모선 출동 준비' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 5.0; }
                requirement <'L02-2.2'> '모선 순항 속도' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
                requirement <'L02-2.3'> '출발지에서 구역 외곽 거리' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
            }
            requirement <'L03-1'> '탐색 시작에서 병사 확인' : '설계 요구' {
                doc /* 아키텍처 문서의 시간 예산(30분)과 다름. 팀 확인 필요 */
                @Basis { kind = BasisKind::ov1Example; }
                attribute '상한_min' : Real = 40.0;
                requirement <'L03-1.1'> '탐색 구역 면적' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
                requirement <'L03-1.2'> '정찰 드론 탐색 속도' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '값_mps' : Real = 10.0; }
                requirement <'L03-1.3'> '야간 병사 탐지 확률' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '하한_ratio' : Real = 0.95; }
            }
            requirement <'L04b-3'> '이동 경로 확정, 적 시야 거리' : '설계 요구' {
                doc /* L2.2 에도 기여 */
                @Basis { kind = BasisKind::ov1Example; }
                attribute '상한_min' : Real = 15.0;
                attribute '하한_m' : Real = 200.0;
                requirement <'L04b-3.1'> '문답, 상태 추정' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 2.0; }
                requirement <'L04b-3.2'> '결정, 경로 선정, 확인' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 3.0; }
                requirement <'L04b-3.3'> '홉당 중계 지연' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_s' : Real = 10.0; }
                requirement <'L04b-3.4'> '초소 시야 모델 정확도' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
            }
            requirement <'L04d-3'> '인계 시각 예측과 처치 시작' : '설계 요구' {
                doc /* 05:50 인계 계획. L2.3 에도 기여 */
                @Basis { kind = BasisKind::ov1Example; }
                attribute '예측오차상한_min' : Real = 10.0;
                attribute '사전통보하한_min' : Real = 15.0;
                attribute '처치시작상한_min' : Real = 5.0;
                requirement <'L04d-3.1'> '경로 길이 예측 오차' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_pct' : Real = 5.0; }
                requirement <'L04d-3.2'> '수용 부대 통보 전달' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 1.0; }
                requirement <'L04d-3.3'> '의무 처치 준비 시간' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
            }
        }

        requirement <'L2.2'> '위협 이격' : '확률 척도' {
            doc /* 전 구간에서 병사와 적(초소, 순찰조)의 거리 200 m 이상 유지 */
            @Basis { kind = BasisKind::proposed; }
            :>> '한계값' = 0.95;
            :>> '목표값' = 0.98;

            requirement <'L01-2'> '작전 명령, 교전 규칙 수령' : '설계 요구' {
                @Basis { kind = BasisKind::assumed; }
                attribute '하한_ratio' : Real = 1.0;
                requirement <'L01-2.1'> '지휘 통신 가용도' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '하한_ratio' : Real = 0.99; }
            }
            requirement <'L03-2'> '병사 위치 오차, 피아 오식별' : '설계 요구' {
                @Basis { kind = BasisKind::assumed; }
                attribute '위치오차상한_m' : Real = 10.0;
                attribute '오식별상한_건' : Integer = 0;
                requirement <'L03-2.1'> '드론 자기 위치 오차' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_m' : Real = 3.0; }
                requirement <'L03-2.2'> '병사 위치 추정 오차' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_m' : Real = 5.0; }
                requirement <'L03-2.3'> '피아 오식별률' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
            }
            requirement <'L03-3'> '탐색 중 드론과 초소 거리' : '설계 요구' {
                doc /* 병사 위치 노출 방지 */
                @Basis { kind = BasisKind::assumed; }
                attribute '하한_m' : Real = 200.0;
                requirement <'L03-3.1'> '초소 위치 사전정보 정확도' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
                requirement <'L03-3.2'> '경로 추종 오차' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_m' : Real = 20.0; }
            }
            requirement <'L04c-1'> '순찰조 탐지 거리' : '설계 요구' {
                doc /* 이격 200 + 순찰조 이동 200 + 여유 100 */
                @Basis { kind = BasisKind::calculated; }
                attribute '하한_m' : Real = 200.0 + 200.0 + 100.0;
                requirement <'L04c-1.1'> '정찰 드론 선행 거리' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '값_m' : Real = 300.0; }
                requirement <'L04c-1.2'> '순찰조 탐지 유효 거리' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '하한_m' : Real = 200.0; }
                requirement <'L04c-1.3'> '야간 순찰조 탐지 확률' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '하한_ratio' : Real = 0.95; }
            }
            requirement <'L04c-2'> '승인 요청에서 승인 또는 시간 초과' : '설계 요구' {
                doc /* 팀 미결 사항을 임시로 채운 값 */
                @Basis { kind = BasisKind::assumed; }
                attribute '상한_min' : Real = 3.0;
                requirement <'L04c-2.1'> '승인 요청 작성' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_s' : Real = 30.0; }
                requirement <'L04c-2.2'> '요청, 승인 중계 왕복' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_s' : Real = 20.0; }
                requirement <'L04c-2.3'> '지휘관 판단' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_s' : Real = 120.0; }
            }
            requirement <'L04c-3'> '위협 사건당 이격 유지' : '설계 요구' {
                doc /* 임무당 위협 사건 2회까지만 L2.2 목표값 0.98 을 만족 */
                @Basis { kind = BasisKind::calculated; }
                attribute '하한_ratio' : Real = 0.99;
                requirement <'L04c-3.1'> '우회 경로 재계획' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_s' : Real = 60.0; }
                requirement <'L04c-3.2'> '저지 성공률' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '하한_ratio' : Real = 0.95; }
                requirement <'L04c-3.3'> '은신 지점 선정 기준' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
            }
            requirement <'L04d-1'> '호위 중 이격 유지 시간 비율' : '설계 요구' {
                @Basis { kind = BasisKind::assumed; }
                attribute '하한_ratio' : Real = 0.99;
                requirement <'L04d-1.1'> '후방 경계 탐지 거리' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
                requirement <'L04d-1.2'> '호위 편대 위치 유지 오차' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_m' : Real = 30.0; }
                requirement <'L04d-1.3'> '병사 이동 속도(등급별)' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
            }
        }

        requirement <'L2.3'> '병사 상태 유지' : '확률 척도' {
            doc /* 보행 가능 등급이 접촉 때보다 나빠지지 않음. 회의록의 자력 이동 유지 */
            @Basis { kind = BasisKind::proposed; }
            :>> '한계값' = 0.95;
            :>> '목표값' = 0.97;

            requirement <'L04b-1'> '확인에서 구호 물품 도착' : '설계 요구' {
                @Basis { kind = BasisKind::assumed; }
                attribute '상한_min' : Real = 10.0;
                requirement <'L04b-1.1'> '보급 지시 전파' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 2.0; }
                requirement <'L04b-1.2'> '보급 드론 비행' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 6.0; }
                requirement <'L04b-1.3'> '물품 전달, 수령' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 2.0; }
                requirement <'L04b-1.4'> '구호 물품 탑재량' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
            }
            requirement <'L04b-2'> '보행 가능 추정 정확도' : '설계 요구' {
                @Basis { kind = BasisKind::assumed; }
                attribute '하한_ratio' : Real = 0.90;
                requirement <'L04b-2.1'> '보행 불가 오판 비율' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_pct' : Real = 5.0; }
                requirement <'L04b-2.2'> '병사 음성 응답 인식률' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
            }
        }

        requirement <'L2.4'> '호위 지속성' : '확률 척도' {
            doc /* 추적이 60초 넘게 끊기지 않음. 이 L2 를 둘지는 팀 결정 */
            @Basis { kind = BasisKind::proposed; }
            :>> '한계값' = 0.95;
            :>> '목표값' = 0.97;

            requirement <'L02-3'> '출동 가용 기체' : '설계 요구' {
                doc /* 8기 중 7기 이상. 기체 수를 정하지 않는다는 아키텍처 방침과 충돌, 팀 확인 필요 */
                @Basis { kind = BasisKind::assumed; }
                attribute '총기체' : Integer = 8;
                attribute '하한_기' : Integer = 7;
                requirement <'L02-3.1'> '소형 드론 개별 가용도' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '하한_ratio' : Real = 0.97; }
                requirement <'L02-3.2'> '모선 가용도' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '하한_ratio' : Real = 0.98; }
            }
            requirement <'L04d-2'> '추적 연속성, 최소 편성 유지' : '설계 요구' {
                @Basis { kind = BasisKind::assumed; }
                attribute '단절상한_s' : Real = 60.0;
                attribute '편성유지하한_ratio' : Real = 0.99;
                requirement <'L04d-2.1'> '데이터링크 가용도' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '하한_ratio' : Real = 0.99; }
                requirement <'L04d-2.2'> '단절 복구 시간' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_s' : Real = 30.0; }
                requirement <'L04d-2.3'> '위성항법 교란 시 위치 이탈' : '설계 요구' { @Basis { kind = BasisKind::tbd; } }
                requirement <'L04d-2.4'> '소형 드론 체공 시간' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '하한_min' : Real = 30.0; }
                requirement <'L04d-2.5'> '공중 교대 주기' : '설계 요구' { @Basis { kind = BasisKind::assumed; } attribute '상한_min' : Real = 25.0; }
            }
        }

        // L2 예산의 곱. 네 조건이 독립이라는 가정이며 달성 증거가 아니라 배분 확인이다.
        attribute 'L2 한계값 곱' : Real = '적시성'.'한계값' * '위협 이격'.'한계값' * '병사 상태 유지'.'한계값' * '호위 지속성'.'한계값';
        attribute 'L2 목표값 곱' : Real = '적시성'.'목표값' * '위협 이격'.'목표값' * '병사 상태 유지'.'목표값' * '호위 지속성'.'목표값';
        require constraint { 'L2 한계값 곱' >= '한계값' }
        require constraint { 'L2 목표값 곱' >= '목표값' }
    }

    // ---- 두 L2 에 기여하는 L3 ----
    dependency from '병사 생존 귀환'::'적시성'::'이동 경로 확정, 적 시야 거리' to '병사 생존 귀환'::'위협 이격';
    dependency from '병사 생존 귀환'::'적시성'::'인계 시각 예측과 처치 시작' to '병사 생존 귀환'::'병사 상태 유지';

    // ==== 보완: 문헌 기반 MoE-1~7 ====
    requirement <'MoE-1'> '기한 안 인계' : '확률 척도' {
        doc /* 그룹 B. 접수부터 260분 안에 인계한 비율 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.80;
        :>> '목표값' = 0.90;
    }
    requirement <'MoE-2'> '대상 안전' : '확률 척도' {
        doc /* 그룹 B. 접수부터 인계까지 추가 피해 없이 인계한 비율 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.90;
        :>> '목표값' = 0.95;
    }
    requirement <'MoE-3'> '통제와 책임' : '설계 요구' {
        doc /* 절대 조건, 마진 없음. 승인 없는 교전, 오인 교전, 기록 누락 0건, 중단 지시 이행 100%. OV-5b L04c 구조로도 확인 */
        @Basis { kind = BasisKind::proposed; }
        attribute '위반상한_건' : Integer = 0;
        attribute '중단지시이행_ratio' : Real = 1.0;
    }
    requirement <'MoE-4'> '생존성과 회복력' : '확률 척도' {
        doc /* 그룹 B, C. 방해 조건(편대 일부 손실, 통신 두절 30분)에서 인계한 비율. 손실 비율은 기체 수를 정한 뒤 */
        @Basis { kind = BasisKind::proposed; }
        :>> '한계값' = 0.70;
        :>> '목표값' = 0.80;
    }
    requirement <'MoE-5'> '구출 인력 위험' : '설계 요구' {
        doc /* 절대 조건. 위협 지역에 들어간 아군 0명, 신원 확인 전 투입과 함정 진입 0건 */
        @Basis { kind = BasisKind::proposed; }
        attribute '위반상한_건' : Integer = 0;
    }
    requirement <'MoE-6'> '처치 도달' : '설계 요구' {
        doc /* 첫 응급 물품까지, 의무병 처치까지 시간(시나리오 80분, 220분. 목표는 팀 결정), MIST 항목 100% */
        @Basis { kind = BasisKind::proposed; }
        attribute 'MIST충족_ratio' : Real = 1.0;
    }
    requirement <'MoE-7'> '지휘 부담과 신뢰' : '설계 요구' {
        doc /* 작업 부하, 판단 요청 수, 권고를 맞게 따르거나 거부한 비율. 값은 팀 결정 */
        @Basis { kind = BasisKind::tbd; }
    }

    // ---- 문헌 MoE 와 레벨 트리의 대응 ----
    dependency from '기한 안 인계' to '병사 생존 귀환'::'적시성';
    dependency from '대상 안전' to '병사 생존 귀환'::'위협 이격';
    dependency from '생존성과 회복력' to '병사 생존 귀환'::'호위 지속성';
    dependency from '처치 도달' to '병사 생존 귀환'::'병사 상태 유지';
    // MoE-3, MoE-5 는 트리에 없는 절대 조건이고, MoE-7 은 트리에 대응 항목이 없다.
}
