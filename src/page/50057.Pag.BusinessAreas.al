page 50057 "HISBusiness Areas"
{
    ApplicationArea = All;
    Caption = 'Business Areas';
    PageType = List;
    SourceTable = "HISBusiness Area";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
    }
}
