page 50074 "HISContact Industry Group Sub"
{
    Caption = 'Contact Industry Group Sub';
    PageType = ListPart;
    SourceTable = "Contact Industry Group";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Industry Group Code"; "Industry Group Code")
                {
                }
                field("Industry Group Description"; "Industry Group Description")
                {
                }
                field(Description; Description)
                {
                }
                field("Contact No."; "Contact No.")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

