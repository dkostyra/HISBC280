pageextension 50040 "HISJob Ledger Entries Preview" extends "Job Ledger Entries Preview"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     54           Add New Fields:
    //                                       - Overhead Level 1 (LCY)
    //                                       - Overhead Level 2 (LCY)
    //                                       - Administration Overhead (LCY)
    //                                       - Sales Overhead (LCY)
    //                                       - Risk Overhead (LCY)
    //                                       - Interest Overhead (LCY)
    //                                       - Total Cost with Overhead (LCY)
    layout
    {
        addafter("Total Cost (LCY)")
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
        Rec.GetAdditionEntry(JobLedgerEntryAdd); //  TODO - Entry from Temp Buffer? Maybe show HISJobledgerentry add as own call.
    end;

    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
}
