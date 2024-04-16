page 50005 HISJobLedgerEntryAdd
{
    ApplicationArea = All;
    Caption = 'Job Ledger Addition Entries';
    Editable = false;
    PageType = List;
    SourceTable = HISJobLedgerEntryAdd;
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(EntryNo; Rec.EntryNo)
                {
                }
                field(JobNo; Rec.JobNo)
                {
                }
                field(PostingDate; Rec.PostingDate)
                {
                }
                field(GlobalDimension1Code; Rec.GlobalDimension1Code)
                {
                }
                field(GlobalDimension2Code; Rec.GlobalDimension2Code)
                {
                }
                field(EntryType; Rec.EntryType)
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
                field(TotalCostwithOverheadLCY; Rec.TotalCostwithOverheadLCY)
                {
                }
                field(BudgetLineNo; Rec.BudgetLineNo)
                {
                }
                field(JobAccountNo; Rec.JobAccountNo)
                {
                }
                field(WorkPackageCode; Rec.WorkPackageCode)
                {
                }
                field(PhaseCode; Rec.PhaseCode)
                {
                }
                field(TaskCode; Rec.TaskCode)
                {
                }
                field(StepCode; Rec.StepCode)
                {
                }
                field(ADVDepositCode; Rec.ADVDepositCode)
                {
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                }
                field(SystemId; Rec.SystemId)
                {
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                }
            }
        }
    }
}
