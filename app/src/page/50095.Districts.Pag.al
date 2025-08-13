page 50095 HISDistricts
{
    ApplicationArea = All;
    Caption = 'Districts';
    Editable = true;
    PageType = List;
    SourceTable = HISDistrict;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code") { }
                field(Name; Rec.Name) { }
                field(County; Rec.County) { }
            }
        }
    }
}
