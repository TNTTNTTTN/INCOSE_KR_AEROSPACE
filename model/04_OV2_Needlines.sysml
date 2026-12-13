// OV-2 니드라인 N01~N19
package OV2_Needlines {
    private import OV1_Context::*;
    doc /* OV-2 구상안. 니드라인은 교환이 필요하다는 논리 관계이며 물리 연결이 아니다. */

    connection def '니드라인';

    part '니드라인 맥락' : '구출 운용' {
        connection <N01> '작전 지휘와 결과 보고' : '니드라인' connect '상급 지휘통제소' to '임무 지휘관' {
            item e01 : E01;
            item e02 : E02;
        }
        connection <N02> '공역 조정' : '니드라인' connect '군 공역 통제 기관' to '운용인원과 통제장비' {
            item e28 : E28;
            item e03 : E03;
        }
        connection <N03> '상황 보고' : '니드라인' connect '상황 인식' to '통신중계' {
            item e06 : E06;
        }
        connection <N04> '지휘와 보고, 중계 앞 구간' : '니드라인' connect '임무 지휘관' to '통신중계' {
            item e04 : E04;
            item e05 : E05;
            item e06 : E06;
        }
        connection <N05> '지휘와 보고, 중계 뒤 구간' : '니드라인' connect '통신중계' to '공중 모선' {
            item e04 : E04;
            item e05 : E05;
        }
        connection <N06> '임무 분배, 교대, 현장 보고' : '니드라인' connect '공중 모선' to '다목적 드론 시스템'.'소형 드론' {
            item e21 : E21;
            item e22 : E22;
        }
        connection <N07> '인계 조정' : '니드라인' connect '운용인원과 통제장비' to '인계 수용 부대' {
            item e07 : E07;
            item e08 : E08;
        }
        connection <N08> '식별, 안내, 구호' : '니드라인' connect '다목적 드론 시스템'.'보급 임무 시스템' to '고립 대상' {
            item e14 : E14;
            item e15 : E15;
            item e25 : E25;
        }
        connection <N09> '인계 이동' : '니드라인' connect '고립 대상' to '인계 수용 부대' {
            item e16 : E16;
        }
        connection <N10> '탐지와 저지' : '니드라인' connect '다목적 드론 시스템'.'공격 임무 시스템' to '적 위협' {
            item e12 : E12;
            item e13 : E13;
        }
        connection <N11> '항법 신호' : '니드라인' connect 'GNSS' to '다목적 드론 시스템'.'소형 드론' {
            item e09 : E09;
        }
        connection <N12> '대공 감시, 교란' : '니드라인' connect '적 방공과 전자전' to '다목적 드론 시스템'.'소형 드론' {
            item e11 : E11;
        }
        connection <N13> '기상 외란' : '니드라인' connect '자연 환경' to '다목적 드론 시스템'.'소형 드론' {
            item e10 : E10;
        }
        connection <N14> '출동 준비' : '니드라인' connect '모선 기지' to '다목적 드론 시스템'.'소형 드론' {
            item e23 : E23;
        }
        connection <N15> '모선 회수와 재급유' : '니드라인' connect '모선 기지' to '공중 모선' {
            item e18 : E18;
        }
        connection <N16> '임무 기록과 모델' : '니드라인' connect '모선 기지' to '데이터와 모델 관리' {
            item e19 : E19;
            item e20 : E20;
        }
        connection <N17> '운용인원 교육' : '니드라인' connect '교육과 정비' to '운용인원과 통제장비' {
            item e17 : E17;
        }
        connection <N18> '장착 지시' : '니드라인' connect '운용인원과 통제장비' to '모선 기지' {
            item e24 : E24;
        }
        connection <N19> '정비 결과와 교육 기록' : '니드라인' connect '교육과 정비' to '모선 기지' {
            item e26 : E26;
            item e27 : E27;
        }
    }
}
