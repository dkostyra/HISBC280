page 50116 "HISSupplement Numbers"
{
    Caption = 'Supplement Numbers';
    PageType = List;
    SourceTable = "Supplement Number";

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
            }
        }
    }

    actions
    {
    }
}

