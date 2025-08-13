table 50003 HISJobLedgerEntryAdd
{
    Caption = 'Job Ledger Addition Entry';
    DataClassification = CustomerContent;
    DrillDownPageId = HISJobLedgerEntryAdd;
    LookupPageId = HISJobLedgerEntryAdd;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
            TableRelation = "Job Ledger Entry";
        }
        field(2; JobNo; Code[20])
        {
            Caption = 'Job No.';
            Editable = false;
            TableRelation = Job;
        }
        field(3; PostingDate; Date)
        {
            Caption = 'Posting Date';
            Editable = false;
        }
        field(30; GlobalDimension1Code; Code[20])
        {
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,1';
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(31; GlobalDimension2Code; Code[20])
        {
            Caption = 'Global Dimension 2 Code';
            CaptionClass = '1,1,2';
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(64; EntryType; Enum "Job Journal Line Entry Type")
        {
            Caption = 'Entry Type';
            Editable = false;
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
        field(5025850; BudgetLineNo; Integer)
        {
            Caption = 'Budget Line No.';
            Editable = false;
        }
        field(5025876; JobAccountNo; Code[20])
        {
            Caption = 'Job Account No.';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(5025880; WorkPackageCode; Code[20])
        {
            Caption = 'Work Package Code';
            Editable = false;
            TableRelation = "KVSPSAWork Package";
        }
        field(5026044; PhaseCode; Code[20])
        {
            Caption = 'Phase Code';
            Editable = false;
            TableRelation = KVSPSAPhase;
        }
        field(5026045; TaskCode; Code[20])
        {
            Caption = 'Task Code';
            Editable = false;
            TableRelation = KVSPSATask;
        }
        field(5026046; StepCode; Code[20])
        {
            Caption = 'Step Code';
            Editable = false;
            TableRelation = KVSPSAStep.Code where(
                "Job No." = field(JobNo));
        }
        field(70260216; ADVDepositCode; Code[20])
        {
            Caption = 'Deposit Code';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; EntryNo)
        {
            Clustered = true;
        }
        key(key2; JobNo, EntryType, PostingDate)
        {
            Description = 'used in JobEvaluationTemplate Mgt';
            SumIndexFields = OverheadLevel1LCY, OverheadLevel2LCY, AdministrationOverheadLCY, SalesOverheadLCY, RiskOverheadLCY, InterestOverheadLCY, TotalCostWithOhL1LCY, TotalCostWithOhL2LCY;
        }
        key(Key3; JobNo, EntryType, PostingDate, WorkPackageCode, PhaseCode, TaskCode, StepCode, BudgetLineNo, ADVDepositCode)
        {
            Description = 'Used for flowfield in JobBudgetline';
            MaintainSqlIndex = false;
            SumIndexFields = OverheadLevel1LCY, OverheadLevel2LCY, AdministrationOverheadLCY, SalesOverheadLCY, RiskOverheadLCY, InterestOverheadLCY, TotalCostWithOhL1LCY, TotalCostWithOhL2LCY;
        }
        key(key4; JobNo, JobAccountNo, PostingDate, EntryType, GlobalDimension1Code, GlobalDimension2Code, ADVDepositCode)
        {
            Description = 'used in JobAccScheduleManagement Mgt';
            MaintainSqlIndex = false;
            SumIndexFields = OverheadLevel1LCY, OverheadLevel2LCY, AdministrationOverheadLCY, SalesOverheadLCY, RiskOverheadLCY, InterestOverheadLCY, TotalCostWithOhL1LCY, TotalCostWithOhL2LCY;
        }
    }
}
