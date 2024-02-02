#pragma implicitwith disable
page 50086 "HISUser Responsibilities"
{
    Caption = 'User Responsibilities';
    PageType = List;
    SourceTable = "HISUser Responsibility";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("User ID"; Rec."User ID")
                {
                    Visible = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center") { }
                field("Responsibility Center Name"; Rec."Responsibility Center Name") { }
            }
        }
    }

    actions
    {
    }

    var
        gEditable: Boolean;

    internal procedure SetEditable(bEditable: Boolean)
    begin
        gEditable := bEditable;
        CurrPage.Editable(gEditable);
    end;
}

#pragma implicitwith restore

