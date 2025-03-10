pageextension 50264 "HISKVSPSAZDE-Cards List" extends "KVSPSAZDE-Cards List"
{

    actions
    {
        addfirst(Reporting)
        {
            action("HISTime Card")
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
            actionref("HISTime Card_Promoted"; "HISTime Card")
            {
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
