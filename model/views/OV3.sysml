// OV-3 교환 매트릭스
package View_OV3 {
    private import Views::*;
    private import DoDAF_Meta::*;

    view 'OV-3 교환 매트릭스' {
        doc /* 보내는 쪽과 받는 쪽은 flow와 OA_Allocation을 이어서 채운다. */
        expose OA_Exchange::**[@ExchangeInfo];
        render asElementTable;
    }
}
