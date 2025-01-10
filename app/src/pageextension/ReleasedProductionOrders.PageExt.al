pageextension 50167 "HISReleased Production Orders" extends "Released Production Orders"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Search Description")
        {
            field(HISCreatedByName; GetNameOfCreatedBy())
            {
                ApplicationArea = All;
                Caption = 'Created by Username';
            }
            field(HISModifiedByName; GetNameOfModifiedBy())
            {
                ApplicationArea = All;
                Caption = 'Modified by Username';
            }
        }
    }
    local procedure GetNameOfCreatedBy(): Text
    var
        User: Record User;
    begin
        if User.Get(rec.SystemCreatedBy) then
            exit(User."Full Name")
        else
            exit('n/a');
    end;

    local procedure GetNameOfModifiedBy(): Text
    var
        User: Record User;
    begin
        if User.Get(rec.SystemModifiedBy) then
            exit(User."Full Name")
        else
            exit('n/a');
    end;
}
