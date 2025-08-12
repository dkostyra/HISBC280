table 50049 HISJobBudgetEntryAdd
{
    Caption = 'Job Budget Addition Entry';
    DataClassification = CustomerContent;
    DrillDownPageId = HISJobBudgetEntryAdd;
    LookupPageId = HISJobBudgetEntryAdd;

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
        field(27; JobBudgetName; Code[10])
        {
            Caption = 'Job Budget Name';
            Editable = false;
            TableRelation = "KVSPSA Job Budget Name";
        }
        field(28; VersionNo; Code[20])
        {
            Caption = 'Version No.';
            Editable = false;
            TableRelation = KVSPSAJobPSPHeader."Version No." where(
                "Job No." = field(JobNo),
                "Job Budget Name" = field(JobBudgetName));
        }
        field(29; PSPLineNo; Integer)
        {
            Caption = 'WBS Line No.';
        }
        field(30; LineNo; Integer)
        {
            Caption = 'Line No.';
        }
        field(50; SalesBudget; Boolean)
        {
            Caption = 'Sales Budget';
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
        key(Key1; EntryNo)
        {
            Clustered = true;
        }
        key(Key2; JobNo, JobBudgetName, VersionNo, PSPLineNo, LineNo, SalesBudget)
        {
            MaintainSqlIndex = false;
            SumIndexFields = AdministrationOverheadLCY, InterestOverheadLCY, OverheadLevel1LCY, OverheadLevel2LCY, RiskOverheadLCY, SalesOverheadLCY, TotalCostWithOhL1LCY, TotalCostWithOhL2LCY;
        }
    }
}