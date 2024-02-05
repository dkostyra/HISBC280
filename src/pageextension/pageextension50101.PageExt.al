#pragma implicitwith disable
pageextension 50101 HISpageextension50101 extends "Assembly Order Subform"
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
                Description = 'KVS New';
                ApplicationArea = All;
            }
            field("HISTotal Weight"; Rec."HISTotal Weight")
            {
                Description = 'KVS New';
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

