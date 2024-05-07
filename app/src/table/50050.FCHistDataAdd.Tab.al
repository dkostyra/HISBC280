table 50050 HISFCHistDataAdd
{
    Caption = 'Historical FC Addition Data';
    DataClassification = CustomerContent;
    DrillDownPageId = HISFCHistoricalAdditionData;
    LookupPageId = HISFCHistoricalAdditionData;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
        }
        field(10; TableNo; Integer)
        {
            Caption = 'Table No.';
            Editable = false;
        }
        field(12; JobForecastNo; Code[20])
        {
            Caption = 'Job Forecast No.';
#pragma warning disable AL0432
            TableRelation = "KVSPSAJob Forecast Header"."No.";
#pragma warning restore AL0432
            Editable = false;
        }
        field(14; JobForecastLineNo; Integer)
        {
            Caption = 'Job Forecast Line No.';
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
        field(50509; TotalCostWithOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost including Overhead (LCY)';
            Editable = false;
        }
        field(50600; JobForecastDetailLineNo; Integer)
        {
            Caption = 'Job Forecast Detail Line No.';
            Editable = false;
        }
        field(50601; BudgetLineNo; Integer)
        {
            Caption = 'Budget Line No.';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; EntryNo)
        {
            Clustered = true;
        }
        key(Key2; JobForecastNo, JobForecastLineNo, TableNo, JobForecastDetailLineNo)
        {
            MaintainSqlIndex = false;
            SumIndexFields = OverheadLevel1LCY, OverheadLevel2LCY, AdministrationOverheadLCY, SalesOverheadLCY, RiskOverheadLCY, InterestOverheadLCY, TotalCostWithOverheadLCY;
        }
    }
}