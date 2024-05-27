page 50077 "HISInsurance Scope of Cov. Sub"
{
    ApplicationArea = All;
    UsageCategory = None;
    AutoSplitKey = true;
    Caption = 'Insurance Scope of Cov. Sub';
    PageType = ListPart;
    SourceTable = "HISInsurance Scope of Coverage";
    SourceTableView = sorting(Code, "Line No.");

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field(Description; Rec.Description) { }
                field(Sum; Rec.Sum) { }
            }
        }
    }
}
