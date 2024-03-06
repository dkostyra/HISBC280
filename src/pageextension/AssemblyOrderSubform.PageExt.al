#pragma implicitwith disable
pageextension 50101 "HISAssembly Order Subform" extends "Assembly Order Subform"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     920          Insert fields "Net Weight","Total Weight"
    layout
    {
        addafter("Appl.-from Item Entry")
        {
            field("HISNet Weight"; Rec."HISNet Weight")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISTotal Weight"; Rec."HISTotal Weight")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
