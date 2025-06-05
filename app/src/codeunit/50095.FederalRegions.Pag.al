page 50095 "HISFederal Regions"
{
    ApplicationArea = All;
    Caption = 'Federal Regions';
    PageType = List;
    SourceTable = "HISFederal Region";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                }
                field(Name; Rec.Name)
                {
                }
            }
        }
    }
}
