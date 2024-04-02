pageextension 50629 "HISOPP Cash Book Journal" extends "OPP Cash Book Journal"
{
    // #1..8
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     767          Feld "Budget Line No." inserted (by Customer)
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS266  2021-05-25  DAKO    200050621    New Page Action "Exel Import/Export"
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
