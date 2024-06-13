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
            action("HISExcel Export/Import")
            {
                ApplicationArea = All;
                Caption = 'Excel Export/Import';
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ExcelMappingHeader: Record "HISExcel Mapping Header";
                begin
                    ExcelMappingHeader.RunExcelDefinition(Page::"General Journal");
                end;
            }
        }
    }

    var
        C_HIS_NoExcelMapSetupFoundErr: Label 'No Excel Import/Export Definition found.';
}
