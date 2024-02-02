page 50023 "HISRelease Limits"
{

    Caption = 'Release Limits';
    PageType = List;
    SourceTable = "HISRelease Limit";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Limit; Rec.Limit) { }
                field("No. of Resources"; Rec."No. of Resources")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

