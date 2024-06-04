page 50070 "Insurance Scopes of Coverage"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Insurance Scopes of Coverage';
    PageType = List;
    SourceTable = "HISInsurance Scope of Coverage";
    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Sum; Rec.Sum) { }
            }
        }
    }
}
