#pragma implicitwith disable
pageextension 50004 "HISChart of Accounts" extends "Chart of Accounts"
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
                ApplicationArea = All;
                Caption = 'Effort Type Code';
                Description = 'KVS New';
                Visible = false;
            }
            field("HISSearch Name"; Rec."Search Name")
            {
                ApplicationArea = All;
                Caption = 'Search Name';
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
