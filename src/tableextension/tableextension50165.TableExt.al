tableextension 50165 HIStableextension50165 extends "KVSPSAJob Forecast Line"
{
    // #1..40
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     50           Forecast Budget Ebene: Add Filter to Comment Lines and FC Hist Data
    //                         51           New Field Effort Range Code"
    //                         54           New Fields for Addition
    //                         195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        modify(Comment)
        {

            //Unsupported feature: Property Modification (CalcFormula) on "Comment(Field 100)".

            Description = 'KVS: Extended TableRelation with Filter "Budget Line" = 0';
        }
        field(50001; "HISShortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(50002; "HISShortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(50500; "HISFC Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50501; "HISFC Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50502; "HISFC Administration Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Administration Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50503; "HISFC Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Sales Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50504; "HISFC Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Risk Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50505; "HISFC Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Interest Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50509; "HISFC Total Cost with Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50510; "HISFC DL Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("HISJob Forecast Detail Line"."FC Overhead Level 1 (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                            "Job Forecast Line No." = FIELD("Line No.")));
            Caption = 'Forecast Detail Line Overhead Level 1 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; "HISFC DL Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("HISJob Forecast Detail Line"."HISFC Overhead Level 2 (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                            "Job Forecast Line No." = FIELD("Line No.")));
            Caption = 'Forecast Detail Line Overhead Level 2 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; "HISFC DL Administr. Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("HISJob Forecast Detail Line"."FC Administration Oh. (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                              "Job Forecast Line No." = FIELD("Line No.")));
            Caption = 'Forecast Detail Line Administration Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; "HISFC DL Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("HISJob Forecast Detail Line"."FC Sales Overhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                          "Job Forecast Line No." = FIELD("Line No.")));
            Caption = 'Forecast Detail Line Sales Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; "HISFC DL Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("HISJob Forecast Detail Line"."FC Risk Overhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                         "Job Forecast Line No." = FIELD("Line No.")));
            Caption = 'Forecast Detail Line Risk Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; "HISFC DL Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("HISJob Forecast Detail Line"."FC Interest Overhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                             "Job Forecast Line No." = FIELD("Line No.")));
            Caption = 'Forecast Detail Line Interest Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; "HISFC DL Total Cost w. Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("HISJob Forecast Detail Line"."FC Total Cost with Oh. (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                               "Job Forecast Line No." = FIELD("Line No.")));
            Caption = 'Forecast Detail Line Total Cost including Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50520; "HISUsg. Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISOverhead Level 1 (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                              "Job Forecast Line No." = FIELD("Line No."),
                                                                              "HISJob Forecast Detail Line No." = CONST(0),
                                                                              "Table No." = CONST(169)));
            Caption = 'Usage Overhead Level 1 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50521; "HISUsg. Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISOverhead Level 2 (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                              "Job Forecast Line No." = FIELD("Line No."),
                                                                              "HISJob Forecast Detail Line No." = CONST(0),
                                                                              "Table No." = CONST(169)));
            Caption = 'Usage Overhead Level 2 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50522; "HISUsg. Administration Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISAdministrationOverhead(LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                     "Job Forecast Line No." = FIELD("Line No."),
                                                                                     "HISJob Forecast Detail Line No." = CONST(0),
                                                                                     "Table No." = CONST(169)));
            Caption = 'Usage Administration Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50523; "HISUsg. Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISSales Overhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                            "Job Forecast Line No." = FIELD("Line No."),
                                                                            "HISJob Forecast Detail Line No." = CONST(0),
                                                                            "Table No." = CONST(169)));
            Caption = 'Usage Sales Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50524; "HISUsg. Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISRisk Overhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                           "Job Forecast Line No." = FIELD("Line No."),
                                                                           "HISJob Forecast Detail Line No." = CONST(0),
                                                                           "Table No." = CONST(169)));
            Caption = 'Usage Risk Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50525; "HISUsg. Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISInterest Overhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                               "Job Forecast Line No." = FIELD("Line No."),
                                                                               "HISJob Forecast Detail Line No." = CONST(0),
                                                                               "Table No." = CONST(169)));
            Caption = 'Usage Interest Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50529; "HISUsg. Total Cost with Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISTotalCostwithOverhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                      "Job Forecast Line No." = FIELD("Line No."),
                                                                                      "HISJob Forecast Detail Line No." = CONST(0),
                                                                                      "Table No." = CONST(169)));
            Caption = 'Usage Total Cost including Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50601; "HISJob Account No."; Code[20])
        {
            Caption = 'Job Account No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(50602; "HISSales Job Account No."; Code[20])
        {
            Caption = 'Sales Job Account No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(50610; "HISEffort Range Code"; Code[20])
        {
            Caption = 'Effort Range Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "HISEffort Range";
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAJob Forecast Line"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TestStatus;

    Clear(PspCommentLineLoc);
    PspCommentLineLoc.SetRange("Table Name",PspCommentLineLoc."Table Name"::"Job Forecast");
    PspCommentLineLoc.SetRange("No.","Job Forecast No.");
    PspCommentLineLoc.SetRange("Table Line","Line No.");
    PspCommentLineLoc.DeleteAll;

    FCHistDataLoc.SetCurrentKey("Job Forecast No.","Job Forecast Line No.");
    FCHistDataLoc.SetRange("Job Forecast No.","Job Forecast No.");
    FCHistDataLoc.SetRange("Job Forecast Line No.","Line No.");
    FCHistDataLoc.DeleteAll;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..6
    // START KVS001.stw
    PspCommentLineLoc.SetRange("Budget Line No.",0);
    // STOP KVS001.stw
    #7..11
    // START KVS001.stw
    FCHistDataLoc.SetRange("HISJob Forecast Detail Line No.",0);
    // STOP KVS001.stw
    FCHistDataLoc.DeleteAll;
    */
    //end;
}

