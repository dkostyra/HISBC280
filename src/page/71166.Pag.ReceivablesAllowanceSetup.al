page 71166 "HISReceivables Allowance Setup"
{
    ApplicationArea = All;
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         14.02.12 sk     created

    Caption = 'Receivables Allowance Setup';
    Editable = true;
    PageType = Card;

    layout
    {
        area(Content)
        {
            field("Report Selection"; ReportSelection)
            {
                Caption = 'Report Selection';
                OptionCaption = 'General Allowance,Aging Report';

                trigger OnValidate()
                begin
                    if ReportSelection = ReportSelection::"General Allowance" then
                        ReportID := 71166;
                    if ReportSelection = ReportSelection::"Aging Report" then
                        ReportID := 120;
                end;
            }
            field("Report ID"; ReportID)
            {
                Caption = 'Report ID';
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Setup)
            {
                Caption = 'Ent&ry';
                action("Query Codes")
                {
                    Caption = 'Query Codes';
                    Image = ListPage;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = page "HISQuery Codes";
                    ShortcutKey = 'Shift+Ctrl+D';
                }
                action("Report Periods")
                {
                    Caption = 'Report Periods';
                    Image = Period;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunPageOnRec = false;

                    trigger OnAction()
                    begin
                        ReportPeriod.SetRange("Use for report", ReportID);
                        ReportPeriods.SetTableView(ReportPeriod);
                        ReportPeriods.Run();
                    end;
                }
                action("Gen. Allowance Matrix")
                {
                    Caption = 'Gen. Allowance Matrix';
                    Image = ShowMatrix;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        MatrixForm: Page "HISGeneral Allowance Matrix";
                    begin
                        if ReportID <> 71166 then
                            Error(C_GL001);
                        Clear(MatrixForm);
                        ReportPeriod.SetRange("Use for report", ReportID);
                        MatrixForm.Load(MatrixColumnCaptions, MatrixRecords, ReportID, ReportPeriod.Count);
                        MatrixForm.RunModal();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        ReportSelection := ReportSelection::"General Allowance";
        ReportID := 71166;
    end;

    var
        MatrixRecords: array[12] of Record "HISReport Period";
        ReportPeriod: Record "HISReport Period";
        ReportPeriods: Page "HISReport Periods";
        ReportID: Integer;
        C_GL001: Label 'Matrix can only be opened for General Allowance.';
        ReportSelection: Option "General Allowance","Aging Report";
        MatrixColumnCaptions: array[12] of Text[1024];
}
