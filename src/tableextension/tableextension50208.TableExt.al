tableextension 50208 HIStableextension50208 extends "KVSPSA Job Account Entry"
{
    // #1..28
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     54           Add New Fields:
    //                                       - 50500 Overhead Level 1 (LCY) (Decimal)
    //                                       - 50501 Overhead Level 2 (LCY) (Decimal)
    //                                       - 50502 Administration Overhead (LCY) (Decimal)
    //                                       - 50503 Sales Overhead (LCY) (Decimal)
    //                                       - 50504 Risk Overhead (LCY) (Decimal)
    //                                       - 50505 Interest Overhead (LCY) (Decimal)
    //                                       - 50510 Total Cost with Overhead (LCY) (Decimal)
    //                                       (Also added for SIFT-Fields) in KEy: Active,Job Status,Job Account No.,Sales Job Account No.,Job No.,Job Budget Name,Global Dimension 1 Code,Global Dimension 2 Code,Date
    //                         153          Extend Status with Lost
    //                         195          New Field 90000 "Job No. Filter" Code20
    //
    // HIS.DAKO 2022-10-25 Key added: "Job No.","Job Account No." (Missing in Job reporting RP50610)
    fields
    {
        // modify("Job Status")
        // {
        //     OptionCaption = 'Planning,Quote,Order,Completed,,,,,Lost';

        //     //Unsupported feature: Property Modification (OptionString) on ""Job Status"(Field 2)".

        //     Description = 'KVS Extend Status with Lost';
        // }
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
        field(50502; "HISAdministrationOverhead(LCY)"; Decimal)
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
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("KVSPSA Job Account Entry"."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
    keys
    {
        //Unsupported feature: Property Modification (SumIndexFields) on ""Active,""Job Status"",""Job Account No."",""Sales Job Account No."",""Job No."",""Job Budget Name"",""Global Dimension 1 Code"",""Global Dimension 2 Code"",Date"(Key)".

        // key(Key1; "Job No.", "Job Account No.")
        // {
        //     SumIndexFields = "HISTotalCostwithOverhead (LCY)";
        // }
    }
}
