page 50011 HISAttributes
{

    Caption = 'Attributes';
    PageType = List;
    SourceTable = HISAttribute;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field("Description 2"; Rec."Description 2") { }
            }
        }
    }

    actions
    {
    }
}

