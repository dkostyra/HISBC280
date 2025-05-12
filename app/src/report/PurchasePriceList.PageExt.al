pageextension 50094 "HISPurchase Price List" extends "Purchase Price List"
{
    actions
    {
        addfirst(Processing)
        {
            action("Excel Export/Import")
            {
                Caption = 'Excel Export/Import';
                Image = Excel;
                ApplicationArea = All;
                trigger OnAction()
                var
                    ExcelMappingHeader: Record "HISExcel Mapping Header";
                begin
                    ExcelMappingHeader.RunExcelDefinition(Page::"Purchase Price List");
                end;
            }
        }
    }
}
