pageextension 50070 HISRecurringGeneralJournal extends "Recurring General Journal"
{
    layout
    {
        addafter("Document No.")
        {
            field("HISExternal Document No."; Rec."External Document No.") { ApplicationArea = All; }
        }
    }
}
