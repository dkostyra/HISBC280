#pragma implicitwith disable
pageextension 50098 HISpageextension50098 extends "Chart of Accounts Overview"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     51           New Field Effort Type
    layout
    {
        addafter("Budgeted Amount")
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

#pragma implicitwith restore

