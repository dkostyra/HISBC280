page 50043 HISFCHistoricalAdditionData
{
    ApplicationArea = All;
    Caption = 'Historical Forecast Addition Data';
    Editable = false;
    PageType = List;
    SourceTable = HISFCHistDataAdd;
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(EntryNo; Rec.EntryNo) { }
                field(TableNo; Rec.TableNo) { }
                field(JobForecastNo; Rec.JobForecastNo) { }
                field(JobForecastLineNo; Rec.JobForecastLineNo) { }
                field(OverheadLevel1LCY; Rec.OverheadLevel1LCY) { }
                field(OverheadLevel2LCY; Rec.OverheadLevel2LCY) { }
                field(AdministrationOverheadLCY; Rec.AdministrationOverheadLCY) { }
                field(SalesOverheadLCY; Rec.SalesOverheadLCY) { }
                field(RiskOverheadLCY; Rec.RiskOverheadLCY) { }
                field(InterestOverheadLCY; Rec.InterestOverheadLCY) { }
                field(TotalCostWithOverheadLCY; Rec.TotalCostWithOverheadLCY) { }
                field(JobForecastDetailLineNo; Rec.JobForecastDetailLineNo) { }
                field(BudgetLineNo; Rec.BudgetLineNo) { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links) { }
            systempart(Notes; Notes) { }
        }
    }
}