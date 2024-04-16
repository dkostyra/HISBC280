pageextension 50004 "HISChart of Accounts" extends "Chart of Accounts"
{
    layout
    {
        addafter("Default IC Partner G/L Acc. No")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Caption = 'Effort Type Code';
                Visible = false;
            }
            field("HISSearch Name"; Rec."Search Name")
            {
                ApplicationArea = All;
                Caption = 'Search Name';
            }
        }
    }
}

