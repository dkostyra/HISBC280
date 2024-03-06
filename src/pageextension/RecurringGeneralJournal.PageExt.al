#pragma implicitwith disable
pageextension 50070 "HISRecurring General Journal" extends "Recurring General Journal"
{
    // #1..9
    //
    //
    // HIS.DAKO  New Field Ext. Document No."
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

#pragma implicitwith restore
