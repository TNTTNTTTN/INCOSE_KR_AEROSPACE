// OV-1 운용 개념
package View_OV1 {
    private import Views::*;
    private import OA_Structure::*;

    view 'OV-1 운용 개념' {
        doc /* 수행 주체와 SoI 경계. 배경 그림은 모델 밖에 둔다. */
        expose '운용 맥락'::**[@SysML::PartUsage];
        render asInterconnectionDiagram;
    }
}
