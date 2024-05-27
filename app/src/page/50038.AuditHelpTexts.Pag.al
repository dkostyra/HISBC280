page 50038 "HISAudit Help Texts"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Audit Help Text';
    Editable = false;
    PageType = List;
    SourceTable = "HISAudit Code";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field(Question; Rec.Question) { }
                field("Help Text"; Rec."Help Text") { }
            }
        }
    }
}
