pageextension 50246 "HISKVSPSAZDE-Card" extends "KVSPSAZDE-Card"
{
    actions
    {
        addfirst(Reporting)
        {
            action(HISPrintTimeCard)
            {
                ApplicationArea = All;
                Caption = 'Time Card';
                Image = "Report";
                trigger OnAction()
                begin
                    Rec.PrintTVCard();
                end;
            }
            action(HISPrintJobLedgerEntries)
            {
                ApplicationArea = All;
                Caption = 'Job Ledger Entries';
                Image = "Report";

                trigger OnAction()
                begin
                    Rec.PrintJobEntryPerEmployee();
                end;
            }
            action(HISPrintJobTimeEntries)
            {
                ApplicationArea = All;
                Caption = 'Job Time Entries';
                Image = "Report";

                trigger OnAction()
                begin
                    Rec.PrintJobTimeEntryPerEmployee();
                end;
            }
        }
        addlast(Promoted)
        {
            group(HISReports)
            {
                Caption = 'Reports';
                actionref(HISPrintTimeCardPromoted; HISPrintTimeCard) { }
                actionref(HISPrintJobLedgerEntriesPromoted; HISPrintJobLedgerEntries) { }
                actionref(HISPrintJobTimeEntriesPromoted; HISPrintJobTimeEntries) { }
            }
        }
    }
    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        if not UserSetup.Get(UserId) then
            exit;
        if UserSetup."HISCost Center Filter ZDE" = '' then
            exit;
        rec.FilterGroup(2);
        rec.SetFilter("Shortcut Dimension 1 Code", UserSetup."HISCost Center Filter ZDE");
        rec.FilterGroup(0);

    end;
}
