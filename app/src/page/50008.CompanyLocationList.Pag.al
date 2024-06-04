page 50008 "HISCompany Location List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Company Location List';
    CardPageId = "HISCompany Location Card";
    Editable = false;
    PageType = List;
    SourceTable = "HISCompany Location";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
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
            systempart(Links; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes)
            {
                Visible = false;
            }
        }
    }
}
