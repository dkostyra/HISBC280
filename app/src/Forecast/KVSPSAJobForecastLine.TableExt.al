#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
tableextension 50165 "HISKVSPSAJob Forecast Line" extends "KVSPSAJob Forecast Line"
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
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(50002; "HISShortcut Dimension 2 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(50500; HISFCOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50501; HISFCOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50502; HISFCAdministrationOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Administration Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50503; HISFCSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Sales Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50504; HISFCRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Risk Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50505; HISFCInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Interest Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50509; HISFCTotalCostWithOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50510; "HISFCDLOverheadLevel1(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobForecastDetailLine.FCOverheadLevel1LCY where("Job Forecast No." = field("Job Forecast No."),
                                                                                            "Job Forecast Line No." = field("Line No.")));
            Caption = 'Forecast Detail Line Overhead Level 1 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; "HISFCDLOverheadLevel2(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobForecastDetailLine.HISFCOverheadLevel2LCY where("Job Forecast No." = field("Job Forecast No."),
                                                                                            "Job Forecast Line No." = field("Line No.")));
            Caption = 'Forecast Detail Line Overhead Level 2 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; "HISFC DL Administr. Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobForecastDetailLine.FCAdministrationOhLCY where("Job Forecast No." = field("Job Forecast No."),
                                                                                              "Job Forecast Line No." = field("Line No.")));
            Caption = 'Forecast Detail Line Administration Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; "HISFC DL Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobForecastDetailLine.FCSalesOverheadLCY where("Job Forecast No." = field("Job Forecast No."),
                                                                                          "Job Forecast Line No." = field("Line No.")));
            Caption = 'Forecast Detail Line Sales Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; "HISFC DL Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobForecastDetailLine.FCRiskOverheadLCY where("Job Forecast No." = field("Job Forecast No."),
                                                                                         "Job Forecast Line No." = field("Line No.")));
            Caption = 'Forecast Detail Line Risk Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; "HISFCDLInterestOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobForecastDetailLine.FCInterestOverheadLCY where("Job Forecast No." = field("Job Forecast No."),
                                                                                             "Job Forecast Line No." = field("Line No.")));
            Caption = 'Forecast Detail Line Interest Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; "HISFCDLTotalCostwOh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobForecastDetailLine.FCTotalCostWithOhLCY where("Job Forecast No." = field("Job Forecast No."),
                                                                                               "Job Forecast Line No." = field("Line No.")));
            Caption = 'Forecast Detail Line Total Cost including Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50520; "HISUsg. Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSAFC Hist. Data"."HISOverhead Level 1 (LCY)" where(
                "Job Forecast No." = field("Job Forecast No."),
                "Job Forecast Line No." = field("Line No."),
                HISJobForecastDetailLineNo = const(0),
                "Table No." = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Overhead Level 1 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50521; "HISUsg. Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSAFC Hist. Data"."HISOverhead Level 2 (LCY)" where(
                "Job Forecast No." = field("Job Forecast No."),
                "Job Forecast Line No." = field("Line No."),
                HISJobForecastDetailLineNo = const(0),
                "Table No." = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Overhead Level 2 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50522; "HISUsgAdministrationOh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSAFC Hist. Data"."HISAdministrationOverhead(LCY)" where("Job Forecast No." = field("Job Forecast No."),
                                                                                     "Job Forecast Line No." = field("Line No."),
                                                                                     HISJobForecastDetailLineNo = const(0),
                                                                                     "Table No." = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Administration Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50523; "HISUsg. Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSAFC Hist. Data"."HISSales Overhead (LCY)" where("Job Forecast No." = field("Job Forecast No."),
                                                                            "Job Forecast Line No." = field("Line No."),
                                                                            HISJobForecastDetailLineNo = const(0),
                                                                            "Table No." = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Sales Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50524; "HISUsg. Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSAFC Hist. Data"."HISRisk Overhead (LCY)" where("Job Forecast No." = field("Job Forecast No."),
                                                                           "Job Forecast Line No." = field("Line No."),
                                                                           HISJobForecastDetailLineNo = const(0),
                                                                           "Table No." = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Risk Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50525; "HISUsgInterestOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSAFC Hist. Data"."HISInterest Overhead (LCY)" where("Job Forecast No." = field("Job Forecast No."),
                                                                               "Job Forecast Line No." = field("Line No."),
                                                                               HISJobForecastDetailLineNo = const(0),
                                                                               "Table No." = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Interest Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50529; "HISUsgTotalCostWithOh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSAFC Hist. Data"."HISTotalCostWithOverhead (LCY)" where("Job Forecast No." = field("Job Forecast No."),
                                                                                      "Job Forecast Line No." = field("Line No."),
                                                                                      HISJobForecastDetailLineNo = const(0),
                                                                                      "Table No." = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Total Cost including Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50601; "HISJob Account No."; Code[20])
        {
            Caption = 'Job Account No.';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(50602; "HISSales Job Account No."; Code[20])
        {
            Caption = 'Sales Job Account No.';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(50610; "HISEffort Range Code"; Code[20])
        {
            Caption = 'Effort Range Code';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "HISEffort Range";
        }

    }

    internal procedure GetGeneralProductPostingGroup(): Code[20]
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        if (Rec.Type <> Rec.Type::"Work Package") or
           (Rec."Work Package Code" = '')
        then
            exit('');
        WorkPackage.Get(Rec."Work Package Code");
        exit(WorkPackage.GetGeneralProductPostingGroup());
    end;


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
    FCHistDataLoc.SetRange("HISJobForecastDetailLineNo",0);
    // STOP KVS001.stw
    FCHistDataLoc.DeleteAll;
    */
    //end;
}
#pragma warning restore AL0432 // TODO: - // ToDo : Forecast