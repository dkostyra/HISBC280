pageextension 50225 "HISKVSPSAApply Job Entries" extends "KVSPSAApply Job Entries"
{
    layout
    {
        addafter(TotalCostLCY)
        {
            field("HISOverhead Level 1 (LCY)"; JobLedgerEntryAdd."Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISOverhead Level 2 (LCY)"; JobLedgerEntryAdd."Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISAdministrationOverhead(LCY)"; JobLedgerEntryAdd."HISAdministrationOverhead(LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISSales Overhead (LCY)"; JobLedgerEntryAdd."HISSales Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISRisk Overhead (LCY)"; JobLedgerEntryAdd."HISRisk Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISInterest Overhead (LCY)"; JobLedgerEntryAdd."HISInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISTotalCostwithOverhead (LCY)"; JobLedgerEntryAdd."HISTotalCostwithOverhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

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

