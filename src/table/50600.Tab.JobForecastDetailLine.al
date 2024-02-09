table 50600 "HISJob Forecast Detail Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     50           Created: Forecast Budget Ebene
    //                         54           Add Several Addition Fields
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         653          MinValue changed from 0 to default for fields 50 & 49
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS021  2019-11-08  DAKO    100046521/943: New Field "Usg.Total Cost w/o Oh. (LCY)"
    // 002 HIS039  2019-12-16  DAKO    100046521    Calculation for Usg. Total Cost w/o Oh. (LCY) corrected
    // 003 HIS130  2020-10-01  DAKO                 New Fields "Gen. Prod. Posting Group", "Responsibility Center" Filled in Funct. FillJobAccountSetup

    Caption = 'Job Forecast Detail Line';

    fields
    {
        field(1; "Job Forecast No."; Code[20])
        {
            Caption = 'Job Forecast No.';
            Editable = false;
            TableRelation = "KVSPSAJob Forecast Header";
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
        field(21; "Phase Code"; Code[10])
        {
            Caption = 'Phase Code';
            Editable = false;
        }
        field(22; "Task Code"; Code[10])
        {
            Caption = 'Task Code';
            Editable = false;
        }
        field(23; "Step Code"; Code[10])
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
        field(30; Type; Option)
        {
            Caption = 'Type';
            Editable = false;
            OptionCaption = 'Resource,Item,Account (G/L),Group (Resource)';
            OptionMembers = Resource,Item,"Account (G/L)","Group (Resource)";
        }
        field(31; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            TableRelation = IF (Type = CONST(Resource)) Resource
            ELSE
            IF (Type = CONST(Item)) Item
            ELSE
            IF (Type = CONST("Account (G/L)")) "G/L Account" WHERE(KVSKBADirectinPurchase = CONST(true))
            ELSE
            IF (Type = CONST("Group (Resource)")) "Resource Group";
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
            TableRelation = "HISEffort Type";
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
                TestStatus;
                CalculateActualValues;
                CalculateTotales;
                CalculateDifferenceFields;
                UpdateForecastLine(2);  // Sourcepar: 1: H Forecast, 2: MC Forecast, 3 Sales Profit Forecast
            end;
        }
        field(50; "H Forecast"; Decimal)
        {
            Caption = 'H Forecast\ETC';
            Description = 'KVS003: MinValue changed from 0';

            trigger OnValidate()
            begin
                TestStatus;
                JobForecastFunc.OnValidateHForecast(Rec);
                CalculateMDForcastPercent(FieldNo("H Forecast"));
                CalculateDifferenceFields;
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
                TestStatus;
                CalculateActualValues;
                CalculateTotales;
                CalculateDifferenceFields;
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
                TestStatus;
                CalculateActualValues;
                CalculateTotales;
                CalculateDifferenceFields;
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
            CalcFormula = Exist(KVSPSAPSPJobCommentLineText WHERE("Table Name" = CONST("Job Forecast"),
                                                                   "Table Line" = FIELD("Job Forecast Line No."),
                                                                   "No." = FIELD("Job Forecast No."),
                                                                   "Budget Line No." = FIELD("Detail Line No.")));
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
                TestStatus;
                CalculateMDForcastPercent(FieldNo("H Forecast %"));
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
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(50002; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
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
        field(50010; "Usg.Total Cost wo. Oh. (LCY)"; Decimal)
        {
            CalcFormula = Sum("KVSPSAFC Hist. Data"."Amount (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                    "Job Forecast Line No." = FIELD("Job Forecast Line No."),
                                                                    "HISJob Forecast Detail Line No." = FIELD("Detail Line No."),
                                                                    "Table No." = CONST(169)));
            Caption = 'UsageTotal Cost wo. Oh. (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50500; "FC Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 1 (LCY)';
            Editable = false;
        }
        field(50501; "HISFC Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 2 (LCY)';
            Editable = false;
        }
        field(50502; "FC Administration Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Administration Overhead (LCY)';
            Editable = false;
        }
        field(50503; "FC Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Sales Overhead (LCY)';
            Editable = false;
        }
        field(50504; "FC Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Risk Overhead (LCY)';
            Editable = false;
        }
        field(50505; "FC Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Interest Overhead (LCY)';
            Editable = false;
        }
        field(50509; "FC Total Cost with Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead (LCY)';
            Editable = false;
        }
        field(50510; "Usg. Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISOverhead Level 1 (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                              "Job Forecast Line No." = FIELD("Job Forecast Line No."),
                                                                              "HISJob Forecast Detail Line No." = FIELD("Detail Line No."),
                                                                              "Table No." = CONST(169)));
            Caption = 'Usage Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; "Usg. Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISOverhead Level 2 (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                              "Job Forecast Line No." = FIELD("Job Forecast Line No."),
                                                                              "HISJob Forecast Detail Line No." = FIELD("Detail Line No."),
                                                                              "Table No." = CONST(169)));
            Caption = 'Usage Overhead Level 2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; "Usg. Administration Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISAdministrationOverhead(LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                     "Job Forecast Line No." = FIELD("Job Forecast Line No."),
                                                                                     "HISJob Forecast Detail Line No." = FIELD("Detail Line No."),
                                                                                     "Table No." = CONST(169)));
            Caption = 'Usage Administration Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; "Usg. Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISSales Overhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                            "Job Forecast Line No." = FIELD("Job Forecast Line No."),
                                                                            "HISJob Forecast Detail Line No." = FIELD("Detail Line No."),
                                                                            "Table No." = CONST(169)));
            Caption = 'Usage Sales Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; "Usg. Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISRisk Overhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                           "Job Forecast Line No." = FIELD("Job Forecast Line No."),
                                                                           "HISJob Forecast Detail Line No." = FIELD("Detail Line No."),
                                                                           "Table No." = CONST(169)));
            Caption = 'Usage Risk Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; "Usg. Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISInterest Overhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                               "Job Forecast Line No." = FIELD("Job Forecast Line No."),
                                                                               "HISJob Forecast Detail Line No." = FIELD("Detail Line No."),
                                                                               "Table No." = CONST(169)));
            Caption = 'Usage Interest Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; "Usg. Total Cost with Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSAFC Hist. Data"."HISTotalCostwithOverhead (LCY)" WHERE("Job Forecast No." = FIELD("Job Forecast No."),
                                                                                      "Job Forecast Line No." = FIELD("Job Forecast Line No."),
                                                                                      "HISJob Forecast Detail Line No." = FIELD("Detail Line No."),
                                                                                      "Table No." = CONST(169)));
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
            CalcFormula = Lookup("HISJob Forecast Detail Line"."Job No." WHERE("Job No." = FIELD("Job No.")));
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
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PSPJobCommentLineTextLoc: Record KVSPSAPSPJobCommentLineText;
        FCHistDataLoc: Record "KVSPSAFC Hist. Data";
    begin
        PSPJobCommentLineTextLoc.Reset;
        PSPJobCommentLineTextLoc.SetRange("Table Name", PSPJobCommentLineTextLoc."Table Name"::"Job Forecast");
        PSPJobCommentLineTextLoc.SetRange("No.", "Job Forecast No.");
        PSPJobCommentLineTextLoc.SetRange("Table Line", "Job Forecast Line No.");
        PSPJobCommentLineTextLoc.SetRange("Budget Line No.", "Detail Line No.");
        PSPJobCommentLineTextLoc.DeleteAll;

        FCHistDataLoc.Reset;
        FCHistDataLoc.SetCurrentKey("Job Forecast No.", "Job Forecast Line No.");
        FCHistDataLoc.SetRange("Job Forecast No.", "Job Forecast No.");
        FCHistDataLoc.SetRange("Job Forecast Line No.", "Job Forecast Line No.");
        FCHistDataLoc.SetRange("HISJob Forecast Detail Line No.", "Detail Line No.");
        FCHistDataLoc.DeleteAll;
    end;

    trigger OnInsert()
    begin
        FillJobAccountSetup;
    end;

    trigger OnModify()
    begin
        FillJobAccountSetup;
    end;

    var
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
        JobForecastFunc: Codeunit "Job Forecast Functions Detail";

    local procedure TestStatus()
    begin
        JobForecastHeader.Get("Job Forecast No.");
        JobForecastHeader.TestField("Forecast Status", JobForecastHeader."Forecast Status"::Open);
    end;

    local procedure CalculateActualValues()
    begin
        JobForecastFunc.CalculateFieldsIfForcastChange(Rec);
    end;

    local procedure CalculateTotales()
    begin
        // Totals
        Validate("Total Cost Expected", "PC Expected" + "MC Expected");
        Validate("Total Cost Actual", "PC Actual" + "MC Actual");
        Validate("Total Cost Confirmation", "PC Confirmation" + "MC Confirmation");
        Validate("Total Cost Forecast", "PC Forecast" + "MC Forecast");
    end;

    procedure CalculateMDForcastPercent(FieldNoPar: Integer)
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
        CalculateActualValues;
        CalculateTotales;
    end;

    procedure CalculateDifferenceFields()
    begin
        "Difference PC" := "PC Expected" - "PC EAC";
        "Difference MC" := "MC Expected" - "MC EAC";
        "Difference Total" := "Total Cost Expected" - "Total EAC";
    end;

    local procedure UpdateForecastLine(SourcePar: Option All,"H Forecast","MC Forecast","Sales Profit Forecast")
    var
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
    begin
        // Sourcepar: 1: H Forecast, 2: MC Forecast, 3 Sales Profit Forecast
        TestField("Job Forecast No.");
        TestField("Job Forecast Line No.");
        JobForecastLineLoc.Get("Job Forecast No.", "Job Forecast Line No.");
        if JobForecastDetailLineLoc.Get("Job Forecast No.", "Job Forecast Line No.", "Detail Line No.") then begin
            Modify(true);
        end else begin
            Insert(true);
        end;

        JobForecastDetailLineLoc.Reset;
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", "Job Forecast No.");
        JobForecastDetailLineLoc.SetRange("Job Forecast Line No.", "Job Forecast Line No.");
        case SourcePar of
            SourcePar::All:
                JobForecastDetailLineLoc.CalcSums("H Forecast", "PC Forecast", "MC Forecast", "Sales Profit Forecast");
            SourcePar::"H Forecast":
                JobForecastDetailLineLoc.CalcSums("H Forecast", "PC Forecast");
            SourcePar::"MC Forecast":
                JobForecastDetailLineLoc.CalcSums("MC Forecast");
            SourcePar::"Sales Profit Forecast":
                JobForecastDetailLineLoc.CalcSums("Sales Profit Forecast");
        end;

        if SourcePar in [SourcePar::All, SourcePar::"H Forecast"] then begin
            JobForecastLineLoc.Validate("H Forecast", JobForecastDetailLineLoc."H Forecast");
            JobForecastLineLoc.Validate("PC Forecast", JobForecastDetailLineLoc."PC Forecast");
        end;
        if SourcePar in [SourcePar::All, SourcePar::"MC Forecast"] then begin
            JobForecastLineLoc.Validate("MC Forecast", JobForecastDetailLineLoc."MC Forecast");
        end;
        if SourcePar in [SourcePar::All, SourcePar::"Sales Profit Forecast"] then begin
            JobForecastLineLoc.Validate("Sales Profit Forecast", JobForecastDetailLineLoc."Sales Profit Forecast");
        end;
        JobForecastLineLoc.Modify(true);
    end;

    procedure GetGenProdPostingGrp(): Code[10]
    var
        GLAccountLoc: Record "G/L Account";
        ResourceGroupLoc: Record "Resource Group";
        ResourceLoc: Record Resource;
        ItemLoc: Record Item;
    begin
        if "No." = '' then begin
            exit('');
        end;
        TestField("No.");
        case Type of
            Type::"Account (G/L)":
                begin
                    GLAccountLoc.Get("No.");
                    GLAccountLoc.TestField("Gen. Prod. Posting Group");
                    exit(GLAccountLoc."Gen. Prod. Posting Group");
                end;
            Type::"Group (Resource)":
                begin
                    ResourceGroupLoc.Get("No.");
                    ResourceGroupLoc.TestField(KVSPSAGenProductPostingGroup);
                    exit(ResourceGroupLoc.KVSPSAGenProductPostingGroup);
                end;
            Type::Resource:
                begin
                    ResourceLoc.Get("No.");
                    ResourceLoc.TestField("Gen. Prod. Posting Group");
                    exit(ResourceLoc."Gen. Prod. Posting Group");
                end;
            Type::Item:
                begin
                    ItemLoc.Get("No.");
                    ItemLoc.TestField("Gen. Prod. Posting Group");
                    exit(ItemLoc."Gen. Prod. Posting Group");
                end;
            else begin
                FieldError(Type);
            end;
        end;
    end;

    local procedure FillJobAccountSetup()
    var
        JobLoc: Record Job;
        JobAccountSetupLoc: Record KVSPSAJobAccountSetupNew;
        SalesAccountLoc: Code[20];
        UsageAccountLoc: Code[20];
        ProductPostGrpLoc: Code[10];
    begin
        SalesAccountLoc := '';
        UsageAccountLoc := '';
        JobLoc.Get("Job No.");
        ProductPostGrpLoc := GetGenProdPostingGrp;
        "Gen. Prod. Posting Group" := ProductPostGrpLoc;
        "Responsibility Center" := JobLoc."KVSPSAResponsibility Center";
        JobAccountSetupLoc.FindJobAccount(ProductPostGrpLoc, JobLoc."KVSPSAJob Type", "Work Package Code", "Phase Code", SalesAccountLoc, UsageAccountLoc);
        "Sales Job Account No." := SalesAccountLoc;

        JobAccountSetupLoc.FindJobAccount(ProductPostGrpLoc, JobLoc."KVSPSAJob Type", "Work Package Code", "Phase Code", SalesAccountLoc, UsageAccountLoc);
        "Job Account No." := UsageAccountLoc;
    end;

    local procedure _KVSCust_()
    begin
    end;

    procedure CalcUsgTotalCostwoOH(): Decimal
    var
        rFCHistData: Record "KVSPSAFC Hist. Data";
    begin
        // HIS039.dako++
        rFCHistData.SetRange("Job Forecast No.", "Job Forecast No.");
        rFCHistData.SetRange("Job Forecast Line No.", "Job Forecast Line No.");
        rFCHistData.SetRange("HISJob Forecast Detail Line No.", "Detail Line No.");
        rFCHistData.SetRange("Table No.", DATABASE::"Job Ledger Entry");
        rFCHistData.CalcSums("Amount (LCY)", "HISOverhead Level 1 (LCY)");
        exit(rFCHistData."Amount (LCY)" - rFCHistData."HISOverhead Level 1 (LCY)");
        // HIS039.dako--
    end;
}

