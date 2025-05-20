pageextension 50264 "HISKVSPSAZDE-Cards List" extends "KVSPSAZDE-Cards List"
{
    actions
    {
        addfirst(Reporting)
        {
            action(HISTimeCard)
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
        addfirst(Category_Report)
        {
            actionref(HISTimeCard_Promoted; HISTimeCard) { }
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
        Rec.FilterGroup(2);
        Rec.SetFilter("Shortcut Dimension 1 Code", UserSetup."HISCost Center Filter ZDE");
        Rec.FilterGroup(0);
    end;
}
