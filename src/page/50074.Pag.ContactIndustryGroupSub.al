#pragma implicitwith disable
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
                field("Industry Group Code"; Rec."Industry Group Code") { }
                field("Industry Group Description"; Rec."Industry Group Description") { }
                field("Contact Name"; Rec."Contact Name") { }
                field("Contact No."; Rec."Contact No.")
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

#pragma implicitwith restore

