page 50025 HISJobBudgetEntryAdd
{
    ApplicationArea = All;
    Caption = 'Job Budget Addition Entries';
    PageType = List;
    editable = false;
    SourceTable = HISJobBudgetEntryAdd;
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(EntryNo; Rec.EntryNo)
                {
                }
                field(JobNo; Rec.JobNo)
                {
                }
                field(JobBudgetName; Rec.JobBudgetName)
                {
                }
                field(VersionNo; Rec.VersionNo)
                {
                }
                field(PSPLineNo; Rec.PSPLineNo)
                {
                }
                field(LineNo; Rec.LineNo)
                {
                }
                field(SalesBudget; Rec.SalesBudget)
                {
                }
                field(OverheadLevel1LCY; Rec.OverheadLevel1LCY)
                {
                }
                field(OverheadLevel2LCY; Rec.OverheadLevel2LCY)
                {
                }
                field(AdministrationOverheadLCY; Rec.AdministrationOverheadLCY)
                {
                }
                field(SalesOverheadLCY; Rec.SalesOverheadLCY)
                {
                }
                field(RiskOverheadLCY; Rec.RiskOverheadLCY)
                {
                }
                field(InterestOverheadLCY; Rec.InterestOverheadLCY)
                {
                }
                field(TotalCostWithOverheadLCY; Rec.TotalCostWithOverheadLCY)
                {
                }
            }
        }
    }
}
