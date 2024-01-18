tableextension 50166 HIStableextension50166 extends "KVSPSAFC Hist. Data"
{
    // #1..17
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     50           Forecast Budget level
    //                                      Add Field "Budget Line No."
    //                         54           Add Addition Fields
    //                         195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        field(50500; "HISOverhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50501; "HISOverhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50502; "HISAdministration Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Administration Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50503; "HISSales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50504; "HISRisk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Risk Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50505; "HISInterest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Interest Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50509; "HISTotal Cost with Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50600; "HISJob Forecast Detail Line No."; Integer)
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
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAFC Hist. Data"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
    // keys
    // {
    //     key(Key1; "Job Forecast No.", "Job Forecast Line No.", "Job Forecast Detail Line No.")
    //     {
    //         SumIndexFields = "Overhead Level 1 (LCY)", "Overhead Level 2 (LCY)", "Administration Overhead (LCY)", "Sales Overhead (LCY)", "Risk Overhead (LCY)", "Interest Overhead (LCY)", "Total Cost with Overhead (LCY)";
    //     }
    // }
}

