// AV-2 통합 사전
package View_AV2 {
    private import Views::*;

    view 'AV-2 통합 사전' {
        expose Glossary::**;
        expose OA_Structure::*;
        expose OA_Comm::CommMeans::*;
        expose MOE::*;
        render asElementTable;
    }
}
