tableextension 50205 "HISKVSPSAJobPSPLine" extends KVSPSAJobPSPLine
{
    DataCaptionFields = "Job No.", "Version No.", "Line No.";
    fields
    {
        modify(type)
        {
            trigger onaftervalidate()
            var
                ExtPSAJobPSPLine: codeunit HISExtPSAJobPSPLine;
            begin
                if (Rec.Type = Rec.Type::"Work Package") and
                    (Rec."Line No." <> 0)
                then begin
                    Rec."Starting Date" := ExtPSAJobPSPLine.GetStartingDate(rec);
                    Rec."Ending Date" := ExtPSAJobPSPLine.GetEndingDAte(rec);
                end;
            end;
        }
        modify("No.")
        {
            trigger onaftervalidate()
            var
                KVSPSAWorkPackage: Record "KVSPSAWork Package";
            begin
                if (Rec."No." = '') or
                    (Rec.Type <> Rec.Type::"Work Package")
                then
                    exit;
                KVSPSAWorkPackage.Get(Rec."No.");
                Rec."HISEffort Range Code" := KVSPSAWorkPackage."HISEffort Range Code";
            end;
        }
        modify("Work status")
        {
            trigger onbeforevalidate()
            begin
                CheckWorkStatus();
            end;

            trigger onaftervalidate()
            var
                ExtPSAJobPSPLine: codeunit HISExtPSAJobPSPLine;
                LineStatusQuoteErr: Label 'Line %1 %2 %3 is still on Quote.', Comment = '%1 = PositionNo,%2 =No ,%3 = Description';
            begin
                IF NOT ExtPSAJobPSPLine.IsPostingInQuoteAllowed(Rec) AND
                   (Rec."Work Status" in [Enum::KVSPSAWorkStatusType::"in progress", Enum::KVSPSAWorkStatusType::open]) AND
                   (Rec.PSPStatus = Enum::"Job Status"::Quote)
                THEN
                    ERROR(LineStatusQuoteErr, "Position No.", "No.", Description);
            end;
        }
        modify(PSPstatus)
        {
            Trigger onafterValidate()
            var
                ExtPSAJobPSPLine: codeunit HISExtPSAJobPSPLine;
                StatusChangeWithEntriesErr: Label 'Job ledger entries exist for WBS line %1 %2, %3. You can no longer select the Quote status.', Comment = '%1 = ,%2 = ,%3 = ';
            begin
                IF NOT ExtPSAJobPSPLine.IsPostingInQuoteAllowed(Rec) AND
                   (Rec."Work Status" = Enum::KVSPSAWorkStatusType::"in progress") AND
                   (Rec.PSPstatus = Enum::"Job Status"::Quote)
                THEN
                    REc."Work Status" := REc."Work Status"::open;

                IF NOT ExtPSAJobPSPLine.IsPostingInQuoteAllowed(Rec) AND
                   (Rec.PSPStatus = Enum::"Job Status"::Quote)
                THEN BEGIN
                    Rec.CALCFIELDS("Usage Quantity (Base)", "Sale Quantity (Base)");
                    IF (Rec."Sale Quantity (Base)" <> 0) OR
                        (Rec."Usage Quantity (Base)" <> 0)
                    THEN
                        Error(StatusChangeWithEntriesErr, Rec.FieldCaption("Job No."), Rec."Job No.", GetLineNoAndUniquePos());
                END;
            end;
        }
        modify("Job Progress %")
        {
            trigger onBeforevalidate()
            begin
                Rec."Job Progress %" := Round(Rec."Job Progress %", 0.01);
            end;
        }
        modify("Unit Cost (LCY)")
        {
            Description = 'KVS Editable no';

        }

        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS127.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rCustRef: Record "HISCustomer Reference";
                rJob: Record Job;
                fCustRef: Page "HISCustomer References";
            begin
                rJob.Get("Job No.");
                FilterGroup(2);
                rCustRef.SetRange("Job No.", "Job No.");
                FilterGroup(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode := true;
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal() = Action::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    Validate("HISCustomer Reference", rCustRef."Customer Reference No.");
                end;
            end;

            trigger OnValidate()
            var
                rBudgetLine: Record "KVSPSA Job Budget Line";
            begin
                if "HISCustomer Reference" <> '' then begin
                    rBudgetLine.SetRange("Job No.", "Job No.");
                    rBudgetLine.SetRange("Job Budget Name", "Job Budget Name");
                    rBudgetLine.SetRange("Version No.", "Version No.");
                    rBudgetLine.SetRange("PSP Line No.", "Line No.");
                    if rBudgetLine.FindSet(true) then
                        repeat
                            if rBudgetLine."HISCustomer Reference" = '' then begin
                                rBudgetLine."HISCustomer Reference" := "HISCustomer Reference";
                                rBudgetLine.Modify();
                            end;
                        until rBudgetLine.Next() = 0;
                end;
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
                if "HISPrint Order No. Addition" then begin
                    TestField(Type, Type::"Work Package");
                    WorkPackage.Get("No.");
                    WorkPackage.TestField("HISAdd. Order No. Text");
                end;
            end;
        }
        field(50010; "HISJob Decription"; Text[100])
        {
            CalcFormula = lookup(Job.Description where("No." = field("Job No.")));
            Caption = 'Job Description';
            Description = 'HIS148.DAKO';
            Editable = false;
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
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "HISSupplement Number".Code;
        }
        field(50100; "HISCalc. Amount"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Line"."HISCalc. Cost Amount" where(
                "Job No." = field("Job No."),
                "Job Budget Name" = field("Job Budget Name"),
                "Version No." = field("Version No."),
                "PSP Line No." = field("Line No.")));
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

            Editable = false;
        }
        field(50501; "HISPSP Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50502; "HISPSPAdministration Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Administration Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50503; "HISPSP Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Sales Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50504; "HISPSP Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Risk Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50505; "HISPSP Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Interest Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50509; "HISPSPTotalCost with Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50510; "HISBudgetOverheadLevel 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISOverhead Level 1 (LCY)" where(
                "Job No." = field("Job No."),
                      "Job Budget Name" = field("Job Budget Name"),
                      "Version No." = field("Version No."),
                      "PSP Line No." = field("Line No."),
                      "Sales Budget" = const(false)));
            Caption = 'Budget Overhead Level 1 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; "HISBudgetOverheadLevel 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISOverhead Level 2 (LCY)" where(
                "Job No." = field("Job No."),
                      "Job Budget Name" = field("Job Budget Name"),
                      "Version No." = field("Version No."),
                      "PSP Line No." = field("Line No."),
                      "Sales Budget" = const(false)));
            Caption = 'Budget Overhead Level 2 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; "HISBudget Administr. Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISAdministrationOverhead(LCY)" where(
                "Job No." = field("Job No."),
                             "Job Budget Name" = field("Job Budget Name"),
                             "Version No." = field("Version No."),
                             "PSP Line No." = field("Line No."),
                             "Sales Budget" = const(false)));
            Caption = 'Budget Administration Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; "HISBudget Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISSales Overhead (LCY)" where(
                "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No."),
                    "PSP Line No." = field("Line No."),
                    "Sales Budget" = const(false)));
            Caption = 'Budget Sales Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; "HISBudget Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISRisk Overhead (LCY)" where(
                "Job No." = field("Job No."),
                   "Job Budget Name" = field("Job Budget Name"),
                   "Version No." = field("Version No."),
                   "PSP Line No." = field("Line No."),
                   "Sales Budget" = const(false)));
            Caption = 'Budget Risk Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; "HISBudgetInterestOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISInterest Overhead (LCY)" where(
                "Job No." = field("Job No."),
                       "Job Budget Name" = field("Job Budget Name"),
                       "Version No." = field("Version No."),
                       "PSP Line No." = field("Line No."),
                       "Sales Budget" = const(false)));
            Caption = 'Budget Interest Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; "HISBudgetTotalCost w Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISTotalCostwithOverhead (LCY)" where(
                "Job No." = field("Job No."),
                              "Job Budget Name" = field("Job Budget Name"),
                              "Version No." = field("Version No."),
                              "PSP Line No." = field("Line No."),
                              "Sales Budget" = const(false)));
            Caption = 'Budget Total Cost including Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50520; "HISUsg. Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISOverhead Level 1 (LCY)" where(
                "Job No." = field("Job No."),
                  "Entry Type" = const(Usage),
                  "Posting Date" = field("Date Filter"),
                  "KVSPSAWork Package Code" = field("No."),
                  "KVSPSAPhase Code" = field("Phase Code"),
                  "KVSPSATask Code" = field("Task Code"),
                  "KVSPSAStep Code" = field("Step Code"),
                  "KVSADVDeposit Code" = const('')));
            Caption = 'Usage Overhead Level 1 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50521; "HISUsg. Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISOverhead Level 2 (LCY)" where(
                "Job No." = field("Job No."),
                  "Entry Type" = const(Usage),
                  "Posting Date" = field("Date Filter"),
                  "KVSPSAWork Package Code" = field("No."),
                  "KVSPSAPhase Code" = field("Phase Code"),
                  "KVSPSATask Code" = field("Task Code"),
                  "KVSPSAStep Code" = field("Step Code"),
                  "KVSADVDeposit Code" = const('')));
            Caption = 'Usage Overhead Level 2 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50522; "HISUsgAdministration Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISAdministrationOverhead(LCY)" where(
                "Job No." = field("Job No."),
                         "Entry Type" = const(Usage),
                         "Posting Date" = field("Date Filter"),
                         "KVSPSAWork Package Code" = field("No."),
                         "KVSPSAPhase Code" = field("Phase Code"),
                         "KVSPSATask Code" = field("Task Code"),
                         "KVSPSAStep Code" = field("Step Code"),
                         "KVSADVDeposit Code" = const('')));
            Caption = 'Usage Administration Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50523; "HISUsg. Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISSales Overhead (LCY)" where(
                "Job No." = field("Job No."),
                "Entry Type" = const(Usage),
                "Posting Date" = field("Date Filter"),
                "KVSPSAWork Package Code" = field("No."),
                "KVSPSAPhase Code" = field("Phase Code"),
                "KVSPSATask Code" = field("Task Code"),
                "KVSPSAStep Code" = field("Step Code"),
                "KVSADVDeposit Code" = const('')));
            Caption = 'Usage Sales Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50524; "HISUsg. Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISRisk Overhead (LCY)" where(
                "Job No." = field("Job No."),
                "Entry Type" = const(Usage),
                "Posting Date" = field("Date Filter"),
                "KVSPSAWork Package Code" = field("No."),
                "KVSPSAPhase Code" = field("Phase Code"),
                "KVSPSATask Code" = field("Task Code"),
                "KVSPSAStep Code" = field("Step Code"),
                "KVSADVDeposit Code" = const('')));
            Caption = 'Usage Risk Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50525; "HISUsgInterest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISInterest Overhead (LCY)" where(
                "Job No." = field("Job No."),
                   "Entry Type" = const(Usage),
                   "Posting Date" = field("Date Filter"),
                   "KVSPSAWork Package Code" = field("No."),
                   "KVSPSAPhase Code" = field("Phase Code"),
                   "KVSPSATask Code" = field("Task Code"),
                   "KVSPSAStep Code" = field("Step Code"),
                   "KVSADVDeposit Code" = const('')));
            Caption = 'Usage Interest Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50529; "HISUsgTotal Cost with Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISTotalCostwithOverhead (LCY)" where(
                "Job No." = field("Job No."),
                          "Entry Type" = const(Usage),
                          "Posting Date" = field("Date Filter"),
                          "KVSPSAWork Package Code" = field("No."),
                          "KVSPSAPhase Code" = field("Phase Code"),
                          "KVSPSATask Code" = field("Task Code"),
                          "KVSPSAStep Code" = field("Step Code"),
                          "KVSADVDeposit Code" = const('')));
            Caption = 'Usage Total Cost including Overhead (LCY)';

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

            Editable = false;
        }
        field(50531; "HISFC Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50532; "HISFC Administration Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Administration Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50533; "HISFC Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Sales Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50534; "HISFC Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Risk Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50535; "HISFC Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Interest Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50539; "HISFCTotal Cost with Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50590; "HISSubtPSPTotal Cost w Oh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal PSP Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50591; "HISSubtBudgTotalCost w Oh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Budget Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50592; "HISSubtUsgTotal Cost w Oh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Usage Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50593; "HISSubtFCTotal Cost w Oh(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Forecast Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50600; "HISQuantity FC"; Decimal)
        {
            BlankZero = true;
            Caption = 'Forecast Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;

            Editable = false;
        }
        field(50601; "HISTotal Cost (LCY) FC"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Forecast Total Cost (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50602; "HISTotal Price (LCY) FC"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Forecast Total Price (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50605; "HISSubtotal Quantity FC"; Decimal)
        {
            BlankZero = true;
            Caption = 'Subtotal Forecast Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;

            Editable = false;
        }
        field(50606; "HISSubtotalTotal Cost (LCY) FC"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 2;
            Caption = 'Subtotal Forecast Total Cost (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50610; HISAddendum; Boolean)
        {
            Caption = 'Addendum';
            DataClassification = CustomerContent;

        }
        field(50611; "HISEffort Range Code"; Code[20])
        {
            Caption = 'Effort Range Code';
            DataClassification = CustomerContent;

            TableRelation = "HISEffort Range";
        }
        field(50615; "HISCommitment w OH Lvl 1 (LCY)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Purchase Line"."HISOutstAmt w. OH Lvl 1 (LCY)" where("Document Type" = const(Order),
                      "Job No." = field("Job No."),
                      "KVSPSAWork Package Code" = field("No."),
                      "KVSPSAPhase Code" = field("Phase Code"),
                      "KVSPSATask Code" = field("Task Code"),
                      "KVSPSAStep Code" = field("Step Code")));
            Caption = 'Commitment with Overhead Level 1 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50616; "HISSubtotalCommit w OH L1(LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Subtotal Commitment with Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50617; "HISCommitment w OH Lvl 2 (LCY)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Purchase Line"."HISOutstAmt w. OH Lvl 2 (LCY)" where("Document Type" = const(Order),
                      "Job No." = field("Job No."),
                      "KVSPSAWork Package Code" = field("No."),
                      "KVSPSAPhase Code" = field("Phase Code"),
                      "KVSPSATask Code" = field("Task Code"),
                      "KVSPSAStep Code" = field("Step Code")));
            Caption = 'Commitment with Overhead Level 2 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50618; "HISSubtotalCommit w OH L2(LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Subtotal Commitment with Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50800; HISOutlineAgreementPerformance; Boolean)
        {
            Caption = 'Outline Agreement Performance';
            DataClassification = CustomerContent;

        }
        field(50801; "HISOutline Agreement No."; Code[20])
        {
            Caption = 'Outline Agreement No.';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "HISOutline Agreement";
        }

    }
    keys
    {
        key(HISKey1; "HISOutline Agreement No.")
        {
        }
    }

    trigger OnAfterModify()
    var
        SingleInstanceMgt: Codeunit "HISSingle Instance Mgt";
    begin
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange();
    end;

    procedure SetSkipBlockedTest(NewSkipBlockedCheck: Boolean)
    begin
        // START KVS002.stw
        SkipBlockedCheck := NewSkipBlockedCheck;
        // STOP KVS002.stw
    end;

    local procedure CheckWorkStatus()
    var
        rWorkPackage: Record "KVSPSAWork Package";
        C_KVS_WorkStatusErr: Label 'You are not allowed to use Work Status %1, because Work Package has Status %2.';
    begin
        if Rec.Type <> Rec.Type::"Work Package" then
            exit;
        if not rWorkPackage.Get(Rec."No.") then
            exit;
        case rWorkPackage."HISWork Status" of
            rWorkPackage."HISWork Status"::open:

                if not (Rec."Work Status" in [Rec."Work Status"::open, Rec."Work Status"::finished, Rec."Work Status"::canceled]) then
                    Error(C_KVS_WorkStatusErr, Rec."Work Status", rWorkPackage."HISWork Status");
            rWorkPackage."HISWork Status"::"in progress":

                if not (Rec."Work Status" in [Rec."Work Status"::"in progress", Rec."Work Status"::finished, Rec."Work Status"::canceled]) then
                    Error(C_KVS_WorkStatusErr, Rec."Work Status", rWorkPackage."HISWork Status");
        end;
    end;

    var
        SkipBlockedCheck: Boolean;
}
