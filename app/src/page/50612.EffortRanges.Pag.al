page 50612 HISEffortRanges
{
    ApplicationArea = All;
    Caption = 'Effort Ranges';
    PageType = List;
    SourceTable = HISEffortRange;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Sequence; Rec.Sequence) { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links) { }
            systempart(Notes; Notes) { }
        }
    }
}
