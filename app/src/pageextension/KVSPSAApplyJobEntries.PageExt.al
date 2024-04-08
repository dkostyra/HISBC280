pageextension 50225 "HISKVSPSAApply Job Entries" extends "KVSPSAApply Job Entries"
{
    layout
    {
        addafter(TotalCostLCY)
        {
            field("HISOverhead Level 1 (LCY)"; JobLedgerEntryAdd.OverheadLevel1LCY)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISOverhead Level 2 (LCY)"; JobLedgerEntryAdd.OverheadLevel2LCY)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISAdministrationOverhead(LCY)"; JobLedgerEntryAdd.AdministrationOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISSales Overhead (LCY)"; JobLedgerEntryAdd.SalesOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISRisk Overhead (LCY)"; JobLedgerEntryAdd.RiskOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISInterest Overhead (LCY)"; JobLedgerEntryAdd.InterestOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISTotalCostwithOverhead (LCY)"; JobLedgerEntryAdd.TotalCostwithOverheadLCY)
            {
                ApplicationArea = All;
                Editable = false;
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
