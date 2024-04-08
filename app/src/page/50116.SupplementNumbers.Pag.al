page 50116 HISSupplementNumbers
{
    ApplicationArea = All;
    Caption = 'Supplement Numbers';
    PageType = List;
    SourceTable = HISSupplementNumber;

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
    }
}

