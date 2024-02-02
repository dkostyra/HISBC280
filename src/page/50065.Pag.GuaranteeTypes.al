page 50065 "HISGuarantee Types"
{
    Caption = 'Guarantee Types';
    PageType = List;
    SourceTable = "HISGuarantee Type";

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

