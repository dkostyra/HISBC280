page 50017 HISJobAccountEntryAdd
{
    ApplicationArea = All;
    Caption = 'Job Account Addition Entry';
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
                field(HISOverheadLevel1LCY; Rec.HISOverheadLevel1LCY) { }
                field(HISOverheadLevel2LCY; Rec.HISOverheadLevel2LCY) { }
                field(HISAdministrationOverheadLCY; Rec.HISAdministrationOverheadLCY) { }
                field(HISSalesOverheadLCY; Rec.HISSalesOverheadLCY) { }
                field(HISRiskOverheadLCY; Rec.HISRiskOverheadLCY) { }
                field(HISInterestOverheadLCY; Rec.HISInterestOverheadLCY) { }
                field(HISTotalCostWithOverheadLCY; Rec.HISTotalCostWithOverheadLCY) { }
                field(SystemCreatedAt; Rec.SystemCreatedAt) { }
                field(SystemCreatedBy; Rec.SystemCreatedBy) { }
                field(SystemId; Rec.SystemId) { }
                field(SystemModifiedAt; Rec.SystemModifiedAt) { }
                field(SystemModifiedBy; Rec.SystemModifiedBy) { }
            }
        }
    }
}
