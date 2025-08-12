page 50070 HISInsuranceScopesOfCoverage
{
    ApplicationArea = All;
    Caption = 'Insurance Scopes of Coverage';
    PageType = List;
    SourceTable = "HISInsurance Scope of Coverage";
    UsageCategory = Administration;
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
