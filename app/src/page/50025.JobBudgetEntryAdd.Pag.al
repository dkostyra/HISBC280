page 50025 HISJobBudgetEntryAdd
{
    ApplicationArea = All;
    Caption = 'Job Budget Addition Entries';
    Editable = false;
    PageType = List;
    SourceTable = HISJobBudgetEntryAdd;
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(EntryNo; Rec.EntryNo) { }
                field(JobNo; Rec.JobNo) { }
                field(JobBudgetName; Rec.JobBudgetName) { }
                field(VersionNo; Rec.VersionNo) { }
                field(PSPLineNo; Rec.PSPLineNo) { }
                field(LineNo; Rec.LineNo) { }
                field(SalesBudget; Rec.SalesBudget) { }
                field(OverheadLevel1LCY; Rec.OverheadLevel1LCY) { }
                field(OverheadLevel2LCY; Rec.OverheadLevel2LCY) { }
                field(AdministrationOverheadLCY; Rec.AdministrationOverheadLCY) { }
                field(SalesOverheadLCY; Rec.SalesOverheadLCY) { }
                field(RiskOverheadLCY; Rec.RiskOverheadLCY) { }
                field(InterestOverheadLCY; Rec.InterestOverheadLCY) { }
                field(TotalCostWithOhL1LCY; Rec.TotalCostWithOhL1LCY) { }
                field(TotalCostWithOhL2LCY; Rec.TotalCostWithOhL2LCY) { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links) { }
            systempart(Notes; Notes) { }
        }
    }
}
