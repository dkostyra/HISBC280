pageextension 50179 HISKVSPSAJobTimeJournal extends "KVSPSAJob-Time Journal"
{
    layout
    {
        addlast(RepeaterControl)
        {
            field("HISShortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code") { ApplicationArea = All; }
            field("HISShortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code") { ApplicationArea = All; }
        }
    }
    actions
    {
        addlast(FunctionGrp)
        {
            action(HISKWPImport)
            {
                ApplicationArea = All;
                Caption = 'KWP Import';
                Image = Import;

                trigger OnAction()
                var
                    DatevJobTimeImport: XmlPort "HISDatev Job Time Import";
                begin
                    DatevJobTimeImport.SetJournal(Rec."Journal Template Name", Rec."Journal Batch Name");
                    DatevJobTimeImport.Run();
                end;
            }
            action(HISExcelExportImport)
            {
                ApplicationArea = All;
                Caption = 'Excel Export/Import';
                Image = Excel;
                trigger OnAction()
                var
                    ExcelMappingHeader: Record "HISExcel Mapping Header";
                begin
                    ExcelMappingHeader.RunExcelDefinition(Page::"KVSPSAJob-Time Journal");
                end;
            }
        }
    }
}