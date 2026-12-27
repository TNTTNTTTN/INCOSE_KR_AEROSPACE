// OV-4 조직 관계
package View_OV4 {
    private import Views::*;
    private import OA_Organization::*;

    view 'OV-4 조직 관계' {
        expose '조직 맥락'::**;
        render asInterconnectionDiagram;
    }
}
