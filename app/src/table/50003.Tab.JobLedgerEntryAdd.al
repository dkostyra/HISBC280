table 50003 HISJobLedgerEntryAdd
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            TableRelation = "Job Ledger Entry";
            Editable = false;
        }
        field(2; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job;
            Editable = false;
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            Editable = false;
        }
        field(30; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Editable = false;
        }
        field(31; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Editable = false;
        }

        field(64; "Entry Type"; Enum "Job Journal Line Entry Type")
        {
            Caption = 'Entry Type';
            Editable = false;
        }
        field(50500; "Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50501; "Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50502; "HISAdministrationOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Administration Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50503; "HISSales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50504; "HISRisk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Risk Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50505; "HISInterest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Interest Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50509; "HISTotalCostwithOverhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5025850; "KVSPSABudget Line No."; Integer)
        {
            Caption = 'Budget Line No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5025876; "KVSPSAJob Account No."; Code[20])
        {
            Caption = 'Job Account No.';
            DataClassification = CustomerContent;
            TableRelation = "KVSPSAJob Account";
            Editable = false;

        }
        field(5025880; "KVSPSAWork Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "KVSPSAWork Package";
        }
        field(5026044; "KVSPSAPhase Code"; Code[20])
        {
            Caption = 'Phase Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = KVSPSAPhase;
        }
        field(5026045; "KVSPSATask Code"; Code[20])
        {
            Caption = 'Task Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = KVSPSATask;
        }
        field(5026046; "KVSPSAStep Code"; Code[20])
        {
            Caption = 'Step Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = KVSPSAStep.Code where(
                "Job No." = field("Job No."));
        }
        field(70260216; "KVSADVDeposit Code"; Code[20])
        {
            Caption = 'Deposit Code';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }

        key(Key2; "Job No.", "Entry Type", "Posting Date", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code")
        {
            SumIndexFields = "Overhead Level 1 (LCY)", "Overhead Level 2 (LCY)", "HISAdministrationOverhead(LCY)", "HISSales Overhead (LCY)", "HISRisk Overhead (LCY)", "HISInterest Overhead (LCY)", "HISTotalCostwithOverhead (LCY)";
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}