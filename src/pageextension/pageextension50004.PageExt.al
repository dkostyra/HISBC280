#pragma implicitwith disable
pageextension 50004 HISpageextension50004 extends "Chart of Accounts"
{
    // #1..37
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     51           New Field Effort Type
    //                                      New Field "Search Name"
    layout
    {
        addafter("Default IC Partner G/L Acc. No")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
                Caption = 'Effort Type Code';
            }
            field("HISSearch Name"; Rec."Search Name")
            {
                Description = 'KVS New';
                Caption = 'Search Name';
            }
        }
    }
}

#pragma implicitwith restore

