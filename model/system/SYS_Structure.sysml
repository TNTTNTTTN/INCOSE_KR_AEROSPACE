// 드론 시스템 내부 구성 (SV-1)
package SYS_Structure {
    private import ScalarValues::*;
    private import OA_Structure::*;
    doc /* 원본 문서에 나온 구성만 적었다. 내부 전원, 데이터 인터페이스는 원본에 없어 SYS_Interface를 만들지 않았다. */

    part def '비컨 수신 장치' { doc /* 457 kHz 눈사태 비컨 신호를 받는다. 겨울 구성에서만 단다 (R46). 모터 잡음에 약하다. */ }
    part def '스피커' { doc /* 구조 안내와 발굴 안내를 튼다 (R32, R41). */ }
    part def '투하용 무전기' { doc /* 구호 물품과 함께 내려 주어 이어 말한다 (L04b-1.4). */ }
    part def '조명' { doc /* 야간에 조난자 곁과 현장을 비춘다. */ }
    part def '배터리 세트' { doc /* 기체에 실린 것까지 12세트. 충전을 전혀 못 하면 27세트가 필요하다 (L02-4.5). */ }

    part '드론 시스템 설계' : '눈사태 구조 드론 시스템' {
        doc /* 보유 기체 10기. 출동에 7기가 필요하고 최소 지원 편성은 3기다. */
        attribute '보유 기체 수' : Integer = 10;
        attribute '출동에 필요한 기체 수' : Integer = 7;
        attribute '최소 지원 편성' : Integer = 3;
        attribute '7기 출동 확률' : Real = 0.980;   // 8기면 0.958

        part :>> '소형 드론' [10];
        part :>> '수색 임무 시스템' { part '비컨 수신' : '비컨 수신 장치' [0..1]; }
        part :>> '지원 임무 시스템' {
            part '안내 스피커' : '스피커';
            part '무전기' : '투하용 무전기' [0..*];
        }
        part :>> '중계와 감시 임무 시스템' { part '현장 조명' : '조명'; }
        part '배터리' : '배터리 세트' [12];
    }
}
