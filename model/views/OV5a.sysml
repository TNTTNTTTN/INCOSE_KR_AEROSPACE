// OV-5a 활동 분해
package View_OV5a {
    private import Views::*;
    private import OA_Mission::*;

    view 'OV-5a 활동 분해' {
        expose '눈사태 고립자 구조 임무'::**[@SysML::ActionUsage];
        render asTreeDiagram;
    }
}
