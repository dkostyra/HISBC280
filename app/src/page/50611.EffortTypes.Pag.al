page 50611 HISEffortTypes
{
    ApplicationArea = All;
    Caption = 'Project Effort Types';
    PageType = List;
    SourceTable = HISEffortType;
    UsageCategory = Administration;


    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                ShowCaption = false;
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field("Effort Source"; Rec."Effort Source") { }
                field(Sequence; Rec.Sequence) { }
                field("Print Amount Only"; Rec."Print Amount Only")
                {
                    ToolTip = 'Is used mainly for the purpose of hiding the travel costs quantities/prices.';
                }
                field("Use Diff. in Rem Budget"; Rec."Use Diff. in Rem Budget") { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links) { }
            systempart(Notes; Notes) { }
        }
    }
}
