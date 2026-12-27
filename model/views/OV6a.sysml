// OV-6a 운용 규칙
package View_OV6a {
    private import Views::*;

    view 'OV-6a 운용 규칙' {
        expose OA_Rules::**[@SysML::RequirementUsage];
        render asElementTable;
    }
}
