#pragma implicitwith disable
pageextension 50097 "HISChart of Accounts (G/L)" extends "Chart of Accounts (G/L)"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     51           New Field Effort Type
    layout
    {
        addafter("Consol. Credit Acc.")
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
