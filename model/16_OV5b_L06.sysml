// L06 복귀와 재출동 준비
package OV5b_L06 {
    private import ScalarValues::*;
    private import OV1_Context::*;

    action def 'L06 복귀와 재출동 준비' {
        doc /* 06:00 이후. 출동 대기 보고는 모델 갱신을 기다리지 않는다. */

        attribute '배포 승인' : Boolean { doc /* 검증을 거친 모델의 배포 승인. 거짓이면 기존 모델 유지 */ }

        action '복귀 명령' {   // 활동 16, 수행: 운용인원과 통제장비
            out item outE04 : E04;
        }
        action '복귀 명령 전달' {   // 활동 16, 수행: 공중 모선
            in item inE04 : E04;
            out item outE21 : E21;
        }
        action '모선으로 복귀' {   // 활동 16, 수행: 소형 드론
            in item inE21 : E21;
            out item outE22 : E22;
        }
        action '소형 드론 회수' {   // 활동 16, 수행: 공중 모선
            in item inE22 : E22;
        }
        action '모선 기지로 돌아가 착륙' {   // 활동 16, 수행: 공중 모선
        }
        action '모선 회수와 재급유' {   // 활동 16, 수행: 모선 기지
            out item outE27 : E27;
            out item outE19 : E19;
        }
        fork '재출동 준비 분기';
        action '충전, 재적재, 공격 임무 시스템 안전 점검' {   // 활동 16, 수행: 모선 기지
        }
        action '기체와 임무 시스템 점검, 정비' {   // 활동 16, 수행: 교육과 정비
            in item inE27 : E27;
            out item outE26 : E26;
        }
        fork '정비 뒤 분기';
        join '정비 합류';
        action '정비 결과 반영, 재출동 준비' {   // 활동 16, 수행: 모선 기지
            in item inE26 : E26;
        }
        action '출동 대기 상태 보고' {   // 활동 16, 수행: 공중 모선
            out item outE05 : E05;
        }
        action '출동 가능 확인' {   // 활동 16, 수행: 운용인원과 통제장비
            in item inE05 : E05;
        }
        action '운용인원 교육' {   // 활동 16, 수행: 교육과 정비
            out item outE17 : E17;
        }
        join '교육 합류';
        action '교육 반영' {   // 활동 16, 수행: 운용인원과 통제장비
            in item inE17 : E17;
        }
        action '임무 기록으로 모델 개선과 검증' {   // 활동 16, 수행: 데이터와 모델 관리
            in item inE19 : E19;
        }
        decide '배포 승인하나';
        action '기존 모델 유지' {   // 활동 16, 수행: 데이터와 모델 관리
        }
        action '검증한 모델 넘김' {   // 활동 16, 수행: 데이터와 모델 관리
            out item outE20 : E20;
        }
        action '다음 출동 전 모델 탑재' {   // 활동 16, 수행: 모선 기지
            in item inE20 : E20;
        }

        // 제어 흐름
        first start then '복귀 명령';
        first '복귀 명령' then '복귀 명령 전달';
        first '복귀 명령 전달' then '모선으로 복귀';
        first '모선으로 복귀' then '소형 드론 회수';
        first '소형 드론 회수' then '모선 기지로 돌아가 착륙';
        first '모선 기지로 돌아가 착륙' then '모선 회수와 재급유';
        first '모선 회수와 재급유' then '재출동 준비 분기';
        first '재출동 준비 분기' then '충전, 재적재, 공격 임무 시스템 안전 점검';
        first '재출동 준비 분기' then '기체와 임무 시스템 점검, 정비';
        first '재출동 준비 분기' then '임무 기록으로 모델 개선과 검증';
        first '기체와 임무 시스템 점검, 정비' then '정비 뒤 분기';
        first '충전, 재적재, 공격 임무 시스템 안전 점검' then '정비 합류';
        first '정비 뒤 분기' then '정비 합류';
        first '정비 뒤 분기' then '운용인원 교육';
        first '정비 합류' then '정비 결과 반영, 재출동 준비';
        first '정비 결과 반영, 재출동 준비' then '출동 대기 상태 보고';
        first '출동 대기 상태 보고' then '출동 가능 확인';
        first '출동 가능 확인' then '교육 합류';
        first '운용인원 교육' then '교육 합류';
        first '교육 합류' then '교육 반영';
        first '임무 기록으로 모델 개선과 검증' then '배포 승인하나';
        first '배포 승인하나' if '배포 승인' then '검증한 모델 넘김';
        first '배포 승인하나' if not '배포 승인' then '기존 모델 유지';
        first '검증한 모델 넘김' then '다음 출동 전 모델 탑재';

        // 항목 흐름 (OV-3 교환 번호)
        flow from '복귀 명령'.outE04 to '복귀 명령 전달'.inE04;
        flow from '복귀 명령 전달'.outE21 to '모선으로 복귀'.inE21;
        flow from '모선으로 복귀'.outE22 to '소형 드론 회수'.inE22;
        flow from '모선 회수와 재급유'.outE27 to '기체와 임무 시스템 점검, 정비'.inE27;
        flow from '모선 회수와 재급유'.outE19 to '임무 기록으로 모델 개선과 검증'.inE19;
        flow from '기체와 임무 시스템 점검, 정비'.outE26 to '정비 결과 반영, 재출동 준비'.inE26;
        flow from '출동 대기 상태 보고'.outE05 to '출동 가능 확인'.inE05;
        flow from '운용인원 교육'.outE17 to '교육 반영'.inE17;
        flow from '검증한 모델 넘김'.outE20 to '다음 출동 전 모델 탑재'.inE20;
    }
}
