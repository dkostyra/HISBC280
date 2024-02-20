pageextension 50239 HISpageextension50239 extends "KVSPSAHR Cockpit"
{
    // #1..13
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     59           Effort Type Inserted
    layout
    {
        addafter("Employee Creation UserID")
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
