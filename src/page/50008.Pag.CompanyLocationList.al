page 50008 "HISCompany Location List"
{
    ApplicationArea = All;
    Caption = 'Company Location List';
    CardPageId = "HISCompany Location Card";
    Editable = false;
    PageType = List;
    SourceTable = "HISCompany Location";

    layout
    {
        area(Content)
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
        area(FactBoxes)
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
}
