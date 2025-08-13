table 50004 HISJobAccountEntryAdd
{
    Caption = 'Job Account Addition Entry';
    DataClassification = CustomerContent;
    DrillDownPageId = HISJobAccountEntryAdd;
    LookupPageId = HISJobAccountEntryAdd;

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
            Editable = false;
            TableRelation = Job;
        }
        field(9; "Date"; Date)
        {
            Caption = 'Date';
            Editable = false;
        }
        field(27; JobBudgetName; Code[10])
        {
            Caption = 'Job Budget Name';
            Editable = false;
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
            Editable = false;
            TableRelation = "Dimension Value".Code where(
                "Global Dimension No." = const(1));
        }
        field(44; GlobalDimension2Code; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';
            Editable = false;
            TableRelation = "Dimension Value".Code where(
                "Global Dimension No." = const(2));
        }
        field(50500; OverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 1 (LCY)';
            Editable = false;
        }
        field(50501; OverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 2 (LCY)';
            Editable = false;
        }
        field(50502; AdministrationOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Administration Overhead (LCY)';
            Editable = false;
        }
        field(50503; SalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Overhead (LCY)';
            Editable = false;
        }
        field(50504; RiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Risk Overhead (LCY)';
            Editable = false;
        }
        field(50505; InterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Interest Overhead (LCY)';
            Editable = false;
        }
        field(50508; TotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost including Overhead Level 1 (LCY)';
            Editable = false;
        }
        field(50509; TotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost including Overhead Level 1+2 (LCY)';
            Editable = false;
        }
    }
    keys
    {
        key(PK; EntryNo) { }
        key(JobNo; JobNo) { }
        key(Key1; JobAccountNo, JobNo, Date, Active, JobBudgetName, GlobalDimension1Code, GlobalDimension2Code)
        {
            Description = 'Usage in JobAccSchedMgt';
            MaintainSqlIndex = false;
            SumIndexFields = AdministrationOverheadLCY, InterestOverheadLCY, OverheadLevel1LCY, OverheadLevel2LCY, RiskOverheadLCY, SalesOverheadLCY, TotalCostWithOhL1LCY, TotalCostWithOhL2LCY;
        }
        key(Key2; SalesJobAccountNo, JobNo, Date, Active, JobBudgetName, GlobalDimension1Code, GlobalDimension2Code)
        {
            Description = 'Usage in JobAccSchedMgt';
            MaintainSqlIndex = false;
            SumIndexFields = AdministrationOverheadLCY, InterestOverheadLCY, OverheadLevel1LCY, OverheadLevel2LCY, RiskOverheadLCY, SalesOverheadLCY, TotalCostWithOhL1LCY, TotalCostWithOhL2LCY;
        }
        key(Key3; JobNo, JobAccountNo, Date, Active)
        {
            Description = 'Use in JobEvaluationTemplateMgt.';
            MaintainSqlIndex = false;
            SumIndexFields = AdministrationOverheadLCY, InterestOverheadLCY, OverheadLevel1LCY, OverheadLevel2LCY, RiskOverheadLCY, SalesOverheadLCY, TotalCostWithOhL1LCY, TotalCostWithOhL2LCY;
        }
        key(Key4; JobNo, SalesJobAccountNo, Date, Active)
        {
            Description = 'Use in JobEvaluationTemplateMgt.';
            MaintainSqlIndex = false;
            SumIndexFields = AdministrationOverheadLCY, InterestOverheadLCY, OverheadLevel1LCY, OverheadLevel2LCY, RiskOverheadLCY, SalesOverheadLCY, TotalCostWithOhL1LCY, TotalCostWithOhL2LCY;
        }
    }
}