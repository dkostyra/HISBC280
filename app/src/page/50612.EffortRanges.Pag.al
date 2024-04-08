page 50612 "HISEffort Ranges"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     51           created

    Caption = 'Effort Ranges';
    PageType = List;
    SourceTable = "HISEffort Range";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                ShowCaption = false;
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Sequence; Rec.Sequence) { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
            }
            systempart(Notes; Notes)
            {
            }
        }
    }
}

