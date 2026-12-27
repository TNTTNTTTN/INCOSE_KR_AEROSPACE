// 시스템 기능을 맡는 구성품 (SV-4)
package SYS_Allocation {
    private import SYS_Behavior::*;
    private import SYS_Structure::*;

    allocate '비행' to '드론 시스템 설계'.'소형 드론';
    allocate '항법' to '드론 시스템 설계'.'소형 드론';
    allocate '통신' to '드론 시스템 설계'.'소형 드론';
    allocate '교대' to '드론 시스템 설계'.'소형 드론';
    allocate '운용 한계 감시' to '드론 시스템 설계'.'소형 드론';
    allocate '비컨 신호 수신' to '드론 시스템 설계'.'수색 임무 시스템';
    allocate '반사판 탐지' to '드론 시스템 설계'.'수색 임무 시스템';
    allocate '열화상과 영상 탐색' to '드론 시스템 설계'.'수색 임무 시스템';
    allocate '경로 선행 정찰 기능' to '드론 시스템 설계'.'수색 임무 시스템';
    allocate '보온과 구급 물품 전달' to '드론 시스템 설계'.'지원 임무 시스템';
    allocate '음성 안내' to '드론 시스템 설계'.'지원 임무 시스템';
    allocate '매몰 위치 표시 기능' to '드론 시스템 설계'.'지원 임무 시스템';
    allocate '통신 중계' to '드론 시스템 설계'.'중계와 감시 임무 시스템';
    allocate '조명 비춤' to '드론 시스템 설계'.'중계와 감시 임무 시스템';
    allocate '2차 눈사태 감시' to '드론 시스템 설계'.'중계와 감시 임무 시스템';
    allocate '대피 경보' to '드론 시스템 설계'.'중계와 감시 임무 시스템';
}
