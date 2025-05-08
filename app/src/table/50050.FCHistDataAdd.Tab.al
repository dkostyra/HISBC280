table 50050 HISFCHistDataAdd
{
    Caption = 'Historical FC Addition Data';
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = 'No more use of job forecast.';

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
            Editable = false;
        }
        field(14; JobForecastLineNo; Integer)
        {
            Caption = 'Job Forecast Line No.';
            Editable = false;
        }
        field(50500; OverheadLevel1LCY; Decimal)
        {
            Caption = 'Overhead Level 1 (LCY)';
            Editable = false;
        }
        field(50501; OverheadLevel2LCY; Decimal)
        {
            Caption = 'Overhead Level 2 (LCY)';
            Editable = false;
        }
        field(50502; AdministrationOverheadLCY; Decimal)
        {
            Caption = 'Administration Overhead (LCY)';
            Editable = false;
        }
        field(50503; SalesOverheadLCY; Decimal)
        {
            Caption = 'Sales Overhead (LCY)';
            Editable = false;
        }
        field(50504; RiskOverheadLCY; Decimal)
        {
            Caption = 'Risk Overhead (LCY)';
            Editable = false;
        }
        field(50505; InterestOverheadLCY; Decimal)
        {
            Caption = 'Interest Overhead (LCY)';
            Editable = false;
        }
        field(50509; TotalCostWithOverheadLCY; Decimal)
        {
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
    }
}