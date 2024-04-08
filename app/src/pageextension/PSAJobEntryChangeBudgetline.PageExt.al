pageextension 50188 HISPSAJobEntryChangeBudgetline extends KVSPSAJobEntryChangeBudgetline
{
    layout
    {
        addafter(TotalCostLCY)
        {
            field("HISOverhead Level 1 (LCY)"; JobLedgerEntryAdd.OverheadLevel1LCY)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISOverhead Level 2 (LCY)"; JobLedgerEntryAdd.OverheadLevel2LCY)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISAdministrationOverhead(LCY)"; JobLedgerEntryAdd.AdministrationOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISSales Overhead (LCY)"; JobLedgerEntryAdd.SalesOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISRisk Overhead (LCY)"; JobLedgerEntryAdd.RiskOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISInterest Overhead (LCY)"; JobLedgerEntryAdd.InterestOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISTotalCostwithOverhead (LCY)"; JobLedgerEntryAdd.TotalCostwithOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.GetAdditionEntry(JobLedgerEntryAdd);
    end;

    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
}
