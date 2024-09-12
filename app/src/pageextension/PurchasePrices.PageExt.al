#pragma warning disable AL0432 // TODO DaKo New PreisLogic move Action to new Page
pageextension 50149 "HISPurchase Prices" extends "Purchase Prices"
#pragma warning restore AL0432 
{
    actions
    {
        addfirst(processing)
        {
            action("HISExcel Export/Import")
            {
                ApplicationArea = All;
                Caption = 'Excel Import/Export';
                Image = Excel;

                trigger OnAction()
                var
                    ExcelMapHeader: Record "HISExcel Mapping Header";
                begin
#pragma warning disable AL0432 
                    ExcelMapHeader.RunExcelDefinition(Page::"Purchase Prices");
#pragma warning restore AL0432 
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("HISExcel Export/Import_Promoted"; "HISExcel Export/Import")
            {
            }
        }
    }
}
