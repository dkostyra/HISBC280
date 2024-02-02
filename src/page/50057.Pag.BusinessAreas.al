page 50057 "HISBusiness Areas"
{
    Caption = 'Business Areas';
    PageType = List;
    SourceTable = "HISBusiness Area";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
    }

    actions
    {
    }
}

