pageextension 50188 HISPSAJobEntryChangeBudgetline extends KVSPSAJobEntryChangeBudgetline
{
    layout
    {
        addafter(TotalCostLCY)
        {
            field("HISOverhead Level 1 (LCY)"; JobLedgerEntryAdd."Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISOverhead Level 2 (LCY)"; JobLedgerEntryAdd."Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISAdministrationOverhead(LCY)"; JobLedgerEntryAdd."HISAdministrationOverhead(LCY)")
            {
                ApplicationArea = All;

            }
            field("HISSales Overhead (LCY)"; JobLedgerEntryAdd."HISSales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISRisk Overhead (LCY)"; JobLedgerEntryAdd."HISRisk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISInterest Overhead (LCY)"; JobLedgerEntryAdd."HISInterest Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISTotalCostwithOverhead (LCY)"; JobLedgerEntryAdd."HISTotalCostwithOverhead (LCY)")
            {
                ApplicationArea = All;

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

