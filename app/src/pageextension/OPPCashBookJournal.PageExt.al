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
                Description = 'KVS New';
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
                Description = 'HIS New';
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    irExcelMappingHeader: Record "HISExcel Mapping Header";
                    iExcelMappingList: Page "HISExcel Mapping List";
                begin
                    // HIS200.DAKO++
                    irExcelMappingHeader.FilterGroup(0);
                    irExcelMappingHeader.SetRange("Page ID", Page::"General Journal");
                    irExcelMappingHeader.SetRange(Status, irExcelMappingHeader.Status::Released);
                    irExcelMappingHeader.FilterGroup(2);
                    if not irExcelMappingHeader.FindFirst() then
                        Error(C_HIS_NoExcelMapSetupFoundErr);
                    iExcelMappingList.SetTableView(irExcelMappingHeader);
                    iExcelMappingList.RunModal();
                    // HIS200.DAKO--
                end;
            }
        }
    }

    var
        C_HIS_NoExcelMapSetupFoundErr: Label 'No Excel Import/Export Definition found.';
}
