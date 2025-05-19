table 50600 HISJobForecastDetailLine

{
    Caption = 'Job Forecast Detail Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Job Forecast No."; Code[20])
        {
            Caption = 'Job Forecast No.';
            Editable = false;
#pragma warning disable AL0432 // RollingPlanning
            TableRelation = "KVSPSAJob Forecast Header";
#pragma warning restore AL0432
        }
        field(2; "Job Forecast Line No."; Integer)
        {
            Caption = 'Job Forecast Line No.';
            Editable = false;
        }
        field(3; "Detail Line No."; Integer)
        {
            Caption = 'Detail Line No.';
        }
        field(10; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            Editable = false;
            TableRelation = Job;
        }
        field(11; "Job Budget Name"; Code[10])
        {
            Caption = 'Job Budget Name';
            Editable = false;
            TableRelation = "KVSPSA Job Budget Name";
        }
        field(12; "PSP Version No."; Code[20])
        {
            Caption = 'Version No.';
            Editable = false;
        }
        field(13; "PSP Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(14; "Budget Line No."; Integer)
        {
            Caption = 'Budget Line No.';
            Editable = false;
        }
        field(20; "Work Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
            Editable = false;
            TableRelation = "KVSPSAWork Package";
        }
        field(21; "Phase Code"; Code[20])
        {
            Caption = 'Phase Code';
            Editable = false;
        }
        field(22; "Task Code"; Code[20])
        {
            Caption = 'Task Code';
            Editable = false;
        }
        field(23; "Step Code"; Code[20])
        {
            Caption = 'Step Code';
            Editable = false;
        }
        field(25; Description; Text[100])
        {
            Caption = 'Description';
            Editable = false;
        }
        field(26; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            Editable = false;
        }
        field(27; "Ending date"; Date)
        {
            Caption = 'Ending Date';
            Editable = false;
        }
        field(30; Type; Enum KVSPSAJobBudgetLineType)
        {
            Caption = 'Type';
            Editable = false;
        }
        field(31; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            TableRelation = if (Type = const(Resource)) Resource
            else
            if (Type = const(Item)) Item
            else
            if (Type = const("G/L Account")) "G/L Account" where(
                "Direct Posting" = const(true),
                Blocked = const(false))
            else
            if (Type = const("Group (Resource)")) "Resource Group";
        }
        field(35; "To-Do No."; Code[20])
        {
            Caption = 'To-Do No.';
            Editable = false;
        }
        field(36; "Effort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            Editable = false;
            TableRelation = HISEffortType;
        }
        field(40; "H Expected"; Decimal)
        {
            Caption = 'H Expected\BAC';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupExpected(Rec);
            end;
        }
        field(41; "H Confirmation"; Decimal)
        {
            Caption = 'H Confirmation\IC';
            Editable = false;
        }
        field(42; "PC Expected"; Decimal)
        {
            Caption = 'PC Expected\BAC';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupExpected(Rec);
            end;
        }
        field(43; "PC Confirmation"; Decimal)
        {
            Caption = 'PC Confirmation\IC';
            Editable = false;
        }
        field(44; "MC Expected"; Decimal)
        {
            Caption = 'MC Expected\BAC';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupExpected(Rec);
            end;
        }
        field(45; "MC Confirmation"; Decimal)
        {
            Caption = 'MC Confirmation\IC';
            Editable = false;
        }
        field(46; "MC Actual"; Decimal)
        {
            Caption = 'MC Actual\AC';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupActual(Rec, FieldNo("MC Actual"));
            end;
        }
        field(47; "PC Actual"; Decimal)
        {
            Caption = 'PC Actual\AC';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupActual(Rec, FieldNo("PC Actual"));
            end;
        }
        field(48; "H Actual"; Decimal)
        {
            Caption = 'H Actual\AC';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupActual(Rec, FieldNo("H Actual"));
            end;
        }
        field(49; "MC Forecast"; Decimal)
        {
            Caption = 'MC Forecast\ETC';
            Description = 'KVS003: MinValue changed from 0';

            trigger OnValidate()
            begin
                TestStatus();
                CalculateActualValues();
                CalculateTotales();
                CalculateDifferenceFields();
                UpdateForecastLine(2);  // Sourcepar: 1: H Forecast, 2: MC Forecast, 3 Sales Profit Forecast
            end;
        }
        field(50; "H Forecast"; Decimal)
        {
            Caption = 'H Forecast\ETC';
            Description = 'KVS003: MinValue changed from 0';

            trigger OnValidate()
            begin
                TestStatus();
                JobForecastFunc.OnValidateHForecast(Rec);
                CalculateMDForecastPercent(FieldNo("H Forecast"));
                CalculateDifferenceFields();
                UpdateForecastLine(1); // Sourcepar: 1: H Forecast, 2: MC Forecast, 3 Sales Profit Forecast
            end;
        }
        field(51; "PC Forecast"; Decimal)
        {
            Caption = 'PC Forecast\ETC';
            Editable = false;
            MinValue = 0;

            trigger OnValidate()
            begin
                TestStatus();
                CalculateActualValues();
                CalculateTotales();
                CalculateDifferenceFields();
            end;
        }
        field(56; "Total Cost Expected"; Decimal)
        {
            Caption = 'Total Cost Expected\BAC';
            Editable = false;
        }
        field(57; "Total Cost Actual"; Decimal)
        {
            Caption = 'Total Cost Actual\AC';
            Editable = false;
        }
        field(58; "Total Cost Confirmation"; Decimal)
        {
            Caption = 'Total Cost Confirmation\IC';
            Editable = false;
        }
        field(59; "Total Cost Forecast"; Decimal)
        {
            Caption = 'Total Cost Forecast\ETC';
            Editable = false;
        }
        field(60; "To-Do Progress"; Decimal)
        {
            Caption = 'To-Do Progress';
            Editable = false;
            MaxValue = 100;
            MinValue = 0;
        }
        field(65; "MC Earned Value (data date)"; Decimal)
        {
            Caption = 'MC Earned Value (data date)';
            Editable = false;
        }
        field(66; "PC Earned Value (data date)"; Decimal)
        {
            Caption = 'PC Earned Value (data date)';
            Editable = false;
        }
        field(67; "Total Earned Value (Data date)"; Decimal)
        {
            Caption = 'Total Earned Value (data date)';
            Editable = false;
        }
        field(80; "Sales Profit Expected"; Decimal)
        {
            Caption = 'Sales Profit Expected\BAC';
            Editable = false;
        }
        field(81; "Sales Profit Confirmation"; Decimal)
        {
            Caption = 'Sales Profit Confirmation\IC';
            Editable = false;
        }
        field(82; "Sales Profit Actual"; Decimal)
        {
            Caption = 'Sales Profit Actual\AR';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupActual(Rec, FieldNo("Sales Profit Actual"));
            end;
        }
        field(83; "Sales Profit Forecast"; Decimal)
        {
            Caption = 'Sales Profit Forecast\ETC';

            trigger OnValidate()
            begin
                TestStatus();
                CalculateActualValues();
                CalculateTotales();
                CalculateDifferenceFields();
                UpdateForecastLine(3); // Sourcepar: 1: H Forecast, 2: MC Forecast, 3 Sales Profit Forecast
            end;
        }
        field(90; "H Commitment"; Decimal)
        {
            Caption = 'H Commitment';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupCommitment(Rec, FieldNo("H Commitment"));
            end;
        }
        field(91; "PC Commitment"; Decimal)
        {
            Caption = 'PC Commitment';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupCommitment(Rec, FieldNo("PC Commitment"));
            end;
        }
        field(92; "MC Commitment"; Decimal)
        {
            Caption = 'MC Commitment';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupCommitment(Rec, FieldNo("MC Commitment"));
            end;
        }
        field(93; "PC Purch. Comm."; Decimal)
        {
            Caption = 'PC Purch. Commitment';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupCommitment(Rec, FieldNo("PC Purch. Comm."));
            end;
        }
        field(94; "Total Cost Commitment"; Decimal)
        {
            Caption = 'Total Cost Commitment';
            Editable = false;
        }
        field(95; "H EAC Prev. Version"; Decimal)
        {
            Caption = 'Estimated Total Hours Preversion\H EAC';
            Editable = false;
        }
        field(96; "PC EAC Prev. Version"; Decimal)
        {
            Caption = 'PC Estimated Total Costs Preversion\PC EAC';
            Editable = false;
        }
        field(97; "MC EAC Prev. Version"; Decimal)
        {
            Caption = 'MC Estimated Total Costs Preversion\MC EAC';
            Editable = false;
        }
        field(98; "MC Stock Commitment"; Decimal)
        {
            Caption = 'MC Stock Commitment';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupCommitment(Rec, FieldNo("MC Stock Commitment"));
            end;
        }
        field(99; "Total Cost Prev. Version"; Decimal)
        {
            Caption = 'Estimated Total Costs Preversion\TC EAC';
            Editable = false;
        }
        field(100; Comment; Boolean)
        {
            CalcFormula = exist(KVSPSAPSPJobCommentLineText where(
                "Table Name" = const("Job Forecast"),
                "Table Line" = field("Job Forecast Line No."),
                "No." = field("Job Forecast No."),
                "Budget Line No." = field("Detail Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "H Forecast %"; Decimal)
        {
            Caption = 'H Forecast %\ETC %';
            Editable = false;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                TestStatus();
                CalculateMDForecastPercent(FieldNo("H Forecast %"));
            end;
        }
        field(105; "Sales Profit EAC Prev. Version"; Decimal)
        {
            Caption = 'Estimated Sales Profit Preversion\H EAC';
            Editable = false;
        }
        field(110; "H EAC"; Decimal)
        {
            Caption = 'Estimated Total Hours\H EAC';
            Editable = false;
        }
        field(111; "PC EAC"; Decimal)
        {
            Caption = 'PC Estimated Total Costs\PC EAC';
            Editable = false;
        }
        field(112; "MC EAC"; Decimal)
        {
            Caption = 'MC Estimated Total Costs\MC EAC';
            Editable = false;
        }
        field(114; "Total EAC"; Decimal)
        {
            Caption = 'Sum Estimated Total Costs\Sum Total EAC';
            Editable = false;
        }
        field(115; "Sales Profit EAC"; Decimal)
        {
            Caption = 'Estimated Sales Profit\Sales Profit EAC';
            Editable = false;
        }
        field(120; "MC PrePayment"; Decimal)
        {
            Caption = 'MC PrePayment';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupActual(Rec, FieldNo("MC PrePayment"));
            end;
        }
        field(222; "Difference PC"; Decimal)
        {
            BlankZero = true;
            Caption = 'Difference PC';
            Editable = false;
        }
        field(223; "Difference MC"; Decimal)
        {
            BlankZero = true;
            Caption = 'Difference MC';
            Editable = false;
        }
        field(225; "Difference Total"; Decimal)
        {
            BlankZero = true;
            Caption = 'Difference Total';
            Editable = false;
        }
        field(310; "Orig. Purch Commitments Total"; Decimal)
        {
            Caption = 'Orig. Purch Commitments Total';
            Editable = false;

            trigger OnLookup()
            begin
                JobForecastFunc.LookupCommitment(Rec, FieldNo("Orig. Purch Commitments Total"));
            end;
        }
        field(50001; "Shortcut Dimension 1 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';
            Editable = false;
            TableRelation = "Dimension Value".Code where(
                "Global Dimension No." = const(1));
        }
        field(50002; "Shortcut Dimension 2 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';
            Editable = false;
            TableRelation = "Dimension Value".Code where(
                "Global Dimension No." = const(2));
        }
        field(50003; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";
        }
        field(50004; "Gen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
        }
        field(50005; "Responsibility Center"; Code[20])
        {
            Caption = 'Responsibility Center';
        }
        field(50500; FCOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 1 (LCY)';
            Editable = false;
        }
        field(50501; HISFCOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 2 (LCY)';
            Editable = false;
        }
        field(50502; FCAdministrationOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Administration Overhead (LCY)';
            Editable = false;
        }
        field(50503; FCSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Sales Overhead (LCY)';
            Editable = false;
        }
        field(50504; FCRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Risk Overhead (LCY)';
            Editable = false;
        }
        field(50505; FCInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Interest Overhead (LCY)';
            Editable = false;
        }
        field(50509; FCTotalCostWithOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead (LCY)';
            Editable = false;
        }
        field(50510; UsgOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.OverheadLevel1LCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Job Forecast Line No."),
                JobForecastDetailLineNo = field("Detail Line No."),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; UsgOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.OverheadLevel2LCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Job Forecast Line No."),
                JobForecastDetailLineNo = field("Detail Line No."),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Overhead Level 2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; UsgAdministrationOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.AdministrationOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Job Forecast Line No."),
                JobForecastDetailLineNo = field("Detail Line No."),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Administration Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; UsgSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.SalesOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Job Forecast Line No."),
                JobForecastDetailLineNo = field("Detail Line No."),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Sales Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; UsgRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.RiskOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Job Forecast Line No."),
                JobForecastDetailLineNo = field("Detail Line No."),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Risk Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; UsageInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.InterestOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Job Forecast Line No."),
                JobForecastDetailLineNo = field("Detail Line No."),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Interest Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; UsageTotalCostWithOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISFCHistDataAdd.TotalCostWithOverheadLCY where(
                JobForecastNo = field("Job Forecast No."),
                JobForecastLineNo = field("Job Forecast Line No."),
                JobForecastDetailLineNo = field("Detail Line No."),
                TableNo = const(Database::"Job Ledger Entry")));
            Caption = 'Usage Total Cost including Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50601; "Job Account No."; Code[20])
        {
            Caption = 'Job Account No.';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(50602; "Sales Job Account No."; Code[20])
        {
            Caption = 'Sales Job Account No.';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(90000; "Job No. Filter"; Code[20])
        {
            CalcFormula = lookup(HISJobForecastDetailLine."Job No." where(
                "Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Job Forecast No.", "Job Forecast Line No.", "Detail Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Effort Type Code")
        {
            SumIndexFields = "H EAC", "Sales Profit EAC";
        }
        key(key3; "Job No.") { }
        key(Key4; "Job Forecast No.", "Job Forecast Line No.")
        {
            MaintainSqlIndex = false;
            SumIndexFields = FCOverheadLevel1LCY, HISFCOverheadLevel2LCY;
        }
    }

    trigger OnInsert()
    begin
        FillJobAccountSetup();
    end;

    trigger OnModify()
    begin
        FillJobAccountSetup();
    end;

    trigger OnDelete()
    var
#pragma warning disable AL0432 // RollingPlanning
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432
        PSPJobCommentLineTextLoc: Record KVSPSAPSPJobCommentLineText;
    begin
        PSPJobCommentLineTextLoc.Reset();
        PSPJobCommentLineTextLoc.SetRange("Table Name", PSPJobCommentLineTextLoc."Table Name"::"Job Forecast");
        PSPJobCommentLineTextLoc.SetRange("No.", "Job Forecast No.");
        PSPJobCommentLineTextLoc.SetRange("Table Line", "Job Forecast Line No.");
        PSPJobCommentLineTextLoc.SetRange("Budget Line No.", "Detail Line No.");
        PSPJobCommentLineTextLoc.DeleteAll();

        KVSPSAFCHistData.Reset();
        KVSPSAFCHistData.SetCurrentKey("Job Forecast No.", "Job Forecast Line No.");
        KVSPSAFCHistData.SetRange("Job Forecast No.", "Job Forecast No.");
        KVSPSAFCHistData.SetRange("Job Forecast Line No.", "Job Forecast Line No.");
#pragma warning disable AL0432 // RollingPlanning
        KVSPSAFCHistData.SetRange(HISJobForecastDetailLineNo, "Detail Line No.");
#pragma warning restore AL0432
        KVSPSAFCHistData.DeleteAll();
    end;

    var
#pragma warning disable AL0432 // RollingPlanning
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
#pragma warning restore AL0432
        JobForecastFunc: Codeunit HISJobForecastFunctionsDetail;

    procedure CalculateDifferenceFields()
    begin
        "Difference PC" := "PC Expected" - "PC EAC";
        "Difference MC" := "MC Expected" - "MC EAC";
        "Difference Total" := "Total Cost Expected" - "Total EAC";
    end;

    procedure CalculateMDForecastPercent(FieldNoPar: Integer)
    begin
        case FieldNoPar of
            FieldNo("H Forecast %"):
                begin
                    "H Forecast" := "H Expected" * "H Forecast %" / 100;
                    Modify(true);
                end;

            FieldNo("H Forecast"):
                begin
                    if "H Expected" = 0 then
                        "H Forecast %" := 0
                    else
                        "H Forecast %" := "H Forecast" * 100 / "H Expected";

                    if "H Forecast %" > 100 then
                        "H Forecast %" := 100;
                    Modify(true);
                end;
        end;
        CalculateActualValues();
        CalculateTotales();
    end;

    procedure CalcUsgTotalCostwoOH(): Decimal
    var
        FCHIstDataAdd: Record HISFCHistDataAdd;
#pragma warning disable AL0432 // RollingPlanning
        KVSPSAFCHistData: Record "KVSPSAFC Hist. Data";
#pragma warning restore AL0432
    begin
        KVSPSAFCHistData.SetRange("Job Forecast No.", Rec."Job Forecast No.");
        KVSPSAFCHistData.SetRange("Job Forecast Line No.", Rec."Job Forecast Line No.");
#pragma warning disable AL0432 // RollingPlanning
        KVSPSAFCHistData.SetRange(HISJobForecastDetailLineNo, Rec."Detail Line No.");
#pragma warning restore AL0432
        KVSPSAFCHistData.SetRange("Table No.", Database::"Job Ledger Entry");
        KVSPSAFCHistData.CalcSums("Amount (LCY)");

        FCHIstDataAdd.SetRange(JobForecastNo, Rec."Job Forecast No.");
        FCHIstDataAdd.SetRange(JobForecastLineNo, Rec."Job Forecast Line No.");
        FCHIstDataAdd.SetRange(JobForecastDetailLineNo, Rec."Detail Line No.");
        FCHIstDataAdd.SetRange(TableNo, Database::"Job Ledger Entry");
        FCHIstDataAdd.CalcSums(OverheadLevel1LCY);
        exit(KVSPSAFCHistData."Amount (LCY)" - FCHIstDataAdd.OverheadLevel1LCY);
    end;

    internal procedure GetGeneralProductPostingGroup(): Code[20]
    var
        GLAccount: Record "G/L Account";
        Item: Record Item;
        Resource: Record Resource;
        ResourceGroup: Record "Resource Group";
    begin
        if "No." = '' then
            exit('');
        TestField("No.");
        case Type of
            Enum::KVSPSAJobBudgetLineType::"G/L Account":
                begin
                    GLAccount.Get("No.");
                    GLAccount.TestField("Gen. Prod. Posting Group");
                    exit(GLAccount."Gen. Prod. Posting Group");
                end;
            Enum::KVSPSAJobBudgetLineType::"Group (Resource)":
                begin
                    ResourceGroup.Get("No.");
                    ResourceGroup.TestField(KVSPSAGenProductPostingGroup);
                    exit(ResourceGroup.KVSPSAGenProductPostingGroup);
                end;
            Enum::KVSPSAJobBudgetLineType::Resource:
                begin
                    Resource.Get("No.");
                    Resource.TestField("Gen. Prod. Posting Group");
                    exit(Resource."Gen. Prod. Posting Group");
                end;
            Enum::KVSPSAJobBudgetLineType::Item:
                begin
                    Item.Get("No.");
                    Item.TestField("Gen. Prod. Posting Group");
                    exit(Item."Gen. Prod. Posting Group");
                end;
            else
                FieldError(Type);
        end;
    end;

    local procedure CalculateActualValues()
    begin
        JobForecastFunc.CalculateFieldsIfForecastChange(Rec);
    end;

    local procedure CalculateTotales()
    begin
        // Totals
        Validate("Total Cost Expected", "PC Expected" + "MC Expected");
        Validate("Total Cost Actual", "PC Actual" + "MC Actual");
        Validate("Total Cost Confirmation", "PC Confirmation" + "MC Confirmation");
        Validate("Total Cost Forecast", "PC Forecast" + "MC Forecast");
    end;

    local procedure FillJobAccountSetup()
    var
        Job: Record Job;
        KVSPSAJobAccountSetup: Record KVSPSAJobAccountSetupNew;
        GeneralProductPostingGroup: Code[20];
        SalesAccountNo, UsageAccountNo : Code[20];
    begin
        SalesAccountNo := '';
        UsageAccountNo := '';
        Job.Get("Job No.");
        GeneralProductPostingGroup := GetGeneralProductPostingGroup();
        "Gen. Prod. Posting Group" := GeneralProductPostingGroup;
        "Responsibility Center" := Job."KVSPSAResponsibility Center";
        KVSPSAJobAccountSetup.FindJobAccount(GeneralProductPostingGroup, Job."KVSPSAJob Type", "Work Package Code", "Phase Code", SalesAccountNo, UsageAccountNo);
        "Sales Job Account No." := SalesAccountNo;

        KVSPSAJobAccountSetup.FindJobAccount(GeneralProductPostingGroup, Job."KVSPSAJob Type", "Work Package Code", "Phase Code", SalesAccountNo, UsageAccountNo);
        "Job Account No." := UsageAccountNo;
    end;

    local procedure TestStatus()
    begin
        JobForecastHeader.Get("Job Forecast No.");
        JobForecastHeader.TestField("Forecast Status", JobForecastHeader."Forecast Status"::Open);
    end;

    local procedure UpdateForecastLine(SourcePar: Option All,"H Forecast","MC Forecast","Sales Profit Forecast")
    var
        JobForecastDetailLine: Record HISJobForecastDetailLine;
#pragma warning disable AL0432 // RollingPlanning
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        // Sourcepar: 1: H Forecast, 2: MC Forecast, 3 Sales Profit Forecast
        TestField("Job Forecast No.");
        TestField("Job Forecast Line No.");
        KVSPSAJobForecastLine.Get("Job Forecast No.", "Job Forecast Line No.");
        if JobForecastDetailLine.Get("Job Forecast No.", "Job Forecast Line No.", "Detail Line No.") then
            Modify(true)
        else
            Insert(true);

        JobForecastDetailLine.Reset();
        JobForecastDetailLine.SetRange("Job Forecast No.", "Job Forecast No.");
        JobForecastDetailLine.SetRange("Job Forecast Line No.", "Job Forecast Line No.");
        case SourcePar of
            SourcePar::All:
                JobForecastDetailLine.CalcSums("H Forecast", "PC Forecast", "MC Forecast", "Sales Profit Forecast");
            SourcePar::"H Forecast":
                JobForecastDetailLine.CalcSums("H Forecast", "PC Forecast");
            SourcePar::"MC Forecast":
                JobForecastDetailLine.CalcSums("MC Forecast");
            SourcePar::"Sales Profit Forecast":
                JobForecastDetailLine.CalcSums("Sales Profit Forecast");
        end;

        if SourcePar in [SourcePar::All, SourcePar::"H Forecast"] then begin
            KVSPSAJobForecastLine.Validate("H Forecast", JobForecastDetailLine."H Forecast");
            KVSPSAJobForecastLine.Validate("PC Forecast", JobForecastDetailLine."PC Forecast");
        end;
        if SourcePar in [SourcePar::All, SourcePar::"MC Forecast"] then
            KVSPSAJobForecastLine.Validate("MC Forecast", JobForecastDetailLine."MC Forecast");
        if SourcePar in [SourcePar::All, SourcePar::"Sales Profit Forecast"] then
            KVSPSAJobForecastLine.Validate("Sales Profit Forecast", JobForecastDetailLine."Sales Profit Forecast");
        KVSPSAJobForecastLine.Modify(true);
    end;
}