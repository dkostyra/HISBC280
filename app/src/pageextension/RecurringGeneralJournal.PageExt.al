pageextension 50070 "HISRecurring General Journal" extends "Recurring General Journal"
{
    layout
    {
        addafter("Document No.")
        {
            field("HISExternal Document No."; Rec."External Document No.")
            {
                ApplicationArea = All;
            }
        }
    }
}

