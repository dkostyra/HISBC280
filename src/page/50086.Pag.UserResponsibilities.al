page 50086 "HISUser Responsibilities"
{
    Caption = 'User Responsibilities';
    PageType = List;
    SourceTable = "User Responsibility";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("User ID"; "User ID")
                {
                    Visible = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Responsibility Center Name"; "Responsibility Center Name")
                {
                }
            }
        }
    }

    actions
    {
    }

    var
        gEditable: Boolean;

    [Scope('Internal')]
    procedure SetEditable(bEditable: Boolean)
    begin
        gEditable := bEditable;
        CurrPage.Editable(gEditable);
    end;
}

