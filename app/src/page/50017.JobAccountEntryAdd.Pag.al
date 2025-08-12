page 50017 HISJobAccountEntryAdd
{
    ApplicationArea = All;
    Caption = 'Job Account Addition Entries';
    Editable = false;
    PageType = List;
    SourceTable = HISJobAccountEntryAdd;
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(EntryNo; Rec.EntryNo) { }
                field(JobNo; Rec.JobNo) { }
                field("Date"; Rec."Date") { }
                field(JobBudgetName; Rec.JobBudgetName) { }
                field(Active; Rec.Active) { }
                field(JobAccountNo; Rec.JobAccountNo) { }
                field(SalesJobAccountNo; Rec.SalesJobAccountNo) { }
                field(GlobalDimension1Code; Rec.GlobalDimension1Code) { }
                field(GlobalDimension2Code; Rec.GlobalDimension2Code) { }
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
