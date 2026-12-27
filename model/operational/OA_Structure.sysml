// 수행 주체, SoI 경계, 니드라인 (OV-1, OV-2)
package OA_Structure {
    private import DoDAF_Meta::*;
    private import OA_Exchange::*;
    doc /* 운용 층에서 드론 시스템은 블랙박스로 본다. 내부 구성은 system/에서 정한다. */

    // ---- 수행 주체 22개 ----
    part def '119종합상황실' {
        doc /* 조난 신고 접수, 출동 지령, 기관 사이 협조 */
        @Boundary { kind = BoundaryKind::externalOrg; }
    }
    part def '탐방로 관리 기관' {
        doc /* 국립공원, 지방자치단체 등. 입산 신고를 받고 하산을 확인하며, 탐방로 비상 전화를 관리한다 (R35, R36) */
        @Boundary { kind = BoundaryKind::externalOrg; }
    }
    part def '항공 교통 당국' {
        doc /* 고도와 구역을 정해 비행을 승인하고, 구조 헬기가 들어오면 미리 알린다 */
        @Boundary { kind = BoundaryKind::externalOrg; }
    }
    part def '구조 헬기' {
        doc /* 119항공대 등. 드론이 구역을 비운 것을 확인한 뒤 들어온다 (R33). 부를지는 이 모델에서 정하지 않는다 */
        @Boundary { kind = BoundaryKind::externalOrg; }
    }
    part def '기상과 눈사태 정보' {
        doc /* 대설, 강풍 특보와 사면별 눈사태 위험 정보 */
        @Boundary { kind = BoundaryKind::externalOrg; }
    }
    part def '현장 지휘관' {
        doc /* 투입, 우선순위, 대피 뒤 재진입, 탐색 종료를 정한다. 답할 수 없으면 미리 정한 대행이 맡는다 (R40) */
        @Boundary { kind = BoundaryKind::person; }
    }
    part def '운용인원과 통제장비' {
        doc /* 임무 계획과 하달, 진행 감시, 대응 지시. 두 조가 번갈아 맡는다 (R39) */
        @Boundary { kind = BoundaryKind::controlCenter; }
    }
    part def '통신중계' {
        doc /* 재난안전통신망과 이동기지국 등 주 경로. 내용을 바꾸지 않고 전달. 위성 예비 경로는 이곳을 거치지 않는다 (R31) */
        @Boundary { kind = BoundaryKind::relay; }
    }
    part def '신고자와 동행자' {
        doc /* 사고를 처음 알리고, 매몰자가 있으면 가장 먼저 파내기 시작하는 사람 */
        @Boundary { kind = BoundaryKind::person; }
    }
    part def '드론 스테이션' {
        doc /* 산악 대피소에 전진 배치. 소형 드론 보관, 배터리 예열과 자동 교체, 발진, 회수, 충전, 중계. 외부 전기가 끊기면 예비 전원으로 버티고 (R29), 통신중계가 끊기면 위성으로 잇는다 (R31) */
        @Boundary { kind = BoundaryKind::externalSystem; }
    }
    part def '소형 드론' {
        doc /* 공용 기체. 비행, 항법, 통신, 교대, 운용 한계 감시 */
        @Boundary { kind = BoundaryKind::soi; }
    }
    part def '수색 임무 시스템' {
        doc /* 눈사태 비컨(457 kHz) 수신, 반사판 탐지, 열화상과 영상 탐색, 경로 선행 정찰 */
        @Boundary { kind = BoundaryKind::soi; }
    }
    part def '지원 임무 시스템' {
        doc /* 보온과 구급 물품 전달, 음성 안내, 매몰 위치 표시 */
        @Boundary { kind = BoundaryKind::soi; }
    }
    part def '중계와 감시 임무 시스템' {
        doc /* 통신 중계, 조명, 위쪽 사면의 2차 눈사태 감시와 대피 경보 */
        @Boundary { kind = BoundaryKind::soi; }
    }
    part def '조난자' {
        doc /* 고립자(눈 위에 있거나 일부만 묻힘)와 매몰자(머리와 가슴까지 묻힘) */
        @Boundary { kind = BoundaryKind::target; }
    }
    part def '산악구조대' {
        doc /* 지상 접근, 발굴, 응급 처치, 이송. 여섯 사람 한 조, 대기 자리마다 두 조 (R50, R51). 단말 조건은 R38 */
        @Boundary { kind = BoundaryKind::externalOrg; }
    }
    part def '의료기관' {
        doc /* 인계 지점의 구급대와 병원. 병상과 저체온 치료 가능 여부를 이송 전에 알린다 (R37) */
        @Boundary { kind = BoundaryKind::externalOrg; }
    }
    part def 'GNSS' {
        doc /* 위치와 시각 신호. 깊은 계곡에서 약해짐 */
        @Boundary { kind = BoundaryKind::externalSystem; }
    }
    part def '자연 환경' {
        doc /* 강설, 강풍, 저온, 시야 불량, 불안정한 사면 */
        @Boundary { kind = BoundaryKind::environment; }
    }
    part def '정비 기지' {
        doc /* 스테이션 점검과 보급, 기체 정비, 임무 시스템 장착 */
        @Boundary { kind = BoundaryKind::support; }
    }
    part def '교육과 정비' {
        doc /* 운용인원 교육, 기체 정비 */
        @Boundary { kind = BoundaryKind::support; }
    }
    part def '데이터와 모델 관리' {
        doc /* 임무 기록으로 탐지 모델 개선과 검증 */
        @Boundary { kind = BoundaryKind::support; }
    }

    // ---- 관심 시스템 (SoI) ----
    part def '눈사태 구조 드론 시스템' {
        doc /* SoI. 드론은 찾고 잇고 알린다. 파내고 처치하고 옮기는 일은 사람이 한다. */
        part '소형 드론' : OA_Structure::'소형 드론' [1..*];
        part '수색 임무 시스템' : OA_Structure::'수색 임무 시스템' [1..*];
        part '지원 임무 시스템' : OA_Structure::'지원 임무 시스템' [1..*];
        part '중계와 감시 임무 시스템' : OA_Structure::'중계와 감시 임무 시스템' [1..*];
    }

    // ---- 운용 맥락 ----
    part def '눈사태 구조 운용' {
        doc /* 활동의 수행 배정과 니드라인이 이 부품들을 참조한다. */
        part '눈사태 구조 드론 시스템' : OA_Structure::'눈사태 구조 드론 시스템';
        part '119종합상황실' : OA_Structure::'119종합상황실';
        part '탐방로 관리 기관' : OA_Structure::'탐방로 관리 기관';
        part '항공 교통 당국' : OA_Structure::'항공 교통 당국';
        part '구조 헬기' : OA_Structure::'구조 헬기';
        part '기상과 눈사태 정보' : OA_Structure::'기상과 눈사태 정보';
        part '현장 지휘관' : OA_Structure::'현장 지휘관';
        part '운용인원과 통제장비' : OA_Structure::'운용인원과 통제장비';
        part '통신중계' : OA_Structure::'통신중계';
        part '신고자와 동행자' : OA_Structure::'신고자와 동행자';
        part '드론 스테이션' : OA_Structure::'드론 스테이션';
        part '조난자' : OA_Structure::'조난자';
        part '산악구조대' : OA_Structure::'산악구조대';
        part '의료기관' : OA_Structure::'의료기관';
        part 'GNSS' : OA_Structure::'GNSS';
        part '자연 환경' : OA_Structure::'자연 환경';
        part '정비 기지' : OA_Structure::'정비 기지';
        part '교육과 정비' : OA_Structure::'교육과 정비';
        part '데이터와 모델 관리' : OA_Structure::'데이터와 모델 관리';
    }

    // ---- 니드라인 35개. 교환이 필요하다는 논리 관계이며 물리 연결이 아니다 ----
    connection def '니드라인' { end '한쪽'; end '다른쪽'; }

    part '운용 맥락' : '눈사태 구조 운용' {
        connection <N02> '공역 조정' : '니드라인'
            connect '항공 교통 당국' to '운용인원과 통제장비' {
            item e28 : E28;   // 공역 사용 요청
            item e03 : E03;   // 공역 사용 승인
            item e50 : E50;   // 드론 실시간 위치
            item e51 : E51;   // 구조 헬기 진입 통보
        }
        connection <N07> '인계 조정' : '니드라인'
            connect '운용인원과 통제장비' to '의료기관' {
            item e07 : E07;   // 도착 예상 시각, 인계 위치
        }
        connection <N15> '스테이션 점검과 보급' : '니드라인'
            connect '정비 기지' to '드론 스테이션' {
            item e18 : E18;   // 스테이션 점검, 보급, 정비
        }
        connection <N16> '임무 기록과 모델' : '니드라인'
            connect '정비 기지' to '데이터와 모델 관리' {
            item e19 : E19;   // 임무 기록
            item e20 : E20;   // 검증한 모델
        }
        connection <N17> '운용인원 교육' : '니드라인'
            connect '교육과 정비' to '운용인원과 통제장비' {
            item e17 : E17;   // 운용인원 교육
        }
        connection <N18> '장착 지시' : '니드라인'
            connect '운용인원과 통제장비' to '정비 기지' {
            item e24 : E24;   // 장착 지시
        }
        connection <N19> '정비 결과와 교육 기록' : '니드라인'
            connect '교육과 정비' to '정비 기지' {
            item e26 : E26;   // 정비 결과
            item e27 : E27;   // 교육용 임무 기록
        }
        connection <N20> '조난 신고, 발굴 안내' : '니드라인'
            connect '신고자와 동행자' to '119종합상황실' {
            item e29 : E29;   // 조난 신고
            item e48 : E48;   // 동행자 발굴 안내
        }
        connection <N21> '출동 지령과 상황 보고' : '니드라인'
            connect '119종합상황실' to '현장 지휘관' {
            item e30 : E30;   // 출동 지령
            item e31 : E31;   // 상황 보고, 종료 보고
            item e60 : E60;   // 이송할 병원 알림
            item e62 : E62;   // 지휘 대행 알림
        }
        connection <N22> '기상과 위험 정보' : '니드라인'
            connect '기상과 눈사태 정보' to '운용인원과 통제장비' {
            item e32 : E32;   // 기상과 눈사태 위험 정보
            item e53 : E53;   // 현장 기상과 사면 관측
        }
        connection <N23> '명령과 보고, 중계 앞 구간' : '니드라인'
            connect '운용인원과 통제장비' to '통신중계' {
            item e33 : E33;   // 임무 명령
            item e34 : E34;   // 현장 영상, 탐지 결과, 경고
        }
        connection <N24> '명령과 보고, 중계 뒤 구간' : '니드라인'
            connect '통신중계' to '드론 스테이션' {
            item e33 : E33;   // 임무 명령
            item e34 : E34;   // 현장 영상, 탐지 결과, 경고
        }
        connection <N25> '발진, 임무 분배, 상태 보고' : '니드라인'
            connect '드론 스테이션' to '눈사태 구조 드론 시스템'.'소형 드론' {
            item e21 : E21;   // 명령 전달, 임무 분배, 발진, 충전
            item e22 : E22;   // 상황, 상태, 판단 근거, 교대 회수
        }
        connection <N26> '조난자 탐지' : '니드라인'
            connect '조난자' to '눈사태 구조 드론 시스템'.'수색 임무 시스템' {
            item e15 : E15;   // 응답 신호
            item e35 : E35;   // 비컨과 반사판 신호
        }
        connection <N27> '조난자 지원' : '니드라인'
            connect '눈사태 구조 드론 시스템'.'지원 임무 시스템' to '조난자' {
            item e14 : E14;   // 구조 안내, 구호 물품
            item e45 : E45;   // 부상과 보행 상태 응답
            item e63 : E63;   // 봤다는 신호
        }
        connection <N28> '매몰 위치 표시와 안내 방송, 동행자' : '니드라인'
            connect '눈사태 구조 드론 시스템'.'지원 임무 시스템' to '신고자와 동행자' {
            item e36 : E36;   // 매몰 위치 표시
            item e49 : E49;   // 발굴 안내 방송
        }
        connection <N29> '매몰 위치 표시, 구조대' : '니드라인'
            connect '눈사태 구조 드론 시스템'.'지원 임무 시스템' to '산악구조대' {
            item e36 : E36;   // 매몰 위치 표시
        }
        connection <N30> '구조 지휘' : '니드라인'
            connect '현장 지휘관' to '산악구조대' {
            item e42 : E42;   // 구조 지시
            item e43 : E43;   // 구조대 위치와 진행 보고
            item e62 : E62;   // 지휘 대행 알림
        }
        connection <N31> '경로 안내와 상태 기록' : '니드라인'
            connect '운용인원과 통제장비' to '산악구조대' {
            item e37 : E37;   // 안전 경로, 조난자 위치
            item e41 : E41;   // 조난자 상태와 처치 기록
            item e61 : E61;   // 구조대원 위치, 경보 확인
        }
        connection <N32> '사면 감시' : '니드라인'
            connect '자연 환경' to '눈사태 구조 드론 시스템'.'중계와 감시 임무 시스템' {
            item e39 : E39;   // 사면 변화
        }
        connection <N33> '대피 경보, 구조대' : '니드라인'
            connect '눈사태 구조 드론 시스템'.'중계와 감시 임무 시스템' to '산악구조대' {
            item e38 : E38;   // 2차 눈사태 대피 경보
        }
        connection <N34> '대피 경보, 조난자' : '니드라인'
            connect '눈사태 구조 드론 시스템'.'중계와 감시 임무 시스템' to '조난자' {
            item e38 : E38;   // 2차 눈사태 대피 경보
        }
        connection <N35> '발굴과 처치' : '니드라인'
            connect '산악구조대' to '조난자' {
            item e40 : E40;   // 발굴, 응급 처치, 이송
        }
        connection <N36> '환자 인계' : '니드라인'
            connect '산악구조대' to '의료기관' {
            item e44 : E44;   // 환자 인계
        }
        connection <N37> '인계 확인' : '니드라인'
            connect '의료기관' to '현장 지휘관' {
            item e08 : E08;   // 인계 확인
        }
        connection <N38> '항법 신호' : '니드라인'
            connect 'GNSS' to '눈사태 구조 드론 시스템'.'소형 드론' {
            item e09 : E09;   // 위치와 시각 신호
        }
        connection <N39> '기상 영향' : '니드라인'
            connect '자연 환경' to '눈사태 구조 드론 시스템'.'소형 드론' {
            item e10 : E10;   // 기상 외란
        }
        connection <N40> '기체 장착과 정비' : '니드라인'
            connect '정비 기지' to '눈사태 구조 드론 시스템'.'소형 드론' {
            item e23 : E23;   // 임무 시스템 장착, 정비, 모델 탑재
        }
        connection <N41> '판단 요청과 결정' : '니드라인'
            connect '운용인원과 통제장비' to '현장 지휘관' {
            item e46 : E46;   // 판단 요청과 근거
            item e47 : E47;   // 판단 결과와 지시
            item e62 : E62;   // 지휘 대행 알림
        }
        connection <N42> '명령과 보고, 위성 예비 경로' : '니드라인'
            connect '운용인원과 통제장비' to '드론 스테이션' {
            item e33 : E33;   // 임무 명령
            item e34 : E34;   // 현장 영상, 탐지 결과, 경고
        }
        connection <N43> '드론 위치와 구역 비움' : '니드라인'
            connect '운용인원과 통제장비' to '구조 헬기' {
            item e52 : E52;   // 드론 위치와 구역 비움 확인
        }
        connection <N44> '입산 신고와 하산 안내' : '니드라인'
            connect '탐방로 관리 기관' to '신고자와 동행자' {
            item e54 : E54;   // 입산 신고, 하산 알림
            item e57 : E57;   // 남은 사람 확인, 하산 안내
            item e64 : E64;   // 촬영과 신호 안내
        }
        connection <N45> '미하산 통보' : '니드라인'
            connect '탐방로 관리 기관' to '119종합상황실' {
            item e55 : E55;   // 미하산 통보
        }
        connection <N46> '특보 알림' : '니드라인'
            connect '기상과 눈사태 정보' to '탐방로 관리 기관' {
            item e56 : E56;   // 대설특보와 눈사태 위험 알림
        }
        connection <N47> '이송할 병원 확인' : '니드라인'
            connect '119종합상황실' to '의료기관' {
            item e58 : E58;   // 이송할 병원 문의
            item e59 : E59;   // 받을 수 있는지 회신
        }
    }
}
