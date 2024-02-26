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
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
    }
}
