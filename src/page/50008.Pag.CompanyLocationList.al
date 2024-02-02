page 50008 "HISCompany Location List"
{
    Caption = 'Company Location List';
    CardPageID = "HISCompany Location Card";
    Editable = false;
    PageType = List;
    SourceTable = "HISCompany Location";

    layout
    {
        area(content)
        {
            repeater(Control50005)
            {
                ShowCaption = false;
                field("Code"; Rec.Code) { }
                field(Name; Rec.Name) { }
                field(Address; Rec.Address)
                {
                    Visible = false;
                }
                field(City; Rec.City)
                {
                    Visible = false;
                }
                field("Post Code"; Rec."Post Code")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control50001; Links)
            {
                Visible = false;
            }
            systempart(Control50000; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

