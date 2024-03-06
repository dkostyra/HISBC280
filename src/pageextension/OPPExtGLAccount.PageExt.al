#pragma implicitwith disable
pageextension 50633 "HISOPP Ext. G/L Account" extends "OPP Ext. G/L Account"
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
        addafter("OPP Acc. Schedule Line 3")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore
