#pragma implicitwith disable
page 71168 "HISSingle Allowance Entries"
{
    ApplicationArea = All;
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         14.02.12 sk     created

    Caption = 'Single Allowance Entries';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "HISSingle Allowance Entry";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Posting Date"; Rec."Posting Date") { }
                field(Amount; Rec.Amount) { }
                field("Remaining Amount"; Rec."Remaining Amount") { }
                field("Query Code"; Rec."Query Code") { }
                field("Customer Ledger Entry No."; Rec."Customer Ledger Entry No.") { }
                field("Allowance %"; Rec."Allowance %") { }
                field("G/L Entry No."; Rec."G/L Entry No.") { }
                field(Cancellation; Rec.Cancellation) { }
                field(Cancelled; Rec.Cancelled) { }
            }
        }
    }
}

#pragma implicitwith restore
