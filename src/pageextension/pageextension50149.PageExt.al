pageextension 50149 HISpageextension50149 extends "Purchase Prices"
{
    actions
    {
        addafter(CopyPrices)
        {
            action("HISExcel Export/Import")
            {
                Caption = 'Excel Import/Export';
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                var
                    irExcelMapHeader: Record "HISExcel Mapping Header";
                    iExcelMapList: Page "HISExcel Mapping List";
                    TextErrExcelMap: Label 'No Excel Import/Export Definition found';
                begin
                    // HIS200.DAKO++
                    irExcelMapHeader.FilterGroup(2);
                    irExcelMapHeader.SetRange("Page ID", PAGE::"Purchase Prices");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    irExcelMapHeader.FilterGroup(0);
                    if not irExcelMapHeader.FindFirst then
                        Error(TextErrExcelMap);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal;
                    // HIS200.DAKO--
                end;
            }
        }
    }
}

