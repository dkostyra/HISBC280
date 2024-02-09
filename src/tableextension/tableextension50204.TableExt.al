tableextension 50204 HIStableextension50204 extends "KVSPSA Job Budget Entry"
{
    // #1..44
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
    //                                       Add Fields to SIFT FieldList
    //                         55           No Automatic Creation of Sales Budget
    //                         153          Extend PSP Status with Lost (like Job.status)
    //                         195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        // modify("PSP Status")
        // {
        //     OptionCaption = 'Planning,Quote,Order,Completed,,,,,Lost';

        //     //Unsupported feature: Property Modification (OptionString) on ""PSP Status"(Field 2)".

        //     Description = 'aus PSP-Zeile, KVS Extend with Lost';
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
            CalcFormula = Lookup("KVSPSA Job Budget Entry"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
    keys
    {

        //Unsupported feature: Property Modification (SumIndexFields) on ""Job No.","Job Budget Name","Version No.","PSP Line No.","Line No.","Sales Budget"(Key)".

    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    "User ID" := UserId;

    if ("Job No." <> '') and ("Job Budget Name" <> '') and ("Version No." <> '') then
    #4..12
    // STOP PSA42.stw

    // START PSA060.stw
    if (JobBudgetLine."Invoicing Type" <> JobBudgetLine."Invoicing Type"::"without Calc.") and
       not "Sales Budget"
    then begin
      AutoInsertSalesBudget(JobBudgetLine,false); // Assumption - Insert TRUE - Function Called, while standing on last Budget Entry
    end;
    // STOP PSA060.stw

    // START PSA060.stw
    #24..27
    GetJob;
    "Responsibility Center" := Job."Responsibility Center";
    // STOP PSA048.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..15
    // START KVS001.stw
    // IF (JobBudgetLine."Invoicing Type" <> JobBudgetLine."Invoicing Type"::"without Calc.") AND
    //   NOT "Sales Budget"
    // THEN BEGIN
    //  AutoInsertSalesBudget(JobBudgetLine,FALSE); // Assumption - Insert TRUE - Function Called, while standing on last Budget Entry
    // END;
    // STOP KVS001.stw
    #21..30
    */
    //end;
}

