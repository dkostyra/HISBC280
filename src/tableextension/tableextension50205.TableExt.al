tableextension 50205 HIStableextension50205 extends "KVSPSAJobPSPLine"
{
    // #1..147
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     39           New Fields
    //                                       - 50800 "Outline Agreement Performance" Boolean
    //                                       - 50801 "Outline Agreement No." (Code 20)
    //                                      New Key Outline Agreement No.,Active, With SIFT Total Price (LCY)
    //                         51           New Fields
    //                                       - Addendum (Boolean)
    //                                       - Effort Range Code
    //                         50           New Fields
    //                                       - 50600 Quantity FC (Decimal)
    //                                       - 50601 Total Cost (LCY) FC (Decimal)
    //                                       - 50602 Total Price (LCY) FC (Decimal)
    //                                       "Job Progress %" not editable
    //                         54           Add Several new Fields for Additions
    //                         76           Add several Subtotals for Forecast- and Total OVerhead-Values
    //                         77           Decimalplaces 2:2 for job Progress
    //                         75           Set UpdateSalesPriceLCY to global
    //                         102          Setup "Posting in Quote per Job"
    //                         96           New Field Commitment w OH Lvl 2 (incl Subtotal)
    //                         108          Fill Starting Date with Actual Month-Date
    //                         139          Get Addendum from Work Package
    //                         112          Get Job Specific Addition Rates
    //                         153          Extend Status with Lost
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         819          Allow All Users to transfer the values from budget to psp
    //                         957          Regard Indirect Cost from Item
    // 002 2022-11-07  stw                  Skip Blocked Job Check when Job is closed
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS127  2020-10-21  DAKO    HIS127       New Field "HISCustomer Reference"
    // 002 HIS146  2020-10-29  DAKO    HIS146       Update Customer reference in Budget Lines
    // 003 HIS148  2020-11-12  DAKO    200040539    New Field "Job Description" (FlowField)
    // 004 HIS168  2021-01-11  DAKO    100060217    Take Work Status from Work Package
    // 005 HIS310  2021-08-02  DAKO    200053731    New Field "Print Order No. Addition"
    // 006 HIS321  2021-08-04  DAKO    KT1467       New Function "CheckWorkStatus"
    // 007 HIS301  2021-08-31  DAKO    200053730    New Field "Differ. Budget Calculation", new Functions "DetailedBudgetIntoPSPLine", "TransferDetailedBudgetQty"
    // 008 HIS397  2022-02-23  DAKO    200066082    WorkPackage - OnValidate - Transfer "Sales Budget Blocked"
    // 009 HIS     2023-09-06  DAKO                 New Field "Supplement Number"
    // 010 HIS     2023-09-06  DAKO                 New Field "Sub-Project Leader"
    DataCaptionFields = "Job No.", "Version No.", "Line No.";
    Description = 'KVS: Add DatacaptionFields';
    fields
    {
        modify("Unit Cost (LCY)")
        {
            Description = 'KVS Editable no';

            //Unsupported feature: Property Insertion (Editable) on ""Unit Cost (LCY)"(Field 13)".

        }
        // ToDo : Job Status
        // modify("Job Status")
        // {
        //     OptionCaption = 'Planning,Quote,Order,Completed,,,,,Lost';

        //     //Unsupported feature: Property Modification (OptionString) on ""Job Status"(Field 40)".

        //     Description = 'KVS Extend with Lost';
        // }
        modify("Job Progress %")
        {

            //Unsupported feature: Property Insertion (DecimalPlaces) on ""Job Progress %"(Field 120)".

            Description = 'KVS Editable No, Decimalplaces = 2:2';

            //Unsupported feature: Property Insertion (Editable) on ""Job Progress %"(Field 120)".

        }


        //Unsupported feature: Code Modification on "Type(Field 7).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetJob;

        // START PSA193.stw + PSA213.stw
        #4..68

        // start psa110.mr + psa116.mr + psa126.mr + PSA186.stw
        if (Type = Type::"Work Package") and ("Line No." <> 0) then begin
          "Starting Date" := Job."Starting Date";
          "Ending Date" := Job."Ending Date";
          // START PSA193.stw
          Validate("Ending Date"); // Calculate duration?
          // STOP PSA193.stw
        #77..88
        GetPSPHeader;
        Active := PSPHeader.Active;
        // stop psa199.mr
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..71
          // START KVS001.stw
          // "Starting Date" := Job."Starting Date";
          "Starting Date" := ExtPSAJobPSPLine.GetStartingDate(Rec);
          // "Ending Date" := Job."Ending Date";
          "Ending Date" := ExtPSAJobPSPLine.GetEndingDate(Rec);
          // STOP KVS001.stw
        #74..91
        */
        //end;


        //Unsupported feature: Code Modification on ""No."(Field 8).OnValidate".

        //trigger "(Field 8)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA193.stw + PSA213.stw
        CheckJobBlocked(true,true,false);
        // STOP PSA193.stw + PSA213.stw
        #4..93
        Description := WorkPackage.Description;
        // start psa141.mr
        "Description 2" := WorkPackage."Description 2";
        // START PSA193.stw
        GetDiffSalesText;
        // STOP PSA193.stw
        #100..117

        Validate("Work Type Code",WorkPackage."Work Type Code");

        "Time Posting w. Progress" := WorkPackage."Time Posting w. Progress";
        if Job.Status = Job.Status::Completed then
          Requisition := false
        else
          Requisition := WorkPackage.Requisition;
        #126..167
        // START PSA193.stw
        "No Consideration in Planning" := WorkPackage."No Consideration in Planning";
        // STOP PSA193.stw

        GetJob;
        // START PSA162.stw
        #174..181
        "Calculation Base EVA" := WorkPackage."Calculation Base EVA";
        "Automatic Progess Calculation" := WorkPackage."Automatic Progress Calculation";
        //Stop psa222.tst
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..96
        // HIS301.DAKO++
        "Differ. Budget Calculation" := WorkPackage."Differ. Budget Calculation";
        // HIS301.DAKO--
        #97..120
        // HIS168.DAKO++
        "Work Status" := WorkPackage."Work Status";
        // HIS168.DAKO--

        "Time Posting w. Progress" := WorkPackage."Time Posting w. Progress";
        // START KVS001.stw
        // IF Job.Status = Job.Status::Completed THEN
        if Job.Status in [Job.Status::Completed,Job.Status::Lost] then
        // STOP KVS013.stw
        #123..170
        // START KVS001.stw
        Addendum := WorkPackage.Addendum;
        // STOP KVS001.stw

        // HIS397.DAKO++
        if CurrFieldNo <> 0 then
          "Sales Budget Blocked" := WorkPackage."Sales Budget Blocked";
        // HIS397.DAKO--
        #171..184
        */
        //end;


        //Unsupported feature: Code Modification on ""Direct Unit Cost (LCY)"(Field 12).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA193.stw + PSA213.stw
        CheckJobBlocked(true,false,false);
        // STOP PSA193.stw + PSA213.stw

        CalcAmounts;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        // START KVS001.stw
        Validate("Unit Cost (LCY)",
          AdditionMgt.CalculateUnitCostFromDirectCostWithAddition(
            "Direct Unit Cost (LCY)",0,"Job No.",ExtPSAJobPSPLine.GetGenProductPostingGrp(Rec),"Starting Date"));
        // STOP KVS001.stw

        CalcAmounts;
        */
        //end;


        //Unsupported feature: Code Modification on ""Work Status"(Field 41).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // start PSA197.mr
        TestOnMilestone;
        if Milestone then
        #4..6
            ChangeInvSuspToLinkedPSPLines;
        // stop PSA197.mr

        // START PSA193.stw + PSA213.stw
        CheckJobBlocked(true,false,false);
        // STOP PSA193.stw + PSA213.stw

        // start psa166.mr
        CalcFields("Job Status");
        #16..21
        // START PSA186.stw
        GetJobSetup;
        // STOP PSA186.stw
        if not JobSetup."Job Posting in Quote" and
           (("Work Status" = "Work Status"::"in progress") or
            ("Work Status" = "Work Status"::open)) and
           (Status = Status::Quote)
        #29..69
            "Job Progress %" := 99;
        end;
        //stop psa222.tst
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
        // START KVS002.stw
        if not SkipBlockedCheck then
        // STOP KVS002.stw
          // START PSA193.stw + PSA213.stw
          CheckJobBlocked(true,false,false);
          // STOP PSA193.stw + PSA213.stw
        #13..24
        // START KVS001.stw
        // IF NOT JobSetup."Default Job Posting in Quote" AND
        if not ExtPSAJobPSPLine.IsPostingInQuoteAllowed(Rec) and
        // STOP KVS001.stw
        #26..72
        */
        //end;


        //Unsupported feature: Code Modification on "Status(Field 203).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA186.stw
        GetJobSetup;
        // STOP PSA186.stw
        if not JobSetup."Job Posting in Quote" and
           ("Work Status" = "Work Status"::"in progress") and
           (Status = Status::Quote)
        then
        #8..48
        end;

        // start psa133.mr
        if not JobSetup."Job Posting in Quote" and
           (Status = Status::Quote)
        then begin
          CalcFields("Usage Quantity (Base)","Sale Quantity (Base)");
        #56..63
        // START PSA176.stw
        // TransferStatusIntoJobToDos;
        // STOP PSA177.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        // START KVS001.stw
        // IF NOT JobSetup."Default Job Posting in Quote" AND
        if not ExtPSAJobPSPLine.IsPostingInQuoteAllowed(Rec) and
        // STOP KVS001.stw
        #5..51
        // START KVS001.stw
        // IF NOT JobSetup."Default Job Posting in Quote" AND
        if not ExtPSAJobPSPLine.IsPostingInQuoteAllowed(Rec) and
        // STOP KVS001.stw
        #53..66
        */
        //end;
        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS127.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rJob: Record Job;
                rCustRef: Record "HISCustomer Reference";
                fCustRef: Page "HISCustomer References";
            begin
                // HIS126.DAKO++
                rJob.Get("Job No.");
                FilterGroup(2);
                rCustRef.SetRange("Job No.", "Job No.");
                FilterGroup(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode := true;
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal = ACTION::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    Validate("HISCustomer Reference", rCustRef."Customer Reference No.");
                end;
                // HIS126.DAKO--
            end;

            trigger OnValidate()
            var
                rBudgetLine: Record "KVSPSA Job Budget Line";
            begin
                // HIS146.DAKO++
                if "HISCustomer Reference" <> '' then begin
                    rBudgetLine.SetRange("Job No.", "Job No.");
                    rBudgetLine.SetRange("Job Budget Name", "Job Budget Name");
                    rBudgetLine.SetRange("Version No.", "Version No.");
                    rBudgetLine.SetRange("PSP Line No.", "Line No.");
                    if rBudgetLine.FindSet(true) then
                        repeat
                            if rBudgetLine."HISCustomer Reference" = '' then begin
                                rBudgetLine."HISCustomer Reference" := "HISCustomer Reference";
                                rBudgetLine.Modify;
                            end;
                        until rBudgetLine.Next = 0;
                end;
                // HIS146.DAKO--
            end;
        }
        field(50005; "HISPrint Order No. Addition"; Boolean)
        {
            Caption = 'Print Order No. Addition';
            DataClassification = CustomerContent;
            Description = 'HIS310.DAKO';

            trigger OnValidate()
            var
                WorkPackage: Record "KVSPSAWork Package";
            begin
                // HIS310.DAKO++
                if "HISPrint Order No. Addition" then begin
                    TestField(Type, Type::"Work Package");
                    WorkPackage.Get("No.");
                    WorkPackage.TestField("HISAdd. Order No. Text");
                end;
                // HIS310.DAKO--
            end;
        }
        field(50010; "HISJob Decription"; Text[100])
        {
            CalcFormula = Lookup(Job.Description WHERE("No." = FIELD("Job No.")));
            Caption = 'Job Description';
            Description = 'HIS148.DAKO';
            FieldClass = FlowField;
        }
        field(50020; "HISDiffer. Budget Calculation"; Boolean)
        {
            Caption = 'Differ. Budget Calculation';
            DataClassification = CustomerContent;
            Description = 'HIS301.DAKO';
        }
        field(50051; "HISSupplement Number"; Code[20])
        {
            Caption = 'Supplement Number';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
            TableRelation = "HISSupplement Number".Code;
        }
        field(50100; "HISCalc. Amount"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Line"."HISCalc. Cost Amount" WHERE("Job No." = FIELD("Job No."),
                                                                               "Job Budget Name" = FIELD("Job Budget Name"),
                                                                               "Version No." = FIELD("Version No."),
                                                                               "PSP Line No." = FIELD("Line No.")));
            Caption = 'Calc. Amount';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50500; "HISPSP Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50501; "HISPSP Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50502; "HISPSPAdministration Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Administration Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50503; "HISPSP Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Sales Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50504; "HISPSP Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Risk Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50505; "HISPSP Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Interest Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50509; "HISPSPTotalCost with Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50510; "HISBudgetOverheadLevel 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISOverhead Level 1 (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                     "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                     "Version No." = FIELD("Version No."),
                                                                                     "PSP Line No." = FIELD("Line No."),
                                                                                     "Sales Budget" = CONST(false)));
            Caption = 'Budget Overhead Level 1 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; "HISBudgetOverheadLevel 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISOverhead Level 2 (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                     "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                     "Version No." = FIELD("Version No."),
                                                                                     "PSP Line No." = FIELD("Line No."),
                                                                                     "Sales Budget" = CONST(false)));
            Caption = 'Budget Overhead Level 2 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; "HISBudget Administr. Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISAdministrationOverhead(LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                            "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                            "Version No." = FIELD("Version No."),
                                                                                            "PSP Line No." = FIELD("Line No."),
                                                                                            "Sales Budget" = CONST(false)));
            Caption = 'Budget Administration Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; "HISBudget Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISSales Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                   "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                   "Version No." = FIELD("Version No."),
                                                                                   "PSP Line No." = FIELD("Line No."),
                                                                                   "Sales Budget" = CONST(false)));
            Caption = 'Budget Sales Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; "HISBudget Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISRisk Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                  "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                  "Version No." = FIELD("Version No."),
                                                                                  "PSP Line No." = FIELD("Line No."),
                                                                                  "Sales Budget" = CONST(false)));
            Caption = 'Budget Risk Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; "HISBudgetInterestOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISInterest Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                      "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                      "Version No." = FIELD("Version No."),
                                                                                      "PSP Line No." = FIELD("Line No."),
                                                                                      "Sales Budget" = CONST(false)));
            Caption = 'Budget Interest Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; "HISBudgetTotalCost w Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISTotalCostwithOverhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                             "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                             "Version No." = FIELD("Version No."),
                                                                                             "PSP Line No." = FIELD("Line No."),
                                                                                             "Sales Budget" = CONST(false)));
            Caption = 'Budget Total Cost including Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50520; "HISUsg. Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISOverhead Level 1 (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                 "Entry Type" = CONST(Usage),
                                                                                 "Posting Date" = FIELD("Date Filter"),
                                                                                 "KVSPSAWork Package Code" = FIELD("No."),
                                                                                 "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                 "KVSPSATask Code" = FIELD("Task Code"),
                                                                                 "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                 "KVSADVDeposit Code" = CONST('')
                                                                                 //Advance = CONST(false),
                                                                                 //"Prepayment Received/Payed" = CONST(false),
                                                                                 //"Prepayment Closing" = CONST(false),
                                                                                 //"Clear unreal. Advance" = CONST(false)
                                                                                 ));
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
            CalcFormula = Sum("Job Ledger Entry"."HISOverhead Level 2 (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                 "Entry Type" = CONST(Usage),
                                                                                 "Posting Date" = FIELD("Date Filter"),
                                                                                 "KVSPSAWork Package Code" = FIELD("No."),
                                                                                 "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                 "KVSPSATask Code" = FIELD("Task Code"),
                                                                                 "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                 "KVSADVDeposit Code" = CONST('')
                                                                                 //Advance = CONST(false),
                                                                                 //"Prepayment Received/Payed" = CONST(false),
                                                                                 //"Prepayment Closing" = CONST(false),
                                                                                 //"Clear unreal. Advance" = CONST(false)
                                                                                 ));
            Caption = 'Usage Overhead Level 2 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50522; "HISUsgAdministration Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISAdministrationOverhead(LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                        "Entry Type" = CONST(Usage),
                                                                                        "Posting Date" = FIELD("Date Filter"),
                                                                                        "KVSPSAWork Package Code" = FIELD("No."),
                                                                                        "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                        "KVSPSATask Code" = FIELD("Task Code"),
                                                                                        "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                        "KVSADVDeposit Code" = CONST('')
                                                                                        // Advance = CONST(false),
                                                                                        // "Prepayment Received/Payed" = CONST(false),
                                                                                        // "Prepayment Closing" = CONST(false),
                                                                                        // "Clear unreal. Advance" = CONST(false)
                                                                                        ));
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
            CalcFormula = Sum("Job Ledger Entry"."HISSales Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                               "Entry Type" = CONST(Usage),
                                                                               "Posting Date" = FIELD("Date Filter"),
                                                                               "KVSPSAWork Package Code" = FIELD("No."),
                                                                               "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                               "KVSPSATask Code" = FIELD("Task Code"),
                                                                               "KVSPSAStep Code" = FIELD("Step Code"),
                                                                               "KVSADVDeposit Code" = CONST('')
                                                                            //    Advance = CONST(false),
                                                                            //    "Prepayment Received/Payed" = CONST(false),
                                                                            //    "Prepayment Closing" = CONST(false),
                                                                            //    "Clear unreal. Advance" = CONST(false)
                                                                            ));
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
            CalcFormula = Sum("Job Ledger Entry"."HISRisk Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                              "Entry Type" = CONST(Usage),
                                                                              "Posting Date" = FIELD("Date Filter"),
                                                                              "KVSPSAWork Package Code" = FIELD("No."),
                                                                              "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                              "KVSPSATask Code" = FIELD("Task Code"),
                                                                              "KVSPSAStep Code" = FIELD("Step Code"),
                                                                              "KVSADVDeposit Code" = CONST('')
                                                                            //   Advance = CONST(false),
                                                                            //   "Prepayment Received/Payed" = CONST(false),
                                                                            //   "Prepayment Closing" = CONST(false),
                                                                            //   "Clear unreal. Advance" = CONST(false)
                                                                            ));
            Caption = 'Usage Risk Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50525; "HISUsgInterest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISInterest Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                  "Entry Type" = CONST(Usage),
                                                                                  "Posting Date" = FIELD("Date Filter"),
                                                                                  "KVSPSAWork Package Code" = FIELD("No."),
                                                                                  "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                  "KVSPSATask Code" = FIELD("Task Code"),
                                                                                  "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                  "KVSADVDeposit Code" = CONST('')
                                                                                //   Advance = CONST(false),
                                                                                //   "Prepayment Received/Payed" = CONST(false),
                                                                                //   "Prepayment Closing" = CONST(false),
                                                                                //   "Clear unreal. Advance" = CONST(false)
                                                                                ));
            Caption = 'Usage Interest Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50529; "HISUsgTotal Cost with Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISTotalCostwithOverhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                         "Entry Type" = CONST(Usage),
                                                                                         "Posting Date" = FIELD("Date Filter"),
                                                                                         "KVSPSAWork Package Code" = FIELD("No."),
                                                                                         "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                         "KVSPSATask Code" = FIELD("Task Code"),
                                                                                         "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                         "KVSADVDeposit Code" = CONST('')
                                                                                        //  Advance = CONST(false),
                                                                                        //  "Prepayment Received/Payed" = CONST(false),
                                                                                        //  "Prepayment Closing" = CONST(false),
                                                                                        //  "Clear unreal. Advance" = CONST(false)
                                                                                        ));
            Caption = 'Usage Total Cost including Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50530; "HISFC Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50531; "HISFC Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50532; "HISFC Administration Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Administration Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50533; "HISFC Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Sales Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50534; "HISFC Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Risk Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50535; "HISFC Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Interest Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50539; "HISFCTotal Cost with Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50590; "HISSubtPSPTotal Cost w Oh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal PSP Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50591; "HISSubtBudgTotalCost w Oh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Budget Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50592; "HISSubtUsgTotal Cost w Oh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Usage Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50593; "HISSubtFCTotal Cost w Oh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Forecast Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50600; "HISQuantity FC"; Decimal)
        {
            BlankZero = true;
            Caption = 'Forecast Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50601; "HISTotal Cost (LCY) FC"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Forecast Total Cost (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50602; "HISTotal Price (LCY) FC"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Forecast Total Price (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50605; "HISSubtotal Quantity FC"; Decimal)
        {
            BlankZero = true;
            Caption = 'Subtotal Forecast Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50606; "HISSubtotalTotal Cost (LCY) FC"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 2;
            Caption = 'Subtotal Forecast Total Cost (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50610; HISAddendum; Boolean)
        {
            Caption = 'Addendum';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50611; "HISEffort Range Code"; Code[20])
        {
            Caption = 'Effort Range Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "HISEffort Range";
        }
        field(50615; "HISCommitment w OH Lvl 1 (LCY)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("Purchase Line"."HISOutstAmt w. OH Lvl 1 (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                     "Job No." = FIELD("Job No."),
                                                                                     "KVSPSAWork Package Code" = FIELD("No."),
                                                                                     "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                     "KVSPSATask Code" = FIELD("Task Code"),
                                                                                     "KVSPSAStep Code" = FIELD("Step Code")));
            Caption = 'Commitment with Overhead Level 1 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50616; "HISSubtotalCommit w OH L1(LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Subtotal Commitment with Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50617; "HISCommitment w OH Lvl 2 (LCY)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("Purchase Line"."HISOutstAmt w. OH Lvl 2 (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                     "Job No." = FIELD("Job No."),
                                                                                     "KVSPSAWork Package Code" = FIELD("No."),
                                                                                     "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                     "KVSPSATask Code" = FIELD("Task Code"),
                                                                                     "KVSPSAStep Code" = FIELD("Step Code")));
            Caption = 'Commitment with Overhead Level 2 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50618; "HISSubtotalCommit w OH L2(LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Subtotal Commitment with Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50800; "HISOutlineAgreementPerformance"; Boolean)
        {
            Caption = 'Outline Agreement Performance';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50801; "HISOutline Agreement No."; Code[20])
        {
            Caption = 'Outline Agreement No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "HISOutline Agreement";
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAJobPSPLine"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
    keys
    {
        //     key(Key1; "HISOutline Agreement No.", Active)
        //     {
        //         SumIndexFields = "Total Price (LCY)";
        //     }
    }


    //Unsupported feature: Code Modification on "InitNewRecord(PROCEDURE 5025926)".

    //procedure InitNewRecord();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA193.stw
    Type := xRec.Type;

    GetJob;
    "Starting Date" := Job."Starting Date";
    Validate("Ending Date",Job."Ending Date"); // Calc. of Duration

    "Invoice Currency Factor" := Job."Invoice Currency Factor";
    "Invoice Currency Date" := Job."Invoice Currency Date";
    // STOP PSA193.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
    // START KVS001.stw
    // "Starting Date" := Job."Starting Date";
    "Starting Date" := ExtPSAJobPSPLine.GetStartingDate(Rec);
    // STOP KVS001.stw
    #6..10
    */
    //end;


    //Unsupported feature: Code Modification on "BudgetIntoPSPLine(PROCEDURE 5025909)".

    //procedure BudgetIntoPSPLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // start psa171.mr
    if not "Budget calculation" or Blocked then
      exit;
    //start psa223.mr
    if not "WP-BOM in Usage" then
    //stop psa223.mr
      TransferBudgetQty;

    //IF Quantity = 0 THEN
    //  Quantity := 1;
    #11..45

    Modify(true);
    // stop psa171.mr
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
    if not "WP-BOM in Usage" then begin
    //stop psa223.mr
      // HIS301.DAKO++
      if "Differ. Budget Calculation" then
        ExtPSAJobPSPLine.DetailedBudgetIntoPSPLine(Rec,CostSum,PriceSum,DiscountSum,PriceSumFCY,DiscountSumFCY);
      SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
      if "Differ. Budget Calculation" then
        ExtPSAJobPSPLine.TransferDetailedBudgetQty(Rec)
      else
      // HIS301.DAKO--
        TransferBudgetQty;
    end;

    // START KVS001.stw
    SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
    // STOP KVS001.stw
    #8..48

    // START KVS001.stw
    SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange;
    // STOP KVS001.stw
    */
    //end;

    //Unsupported feature: Property Deletion (Local) on "UpdateSalesPriceLCY(PROCEDURE 5025858)".



    //Unsupported feature: Code Modification on "UpdateSalesPriceLCY(PROCEDURE 5025858)".

    //procedure UpdateSalesPriceLCY();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GLSetupLoc.Get;
    CalcFields("Job Invoice Currency Code");
    if "Job Invoice Currency Code" <> '' then begin
    #4..13
    end else begin
      "Unit Price (LCY)" := "Unit Price (ICY)";
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // KVS: Set Global
    #1..16
    */
    //end;


    //Unsupported feature: Code Modification on "FillSumLinesForPage(PROCEDURE 5025881)".

    //procedure FillSumLinesForPage();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA182.stw
    CalcFields(
      "Subtotal Total Qty.",
    #4..50
    // STOP PSA194.stw

    // STOP PSA182.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..53

    // START KVS001.stw
    "Commitment w. OH Lvl 1 (LCY)" := "Subtotal Commit w. OH L1 (LCY)";
    "Commitment w. OH Lvl 2 (LCY)" := "Subtotal Commit w. OH L2 (LCY)";

    "PSP Total Cost with Oh. (LCY)" := "Subt.PSP Total Cost w.Oh.(LCY)";
    "Budget Total Cost w. Oh. (LCY)" := "SubtBudg. TotalCost w.Oh.(LCY)";
    "Usg. Total Cost with Oh. (LCY)" := "Subt.Usg.Total Cost w.Oh.(LCY)";
    "FC Total Cost with Oh. (LCY)" := "Subt.FC Total Cost w.Oh.(LCY)";
    "Quantity FC" := "Subtotal Quantity FC";
    "Total Cost (LCY) FC" := "Subtotal Total Cost (LCY) FC";
    // STOP KVS001.stw
    */
    //end;

    // local procedure _KVSF_()
    // begin
    // end;

    procedure SetSkipBlockedTest(NewSkipBlockedCheck: Boolean)
    begin
        // START KVS002.stw
        SkipBlockedCheck := NewSkipBlockedCheck;
        // STOP KVS002.stw
    end;

    var
        _KVSV_: Integer;
        AdditionMgt: Codeunit "HISAddition Mgt.";
        SingleInstanceMgt: Codeunit "HISSingle Instance Mgt";
        ExtPSAJobPSPLine: Codeunit "HISExt. PSA Job PSP Line";
        WorkStatusErr: Integer;
        SkipBlockedCheck: Boolean;
}

