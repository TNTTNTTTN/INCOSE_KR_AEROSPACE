// 극한 운용 조건, 그룹 C (AV-1)
package Conditions {
    private import ScalarValues::*;
    private import DoDAF_Meta::*;

    requirement '극한 운용 조건' {
        doc /* 이 범위 전체에서 한계값을 만족해야 한다. 그룹 A는 낮의 대피소 주변, 그룹 B는 눈사태가 난 계곡이다. 시간대는 야간을 포함한다. */
        @Basis { kind = BasisKind::proposed; }
        attribute '평균 풍속 상한_mps' : Real = 13.0;
        attribute '순간 풍속 상한_mps' : Real = 15.0;
        attribute '강설 강도 상한_cmph' : Real = 5.0;
        attribute '하루 적설 상한_cm' : Real = 30.0;
        attribute '기온 하한_degC' : Real = -25.0;
        attribute '기온 상한_degC' : Real = 5.0;
        attribute '시정 하한_km' : Real = 0.2;
        attribute '통신 음영 구간_pct' : Real = 60.0;
        attribute '위성항법 저하 구간_pct' : Real = 30.0;
        attribute '데이터링크 연속 두절 상한_min' : Real = 10.0;
        attribute '눈사태 위험 단계 상한' : Real = 4.0;
        attribute '매몰 깊이_m' : Real = 1.0;
        attribute '탐색 구역_km2' : Real = 0.1;
        attribute '구조대 접근 거리_km' : Real = 3.0;
        attribute '인계 거리_km' : Real = 1.0;
        attribute '대설특보 때 전진 대기 거리_km' : Real = 1.5;
        attribute '드론 손실 상한_기' : Real = 1.0;
    }
}
