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
        Rec.GetAdditionEntry(JobLedgerEntryAdd); //  TODO - Entry from Temp Buffer? Maybe show HISJobledgerentry add as own call.
    end;

    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
}

