#pragma warning disable AL0432 // TODO: - New PreisLogic
pageextension 50149 "HISPurchase Prices" extends "Purchase Prices"
#pragma warning restore AL0432 // TODO: - New PreisLogic
{
    actions
    {
        addfirst(Processing)
        {
            action("HISExcel Export/Import")
            {
                ApplicationArea = All;
                Caption = 'Excel Import/Export';
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    irExcelMapHeader: Record "HISExcel Mapping Header";
                    iExcelMapList: Page "HISExcel Mapping List";
                    TextErrExcelMap: Label 'No Excel Import/Export Definition found';
                begin
                    // HIS200.DAKO++
                    irExcelMapHeader.FilterGroup(2);
#pragma warning disable AL0432 // TODO: - New PreisLogic
                    irExcelMapHeader.SetRange("Page ID", Page::"Purchase Prices");
#pragma warning restore AL0432 // TODO: - New PreisLogic
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    irExcelMapHeader.FilterGroup(0);
                    if not irExcelMapHeader.FindFirst() then
                        Error(TextErrExcelMap);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal();
                    // HIS200.DAKO--
                end;
            }
        }
    }
}
