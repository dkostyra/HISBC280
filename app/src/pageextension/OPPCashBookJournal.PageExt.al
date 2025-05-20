pageextension 50629 "HISOPP Cash Book Journal" extends "OPP Cash Book Journal"
{
    layout
    {
        addafter("Bill-to/Pay-to No.")
        {
            field("HISBudget Line No."; Rec."KVSPSABudget Line No.")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter(Comment)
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
                    ExcelMappingHeader.RunExcelDefinition(Page::"General Journal");
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref(HISExcelExportImport_Promoted; HISExcelExportImport) { }
        }
    }
}
