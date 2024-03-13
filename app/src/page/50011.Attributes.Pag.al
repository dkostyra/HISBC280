page 50011 HISAttributes
{
    ApplicationArea = All;
    Caption = 'Attributes';
    PageType = List;
    SourceTable = HISAttribute;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field("Description 2"; Rec."Description 2") { }
            }
        }
    }
}
