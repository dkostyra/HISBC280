tableextension 50039 "HISJob Ledger Entry" extends "Job Ledger Entry"
{
    // #1..63
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     39           Add "Outline Agreement No."
    //                         54           Add New Fields:
    //                                       - 50500 Overhead Level 1 (LCY) (Decimal)
    //                                       - 50501 Overhead Level 2 (LCY) (Decimal)
    //                                       - 50502 Administration Overhead (LCY) (Decimal)
    //                                       - 50503 Sales Overhead (LCY) (Decimal)
    //                                       - 50504 Risk Overhead (LCY) (Decimal)
    //                                       - 50505 Interest Overhead (LCY) (Decimal)
    //                                       - 50510 Total Cost with Overhead (LCY) (Decimal)
    //                                       (Also added for SIFT-Fields) in KEy: Job No.,Entry Type,Posting Date,Work Package Code,Phase Code,Task Code,Step Code,Budget Line No.
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         1108/Mails   New Keys:
    //                                       - Outline Agreement No, Entry Type
    //                                       - Outline Agreement No, Work PAckage Code, Entry Type
    //                                       - Job No.,Entry Type,Posting Date,Work Package Code,Phase Code,Task Code,Step Code,Advance,Prepayment Received/Payed,Prepayment Closing,Clear unreal. Advance
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS219  2021-03-02  DAKO    200046106    New Field "Price Source Document No."
    fields
    {
        field(50000; "HISPrice Source Document No."; Code[20])
        {
            Caption = 'Price Source Document No.';
            DataClassification = CustomerContent;
            Description = 'HIS219.DAKO';
            TableRelation = "Purch. Inv. Header";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50001; "HISCommission Posted"; Boolean)
        {
            Caption = 'Commission Posted';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50002; "HISPosted Purch. Inv. No."; Code[20])
        {
            CalcFormula = lookup("KVSPSAPurch. Inv. Ledger Entry"."Document No." where("Entry No." = field("KVSPSAPurch. Inv. Ledg. Entry")));
            Caption = 'Posted Purch. Inv. No.';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50800; "HISOutline Agreement No."; Code[20])
        {
            Caption = 'Outline Agreement No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "HISOutline Agreement";
        }
    }
    keys
    {
        key(HISKey1; "HISOutline Agreement No.")
        {
            //SumIndexFields = "Total Price (LCY)";
        }
        // key(Key2; "Outline Agreement No.", "Work Package Code", "Entry No.")
        // {
        //     SumIndexFields = "Total Cost (LCY)";
        // }
    }
    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobLedgerEntryAdd, 'I')]
    internal procedure GetAdditionEntry(var JobLedgerEntryAdd: Record HISJobLedgerEntryAdd);
    begin
        if JobLedgerEntryAdd.Get(Rec."Entry No.") then
            exit;
        JobLedgerEntryAdd.Init();
        JobLedgerEntryAdd.EntryNo := Rec."Entry No.";
        JobLedgerEntryAdd.EntryType := Rec."Entry Type";
        JobLedgerEntryAdd.GlobalDimension1Code := Rec."Global Dimension 1 Code";
        JobLedgerEntryAdd.GlobalDimension2Code := Rec."Global Dimension 2 Code";
        JobLedgerEntryAdd.JobNo := Rec."Job No.";
        JobLedgerEntryAdd.ADVDepositCode := Rec."KVSADVDeposit Code";
        JobLedgerEntryAdd.BudgetLineNo := Rec."KVSPSABudget Line No.";
        JobLedgerEntryAdd.Insert(false);
    end;
}
