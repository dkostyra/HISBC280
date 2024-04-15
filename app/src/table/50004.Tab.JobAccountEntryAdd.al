table 50004 HISJobAccountEntryAdd
{
    Caption = 'JobAccountEntryAdd';
    DataClassification = CustomerContent;
    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
        }
        field(3; JobNo; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job;
        }
        field(9; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(27; JobBudgetName; Code[10])
        {
            Caption = 'Job Budget Name';
            TableRelation = "KVSPSA Job Budget Name";
        }
        field(32; Active; Boolean)
        {
            Caption = 'Active';
            Editable = false;
        }
        field(33; JobAccountNo; Code[20])
        {
            Caption = 'Job Account No.';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(34; SalesJobAccountNo; Code[20])
        {
            Caption = 'Sales Job Account No.';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(43; GlobalDimension1Code; Code[20])
        {
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';
            TableRelation = "Dimension Value".Code where(
                "Global Dimension No." = const(1));
        }
        field(44; GlobalDimension2Code; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';
            TableRelation = "Dimension Value".Code where(
                "Global Dimension No." = const(2));
        }
        field(50500; HISOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 1 (LCY)';
            Editable = false;
        }
        field(50501; HISOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 2 (LCY)';
            Editable = false;
        }
        field(50502; HISAdministrationOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Administration Overhead (LCY)';
            Editable = false;
        }
        field(50503; HISSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Overhead (LCY)';
            Editable = false;
        }
        field(50504; HISRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Risk Overhead (LCY)';
            Editable = false;
        }
        field(50505; HISInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Interest Overhead (LCY)';
            Editable = false;
        }
        field(50509; HISTotalCostWithOverheadLCY; Decimal)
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
        key(PK; EntryNo) { }
        key(Key1; JobAccountNo, Active, Date)
        {
            MaintainSqlIndex = false;
            SumIndexFields = HISAdministrationOverheadLCY, HISInterestOverheadLCY, HISOverheadLevel1LCY, HISOverheadLevel2LCY, HISRiskOverheadLCY, HISSalesOverheadLCY, HISTotalCostWithOverheadLCY;
        }
        key(Key2; SalesJobAccountNo, Active, Date)
        {
            MaintainSqlIndex = false;
            SumIndexFields = HISAdministrationOverheadLCY, HISInterestOverheadLCY, HISOverheadLevel1LCY, HISOverheadLevel2LCY, HISRiskOverheadLCY, HISSalesOverheadLCY, HISTotalCostWithOverheadLCY;
        }
    }
}