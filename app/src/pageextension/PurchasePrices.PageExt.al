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
                begin
#pragma warning disable AL0432 // TODO: - New PreisLogic                    
                    irExcelMapHeader.RunExcelDefinition(Page::"Purchase Prices");
#pragma warning restore AL0432 // TODO: - New PreisLogic                    
                end;
            }
        }
    }
}
