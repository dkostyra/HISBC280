page 50106 "HISTransfer Comment Sheet"
{
    PageType = ListPart;
    SourceTable = "HISTransfer Comment";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comment';
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = All;
                    caption = 'Position';
                }
            }
        }
    }
}
