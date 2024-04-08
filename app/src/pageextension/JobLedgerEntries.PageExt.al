pageextension 50039 "HISJob Ledger Entries" extends "Job Ledger Entries"
{
    // #1..17
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     39           Add "Outline Agreement No."
    //                         54           Add New Fields:
    //                                       - 50500 Overhead Level 1 (LCY) (Decimal)
    //                                       - 50501 Overhead Level 2 (LCY) (Decimal)
    //                                       - 50502 Administration Overhead (LCY) (Decimal)
    //                                       - 50503 Sales Overhead (LCY) (Decimal)
    //                                       - 50504 Risk Overhead (LCY) (Decimal)
    //                                       - 50505 Interest Overhead (LCY) (Decimal)
    //                                       - 50510 Total Cost with Overhead (LCY) (Decimal)
    //                         Adhoc        Job Account No., Gen. Bus. / Gen. Prod. Posting Group Editable No
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS219  2021-03-02  DAKO    200046106    New Field "Price Source Document No."
    layout
    {
        modify("Gen. Bus. Posting Group")
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        modify("Gen. Prod. Posting Group")
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        addafter("Gen. Prod. Posting Group")
        {
            field("HISJob Account No."; Rec."KVSPSAJob Account No.")
            {
                ApplicationArea = All;

            }
        }
        addafter("Job Posting Group")
        {
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;

            }
        }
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
        addafter("Ledger Entry No.")
        {
            field("HISPrice Source Document No."; Rec."HISPrice Source Document No.")
            {
                ApplicationArea = All;

            }
        }
    }
    actions
    {
        addafter("&Navigate")
        {
            action("HISRecord Count")
            {
                ApplicationArea = All;
                Caption = 'Record Count';
                Image = Questionaire;

                trigger OnAction()
                var
                    NoOfRecordsMsg: Label 'No. of Records in Filter %1: %2';
                begin
                    Message(NoOfRecordsMsg, Rec.GetFilters, Rec.Count);
                end;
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

