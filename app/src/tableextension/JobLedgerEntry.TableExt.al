tableextension 50039 HISJobLedgerEntry extends "Job Ledger Entry"
{
    fields
    {
        field(50000; "HISPrice Source Document No."; Code[20])
        {
            Caption = 'Price Source Document No.';
            DataClassification = CustomerContent;
            TableRelation = "Purch. Inv. Header";
            ValidateTableRelation = false;
        }
        field(50001; "HISCommission Posted"; Boolean)
        {
            Caption = 'Commission Posted';
            DataClassification = CustomerContent;
        }
        field(50002; "HISPosted Purch. Inv. No."; Code[20])
        {
            CalcFormula = lookup("KVSPSAPurch. Inv. Ledger Entry"."Document No." where("Entry No." = field("KVSPSAPurch. Inv. Ledg. Entry")));
            Caption = 'Posted Purch. Inv. No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; HISTransToPSATempVision; Boolean)
        {
            Caption = 'Transfer to PSA TempVision Interface';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50004; HISTransToPSATempVisionDT; DateTime)
        {
            Caption = 'Transfer Datetime to PSA TempVision Interface';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50005; "HIS Order No."; Code[20])
        {
            Caption = 'Order No.';
            DataClassification = CustomerContent;
            TableRelation = "Purchase Header"."No." where("Document Type" = CONST(Order));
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
        key(HISKey1; "HISOutline Agreement No.") { }
        key(HISKey2; "Job No.", "Gen. Prod. Posting Group")
        {
            // HOER46-339: covers CalcAdvanceBalance() on the job card (CalcSums "Line Amount (LCY)" per job and posting group)
            IncludedFields = "Line Amount (LCY)";
        }
    }

    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobLedgerEntryAdd, 'IM')]
    procedure GetAdditionEntry(var JobLedgerEntryAdd: Record HISJobLedgerEntryAdd);
    var
        OldJobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        if not JobLedgerEntryAdd.Get(Rec."Entry No.") then begin
            JobLedgerEntryAdd.Init();
            JobLedgerEntryAdd.EntryNo := Rec."Entry No.";
            JobLedgerEntryAdd.Insert(false);
        end else
            OldJobLedgerEntryAdd := JobLedgerEntryAdd;
        JobLedgerEntryAdd.JobNo := Rec."Job No.";
        JobLedgerEntryAdd.PostingDate := Rec."Posting Date";
        JobLedgerEntryAdd.GlobalDimension1Code := Rec."Global Dimension 1 Code";
        JobLedgerEntryAdd.GlobalDimension2Code := Rec."Global Dimension 2 Code";
        JobLedgerEntryAdd.EntryType := Rec."Entry Type";
        JobLedgerEntryAdd.BudgetLineNo := Rec."KVSPSABudget Line No.";
        JobLedgerEntryAdd.ADVDepositCode := Rec."KVSADVDeposit Code";
        JobLedgerEntryAdd.JobAccountNo := Rec."KVSPSAJob Account No.";
        JobLedgerEntryAdd.WorkPackageCode := Rec."KVSPSAWork Package Code";
        JobLedgerEntryAdd.PhaseCode := Rec."KVSPSAPhase Code";
        JobLedgerEntryAdd.TaskCode := Rec."KVSPSATask Code";
        JobLedgerEntryAdd.StepCode := Rec."KVSPSAStep Code";

        if Format(OldJobLedgerEntryAdd) <> Format(JobLedgerEntryAdd) then
            JobLedgerEntryAdd.Modify(false);
    end;

    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobLedgerEntryAdd, 'D')]
    internal procedure DeleteAdditionEntry()
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntryAdd.Reset();
        JobLedgerEntryAdd.SetRange(EntryNo, Rec."Entry No.");
        JobLedgerEntryAdd.DeleteAll(true);
    end;
}
