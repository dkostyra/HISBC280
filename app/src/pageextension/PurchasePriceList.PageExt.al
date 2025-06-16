pageextension 50094 "HISPurchase Price List" extends "Purchase Price List"
{
    actions
    {
        addfirst(Processing)
        {
            action(HISExcelExportImport)
            {
                ApplicationArea = All;
                Caption = 'Excel Export/Import';
                Image = Excel;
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
