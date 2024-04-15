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
        area(content)
        {
            repeater(General)
            {
                field("Entry No."; Rec.EntryNo)
                {
                }
                field("Job No."; Rec.JobNo)
                {
                }
                field("Date"; Rec."Date")
                {
                }
                field("Job Budget Name"; Rec.JobBudgetName)
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Job Account No."; Rec.JobAccountNo)
                {
                }
                field("Sales Job Account No."; Rec.SalesJobAccountNo)
                {
                }
                field("Global Dimension 1 Code"; Rec.GlobalDimension1Code)
                {
                }
                field("Global Dimension 2 Code"; Rec.GlobalDimension2Code)
                {
                }
                field("HISOverhead Level 1 (LCY)"; Rec.HISOverheadLevel1LCY)
                {
                }
                field("HISOverhead Level 2 (LCY)"; Rec.HISOverheadLevel2LCY)
                {
                }
                field("HISAdministrationOverhead(LCY)"; Rec.HISAdministrationOverheadLCY)
                {
                }
                field("HISSales Overhead (LCY)"; Rec.HISSalesOverheadLCY)
                {
                }
                field("HISRisk Overhead (LCY)"; Rec.HISRiskOverheadLCY)
                {
                }
                field("HISInterest Overhead (LCY)"; Rec.HISInterestOverheadLCY)
                {
                }
                field("HISTotalCostwithOverhead (LCY)"; Rec.HISTotalCostWithOverheadLCY)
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
