#pragma warning disable AL0432 // RollingPlanning
tableextension 50165 HISKVSPSAJobForecastLine extends "KVSPSAJob Forecast Line"
#pragma warning restore AL0432
{
    fields
    {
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
            CalcFormula = sum(HISFCHistDataAdd.OverheadLevel1LCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Line No."),
                JobForecastDetailLineNo = const(0),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50521; "HISUsg. Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.OverheadLevel2LCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Line No."),
                JobForecastDetailLineNo = const(0),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Overhead Level 2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50522; "HISUsgAdministrationOh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.AdministrationOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Line No."),
                JobForecastDetailLineNo = const(0),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Administration Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50523; "HISUsg. Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.SalesOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Line No."),
                JobForecastDetailLineNo = const(0),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Sales Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50524; "HISUsg. Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.RiskOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Line No."),
                JobForecastDetailLineNo = const(0),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Risk Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50525; "HISUsgInterestOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.InterestOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Line No."),
                JobForecastDetailLineNo = const(0),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Interest Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50529; "HISUsgTotalCostWithOh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.TotalCostWithOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Line No."),
                JobForecastDetailLineNo = const(0),
                TableNo = const(Database::"Job Ledger Entry")));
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
            TableRelation = HISEffortRange;
        }
    }
    keys
    {
        key(HISKey1; "Job No.") { }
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

}