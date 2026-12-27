// OV-2 운용 자원 흐름
package View_OV2 {
    private import Views::*;
    private import OA_Structure::*;

    view 'OV-2 운용 자원 흐름' {
        expose '운용 맥락'::**;
        render asInterconnectionDiagram;
    }
}
