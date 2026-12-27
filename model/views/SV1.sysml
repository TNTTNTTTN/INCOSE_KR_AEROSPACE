// SV-1 시스템 구성
package View_SV1 {
    private import Views::*;
    private import SYS_Structure::*;

    view 'SV-1 시스템 구성' {
        expose '드론 시스템 설계'::**;
        render asInterconnectionDiagram;
    }
}
