page 50065 "HISGuarantee Types"
{
    ApplicationArea = All;
    Caption = 'Guarantee Types';
    PageType = List;
    SourceTable = "HISGuarantee Type";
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
    }
}
