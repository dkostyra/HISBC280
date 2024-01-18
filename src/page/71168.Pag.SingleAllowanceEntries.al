page 71168 "HISSingle Allowance Entries"
{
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
    SourceTable = "Single Allowance Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Posting Date"; "Posting Date")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Remaining Amount"; "Remaining Amount")
                {
                }
                field("Query Code"; "Query Code")
                {
                }
                field("Customer Ledger Entry No."; "Customer Ledger Entry No.")
                {
                }
                field("Allowance %"; "Allowance %")
                {
                }
                field("G/L Entry No."; "G/L Entry No.")
                {
                }
                field(Cancellation; Cancellation)
                {
                }
                field(Cancelled; Cancelled)
                {
                }
            }
        }
    }

    actions
    {
    }
}

