page 50070 "Insurance Scopes of Coverage"
{
    PageType = List;
    SourceTable = "Insurance Scope of Coverage";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Sum; Sum)
                {
                }
            }
        }
    }

    actions
    {
    }
}

