// SV-4 시스템 기능
package View_SV4 {
    private import Views::*;

    view 'SV-4 시스템 기능' {
        expose SYS_Behavior::**;
        expose SYS_Allocation::**[@SysML::AllocationUsage];
        render asElementTable;
    }
}
