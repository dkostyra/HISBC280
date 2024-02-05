pageextension 50034 HISpageextension50034 extends "Resource Groups"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     51           New Field Effort Type
    layout
    {
        addafter(Name)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
                ApplicationArea = All;
            }
        }
    }
}

