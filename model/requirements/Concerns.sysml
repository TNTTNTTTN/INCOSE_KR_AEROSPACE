// 이해관계자 관심사 (AV-1)
package Concerns {
    private import OA_Structure::*;

    concern <'CN-1'> '기한 안 구출' {
        subject;
        stakeholder '이해관계자' : '현장 지휘관';
    }
    concern <'CN-2'> '추가 피해 없음' {
        subject;
        stakeholder '이해관계자' : '조난자';
    }
    concern <'CN-3'> '매몰자를 가장 먼저 찾기' {
        subject;
        stakeholder '이해관계자' : '신고자와 동행자';
    }
    concern <'CN-4'> '구조 인력 안전' {
        subject;
        stakeholder '이해관계자' : '산악구조대';
    }
    concern <'CN-5'> '처치 도달' {
        subject;
        stakeholder '이해관계자' : '의료기관';
    }
    concern <'CN-6'> '지휘 부담' {
        subject;
        stakeholder '이해관계자' : '운용인원과 통제장비';
    }
    concern <'CN-7'> '기체 보존' {
        subject;
        stakeholder '이해관계자' : '정비 기지';
    }
}
