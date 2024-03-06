#pragma implicitwith disable
pageextension 50227 "HISKVSPSAJob Template List" extends "KVSPSAJob Template List"
{
    // #1..33
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     39           New Field "Outline Agreement No."
    layout
    {
        addafter(NoSeries)
        {
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore
