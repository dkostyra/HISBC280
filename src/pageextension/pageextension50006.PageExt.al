#pragma implicitwith disable
pageextension 50006 HISpageextension50006 extends "G/L Account List"
{
    // #1..30
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     51           New Field Effort Type
    layout
    {
        addafter("Default Deferral Template Code")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore
