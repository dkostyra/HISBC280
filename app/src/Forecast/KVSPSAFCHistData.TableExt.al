#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
tableextension 50166 "HISKVSPSAFC Hist. Data" extends "KVSPSAFC Hist. Data"
#pragma warning restore AL0432 // TODO: - // ToDo : Forecast
{
    fields
    {
        field(50500; "HISOverhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50501; "HISOverhead Level 2 (LCY)"; Decimal)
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
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50600; HISJobForecastDetailLineNo; Integer)
        {
            Caption = 'Job Forecast Detail Line No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50601; "HISBudget Line No."; Integer)
        {
            Caption = 'Budget Line No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }

    }
    keys
    {
        // TODO - Für gute Performance sorgen, ggfs. die zu filternden Werte zusätlich hier mit aufnehmen!
        // key(Key1; "Job Forecast No.", "Job Forecast Line No.", HISJobForecastDetailLineNo)
        // {
        //     SumIndexFields = "Overhead Level 1 (LCY)", "Overhead Level 2 (LCY)", "Administration Overhead (LCY)", "HISSales Overhead (LCY)", "Risk Overhead (LCY)", "Interest Overhead (LCY)", "Total Cost with Overhead (LCY)";
        // }
    }
}
