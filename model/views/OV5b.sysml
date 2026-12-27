// OV-5b 활동 흐름
package View_OV5b {
    private import StandardViewDefinitions::*;

    view 'OV-5b 임무 전체' : ActionFlowView {
        expose OA_Mission::'눈사태 고립자 구조 임무'::*;
    }
    view 'OV-5b L01-L02 접수와 출동' : ActionFlowView {
        expose OA_L01_L02::'L01-L02 접수와 출동'::**;
    }
    view 'OV-5b L03-L04a 탐색과 확인' : ActionFlowView {
        expose OA_L03_L04a::'L03-L04a 탐색과 확인'::**;
    }
    view 'OV-5b L04b 접촉과 지원' : ActionFlowView {
        expose OA_L04b::'L04b 접촉과 지원'::**;
    }
    view 'OV-5b L04d 구조대 안내와 인계' : ActionFlowView {
        expose OA_L04d::'L04d 구조대 안내와 인계'::**;
    }
    view 'OV-5b L04e 2차 눈사태 감시와 대피' : ActionFlowView {
        expose OA_L04e::'L04e 2차 눈사태 감시와 대피'::**;
    }
    view 'OV-5b L05 운용 한계 경고와 안전 복귀' : ActionFlowView {
        expose OA_L05::'L05 운용 한계 경고와 안전 복귀'::**;
    }
    view 'OV-5b L06 복귀와 재출동 준비' : ActionFlowView {
        expose OA_L06::'L06 복귀와 재출동 준비'::**;
    }
    view 'OV-5b 수행 배정' {
        doc /* 수영레인에 쓸 배정 */
        expose OA_Allocation::**[@SysML::AllocationUsage];
    }
}
