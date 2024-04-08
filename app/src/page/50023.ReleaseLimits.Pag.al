page 50023 "HISRelease Limits"
{
    ApplicationArea = All;
    Caption = 'Release Limits';
    PageType = List;
    SourceTable = "HISRelease Limit";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Code"; Rec.Code) { }
                field(Limit; Rec.Limit) { }
                field("No. of Resources"; Rec."No. of Resources")
                {
                    Editable = false;
                }
            }
        }
    }
}
