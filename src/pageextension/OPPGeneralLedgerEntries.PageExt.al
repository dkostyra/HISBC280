#pragma implicitwith disable
pageextension 50630 "HISOPP General Ledger Entries" extends "OPP General Ledger Entries"
{
    // #1..8
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     51           New Field Effort Type
    layout
    {
        addafter("Default IC Partner G/L Acc. No")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS ';
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore
