page 50505 HISJobLossReasons
{
    ApplicationArea = All;
    Caption = 'Job Loss Reasons';
    PageType = List;
    SourceTable = HISJobLossReason;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links) { }
            systempart(Notes; Notes) { }
        }
    }
}

