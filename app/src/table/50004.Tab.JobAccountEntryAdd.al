table 50004 HISJobAccountEntryAdd
{
    Caption = 'JobAccountEntryAdd';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
        }
        field(3; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job;
        }
        field(9; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(27; "Job Budget Name"; Code[10])
        {
            Caption = 'Job Budget Name';
            TableRelation = "KVSPSA Job Budget Name";
        }
        field(32; Active; Boolean)
        {
            Caption = 'Active';
            Editable = false;
        }
        field(33; "Job Account No."; Code[20])
        {
            Caption = 'Job Account No.';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(34; "Sales Job Account No."; Code[20])
        {
            Caption = 'Sales Job Account No.';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(43; "Global Dimension 1 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';
            TableRelation = "Dimension Value".Code where(
                "Global Dimension No." = const(1));
        }
        field(44; "Global Dimension 2 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';
            TableRelation = "Dimension Value".Code where(
                "Global Dimension No." = const(2));
        }
        field(50500; "HISOverhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 1 (LCY)';
            Editable = false;
        }
        field(50501; "HISOverhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 2 (LCY)';
            Editable = false;
        }
        field(50502; "HISAdministrationOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Administration Overhead (LCY)';
            Editable = false;
        }
        field(50503; "HISSales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Overhead (LCY)';
            Editable = false;
        }
        field(50504; "HISRisk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Risk Overhead (LCY)';
            Editable = false;
        }
        field(50505; "HISInterest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Interest Overhead (LCY)';
            Editable = false;
        }
        field(50509; "HISTotalCostwithOverhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost including Overhead (LCY)';
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Entry No.") { }
        key(Key1; "Job Account No.", Active, Date)
        {
            MaintainSqlIndex = false;
            SumIndexFields = "HISAdministrationOverhead(LCY)", "HISInterest Overhead (LCY)", "HISOverhead Level 1 (LCY)", "HISOverhead Level 2 (LCY)", "HISRisk Overhead (LCY)", "HISSales Overhead (LCY)", "HISTotalCostwithOverhead (LCY)";
        }
        key(Key2; "Sales Job Account No.", Active, Date)
        {
            MaintainSqlIndex = false;
            SumIndexFields = "HISAdministrationOverhead(LCY)", "HISInterest Overhead (LCY)", "HISOverhead Level 1 (LCY)", "HISOverhead Level 2 (LCY)", "HISRisk Overhead (LCY)", "HISSales Overhead (LCY)", "HISTotalCostwithOverhead (LCY)";
        }
    }
}