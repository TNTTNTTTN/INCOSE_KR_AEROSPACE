// 임무 전체 흐름 (OV-5a, OV-5b)
package OA_Mission {
    private import ScalarValues::*;
    private import OA_L01_L02::*;
    private import OA_L03_L04a::*;
    private import OA_L04b::*;
    private import OA_L04d::*;
    private import OA_L05::*;
    private import OA_L06::*;

    action def '눈사태 고립자 구조 임무' {
        doc /* L05 감시는 임무 내내 나란히 돈다. L04e는 L04d 안에서 호출한다. */
        attribute '투입했나: 예' : Boolean;
        attribute '투입했나: 아니오' : Boolean;   // 지상 수색으로 전환
        attribute '찾았나: 예' : Boolean;
        attribute '찾았나: 아니오' : Boolean;     // 바로 복귀

        action '접수와 출동' : 'L01-L02 접수와 출동';
        action '탐색과 확인' : 'L03-L04a 탐색과 확인';
        action '접촉과 지원' : 'L04b 접촉과 지원';
        action '구조대 안내와 인계' : 'L04d 구조대 안내와 인계';
        action '운용 한계 감시' : 'L05 운용 한계 경고와 안전 복귀';
        action '복귀와 재출동 준비' : 'L06 복귀와 재출동 준비';

        fork '임무와 감시 시작';
        decide '투입했나';
        decide '찾았나';
        merge '복귀 합류';
        merge '임무 종료 합류';
        join '임무와 감시 종료';

        first start then '임무와 감시 시작';
        first '임무와 감시 시작' then '접수와 출동';
        first '임무와 감시 시작' then '운용 한계 감시';
        first '접수와 출동' then '투입했나';
        first '투입했나' if '투입했나: 예' then '탐색과 확인';
        first '투입했나' if '투입했나: 아니오' then '임무 종료 합류';
        first '탐색과 확인' then '찾았나';
        first '찾았나' if '찾았나: 예' then '접촉과 지원';
        first '찾았나' if '찾았나: 아니오' then '복귀 합류';
        first '접촉과 지원' then '구조대 안내와 인계';
        first '구조대 안내와 인계' then '복귀 합류';
        first '복귀 합류' then '복귀와 재출동 준비';
        first '복귀와 재출동 준비' then '임무 종료 합류';
        first '임무 종료 합류' then '임무와 감시 종료';
        first '운용 한계 감시' then '임무와 감시 종료';
        first '임무와 감시 종료' then done;
    }

    action '임무' : '눈사태 고립자 구조 임무';
}
