// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-26  AnMa    200180866   new field "HISApproved on"

tableextension 50205 HISKVSPSAJobPSPLine extends KVSPSAJobPSPLine
{
    DataCaptionFields = "Job No.", "Version No.", "Line No.";
    fields
    {
        modify("Job Progress %")
        {
            trigger OnBeforeValidate()
            begin
                Rec."Job Progress %" := Round(Rec."Job Progress %", 0.01);
            end;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                KVSPSAWorkPackage: Record "KVSPSAWork Package";
            begin
                if (Rec."No." = '') or
                    (Rec.Type <> Rec.Type::"Work Package")
                then
                    exit;
                KVSPSAWorkPackage.Get(Rec."No.");
                Rec.HISEffortRangeCode := KVSPSAWorkPackage.HISEffortRangeCode;
                Rec.HISOrderCategoryCode := KVSPSAWorkPackage.HISOrderCategoryCode;
            end;
        }
        modify(PSPStatus)
        {
            trigger OnAfterValidate()
            var
                ExtPSAJobPSPLine: Codeunit HISExtPSAJobPSPLine;
                StatusChangeWithEntriesErr: Label 'Job ledger entries exist for WBS line %1 %2, %3. You can no longer select the Quote status.', Comment = '%1 = ,%2 = ,%3 = ';
            begin
                if not ExtPSAJobPSPLine.IsPostingInQuoteAllowed(Rec) and
                   (Rec."Work Status" = Enum::KVSPSAWorkStatusType::"in progress") and
                   (Rec.PSPStatus = Enum::"Job Status"::Quote)
                then
                    Rec."Work Status" := Rec."Work Status"::open;

                if not ExtPSAJobPSPLine.IsPostingInQuoteAllowed(Rec) and
                   (Rec.PSPStatus = Enum::"Job Status"::Quote)
                then begin
                    Rec.CalcFields("Usage Quantity (Base)", "Sale Quantity (Base)");
                    if (Rec."Sale Quantity (Base)" <> 0) or
                        (Rec."Usage Quantity (Base)" <> 0)
                    then
                        Error(StatusChangeWithEntriesErr, Rec.FieldCaption("Job No."), Rec."Job No.", GetLineNoAndUniquePos());
                end;
            end;
        }
        modify(Type)
        {
            trigger OnAfterValidate()
            var
                ExtPSAJobPSPLine: Codeunit HISExtPSAJobPSPLine;
            begin
                if (Rec.Type = Rec.Type::"Work Package") and
                    (Rec."Line No." <> 0)
                then begin
                    Rec."Starting Date" := ExtPSAJobPSPLine.GetStartingDate(Rec);
                    Rec."Ending Date" := ExtPSAJobPSPLine.GetEndingDate(Rec);
                end;
            end;
        }
        modify("Unit Cost (LCY)")
        {
            Description = 'KVS Editable no';
        }
        modify("Work Status")
        {
            trigger OnBeforeValidate()
            begin
                CheckWorkStatus();
            end;

            trigger OnAfterValidate()
            var
                ExtPSAJobPSPLine: Codeunit HISExtPSAJobPSPLine;
                LineStatusQuoteErr: Label 'Line %1 %2 %3 is still on Quote.', Comment = '%1 = PositionNo,%2 =No ,%3 = Description';
            begin
                if not ExtPSAJobPSPLine.IsPostingInQuoteAllowed(Rec) and
                   (Rec."Work Status" in [Enum::KVSPSAWorkStatusType::"in progress", Enum::KVSPSAWorkStatusType::open]) and
                   (Rec.PSPStatus = Enum::"Job Status"::Quote)
                then
                    Error(LineStatusQuoteErr, "Position No.", "No.", Description);
            end;
        }
        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS127.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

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
        // Start HIS Ticket#200180866 
        field(50030; "HISApproved on"; Date)
        {
            Caption = 'Approved On', comment = 'Abgenommen am';
            DataClassification = CustomerContent;
        }
        // Stop HIS Ticket#200180866 
        field(50051; "HISSupplement Number"; Code[20])
        {
            Caption = 'Supplement Number';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = HISSupplementNumber.Code;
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
        field(50500; HISPSPOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50501; HISPSPOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50502; HISPSPAdministrationOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Administration Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50503; HISPSPSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Sales Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50504; HISPSPRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Risk Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50505; HISPSPInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Interest Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50508; HISPSPTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Total Cost including Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50509; HISPSPTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Total Cost including Overheads Level 1+2 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50510; HISBudgetOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.OverheadLevel1LCY where(
                JobNo = field("Job No."),
                      JobBudgetName = field("Job Budget Name"),
                      VersionNo = field("Version No."),
                      PSPLineNo = field("Line No."),
                      SalesBudget = const(false)));
            Caption = 'Budget Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; HISBudgetOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.OverheadLevel2LCY where(
                JobNo = field("Job No."),
                      JobBudgetName = field("Job Budget Name"),
                      VersionNo = field("Version No."),
                      PSPLineNo = field("Line No."),
                      SalesBudget = const(false)));
            Caption = 'Budget Overhead Level 2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; HISBudgetAdministrOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.AdministrationOverheadLCY where(
                JobNo = field("Job No."),
                             JobBudgetName = field("Job Budget Name"),
                             VersionNo = field("Version No."),
                             PSPLineNo = field("Line No."),
                             SalesBudget = const(false)));
            Caption = 'Budget Administration Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; HISBudgetSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.SalesOverheadLCY where(
                JobNo = field("Job No."),
                    JobBudgetName = field("Job Budget Name"),
                    VersionNo = field("Version No."),
                    PSPLineNo = field("Line No."),
                    SalesBudget = const(false)));
            Caption = 'Budget Sales Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; HISBudgetRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.RiskOverheadLCY where(
                JobNo = field("Job No."),
                   JobBudgetName = field("Job Budget Name"),
                   VersionNo = field("Version No."),
                   PSPLineNo = field("Line No."),
                   SalesBudget = const(false)));
            Caption = 'Budget Risk Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; HISBudgetInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.InterestOverheadLCY where(
                JobNo = field("Job No."),
                       JobBudgetName = field("Job Budget Name"),
                       VersionNo = field("Version No."),
                       PSPLineNo = field("Line No."),
                       SalesBudget = const(false)));
            Caption = 'Budget Interest Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50518; HISBudgetTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.TotalCostWithOhL1LCY where(
                JobNo = field("Job No."),
                              JobBudgetName = field("Job Budget Name"),
                              VersionNo = field("Version No."),
                              PSPLineNo = field("Line No."),
                              SalesBudget = const(false)));
            Caption = 'Budget Total Cost including Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; HISBudgetTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.TotalCostWithOhL2LCY where(
                JobNo = field("Job No."),
                              JobBudgetName = field("Job Budget Name"),
                              VersionNo = field("Version No."),
                              PSPLineNo = field("Line No."),
                              SalesBudget = const(false)));
            Caption = 'Budget Total Cost including Overhead Level 1+2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50520; HISUsageOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.OverheadLevel1LCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("No."),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                ADVDepositCode = const('')));
            Caption = 'Usage Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50521; HISUsageOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.OverheadLevel2LCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("No."),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                ADVDepositCode = const('')));
            Caption = 'Usage Overhead Level 2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50522; HISUsageAdministrationOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.AdministrationOverheadLCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("No."),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                ADVDepositCode = const('')));
            Caption = 'Usage Administration Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50523; HISUsageSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.SalesOverheadLCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("No."),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                ADVDepositCode = const('')));
            Caption = 'Usage Sales Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50524; HISUsgRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.RiskOverheadLCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("No."),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                ADVDepositCode = const('')));
            Caption = 'Usage Risk Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50525; HISUsageInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.InterestOverheadLCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("No."),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                ADVDepositCode = const('')));
            Caption = 'Usage Interest Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50529; HISUsageTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.TotalCostWithOhL2LCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("No."),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                ADVDepositCode = const('')));
            Caption = 'Usage Total Cost including Overhead Level 1+2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50530; HISFCOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50531; HISFCOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50532; HISFCAdministrationOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Administration Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50533; HISFCSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Sales Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50534; HISFCRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Risk Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50535; HISFCInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Interest Overhead (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50536; HISUsageTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.TotalCostWithOhL1LCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("No."),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                ADVDepositCode = const('')));
            Caption = 'Usage Total Cost including Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50539; HISFCTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead Level 1+2 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50590; HISSubtPSPTotalCostwOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal PSP Total Cost including Overhead Level 1+2 (LCY)';
            DataClassification = CustomerContent;
            Description = 'Used internally for sum-calculation';
            Editable = false;
        }
        field(50591; HISSubtBudgTotalCostwOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Budget Total Cost including Overhead Level 1+2 (LCY)';
            DataClassification = CustomerContent;
            Description = 'Used internally for sum-calculation';
            Editable = false;
        }
        field(50592; HISSubtUsgTotalCostwOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Usage Total Cost including Overhead Level 1+2 (LCY)';
            DataClassification = CustomerContent;
            Description = 'Used internally for sum-calculation';
            Editable = false;
        }
        field(50593; HISSubtFCTotalCostwOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Forecast Total Cost including Overhead Level 1+2 (LCY)';
            DataClassification = CustomerContent;
            Description = 'Used internally for sum-calculation';
            Editable = false;
        }
        field(50594; HISSubtBudgTotalCostwOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Budget Total Cost including Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Description = 'Used internally for sum-calculation';
            Editable = false;
        }
        field(50595; HISSubtPSPTotalCostwOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal PSP Total Cost including Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Description = 'Used internally for sum-calculation';
            Editable = false;
        }
        field(50596; HISSubtUsgTotalCostwOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Usage Total Cost including Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Description = 'Used internally for sum-calculation';
            Editable = false;
        }
        field(50597; HISFCTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50598; HISSubtFCTotalCostwOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Subtotal Forecast Total Cost including Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Description = 'Used internally for sum-calculation';
            Editable = false;
        }
        field(50600; HISQuantityFC; Decimal)
        {
            BlankZero = true;
            Caption = 'Forecast Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(50601; HISTotalCostLCYFC; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Forecast Total Cost (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50602; HISTotalPriceLCYFC; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Forecast Total Price (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50605; HISSubtotalQuantityFC; Decimal)
        {
            BlankZero = true;
            Caption = 'Subtotal Forecast Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(50606; HISSubtotalTotalCostLCYFC; Decimal)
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
        field(50611; HISEffortRangeCode; Code[20])
        {
            Caption = 'Effort Range Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortRange;
        }
        field(50615; HISCommitmentWithOHLvl1LCY; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl1LCY where("Document Type" = const(Order),
                      "Job No." = field("Job No."),
                      "KVSPSAWork Package Code" = field("No."),
                      "KVSPSAPhase Code" = field("Phase Code"),
                      "KVSPSATask Code" = field("Task Code"),
                      "KVSPSAStep Code" = field("Step Code")));
            Caption = 'Commitment with Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50616; HISSubtotalCommitWithOHL1LCY; Decimal)
        {
            BlankZero = true;
            Caption = 'Subtotal Commitment with Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50617; HISCommitmentWithOHLvl2LCY; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl2LCY where("Document Type" = const(Order),
                      "Job No." = field("Job No."),
                      "KVSPSAWork Package Code" = field("No."),
                      "KVSPSAPhase Code" = field("Phase Code"),
                      "KVSPSATask Code" = field("Task Code"),
                      "KVSPSAStep Code" = field("Step Code")));
            Caption = 'Commitment with Overhead Level 2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50618; HISSubtotalCommitwithOHL2LCY; Decimal)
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

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                if Rec.HISOutlineAgreementPerformance = xRec.HISOutlineAgreementPerformance then
                    exit;
                Rec.TestField("Job No.");
                if Rec.HISOutlineAgreementPerformance then begin
                    Job.Get(Rec."Job No.");
                    Rec.Validate("HISOutline Agreement No.", Job."HISOutline Agreement No.");
                end else
                    Rec.Validate("HISOutline Agreement No.", '');
            end;
        }
        field(50801; "HISOutline Agreement No."; Code[20])
        {
            Caption = 'Outline Agreement No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "HISOutline Agreement";
        }
        field(50900; HISHandymanOrderNo; Integer)
        {
            Caption = 'Handyman Order No.';
            DataClassification = CustomerContent;
        }
        field(50901; "HISExport to Handyman"; Boolean)
        {
            Caption = 'Export to Handyman';
            DataClassification = CustomerContent;
        }
        field(50902; HISExported; Boolean)
        {
            Caption = 'Exported';
            DataClassification = CustomerContent;
        }
        field(50903; "HISInstallation Site"; Code[10])
        {
            Caption = 'Installation Site';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Ship-to Address".Code where("HISInstallation Site" = const(true));

            trigger OnValidate()
            begin
                if Rec.Type = Rec.Type::"Begin-Total" then
                    FillInstallationSiteToNextEndTotal();
            end;
        }
        field(50904; HISOrderCategoryCode; Code[20])
        {
            Caption = 'Order Category', Comment = 'Auftragskategorie';
            DataClassification = CustomerContent;
            TableRelation = "HISOrder Category";

            trigger OnValidate()
            var
                ExportedErr: Label 'The order category cannot be changed because the WBS line has already been exported to Handyman.', Comment = 'Die Auftragskategorie kann nicht geändert werden, da die PSP-Zeile bereits an Handyman exportiert wurde.';
            begin
                if Rec.HISExported and (Rec.HISOrderCategoryCode <> xRec.HISOrderCategoryCode) then
                    Error(ExportedErr);
            end;
        }
    }
    keys
    {
        key(HISKey1; "HISOutline Agreement No.") { }
    }

    trigger OnAfterModify()
    var
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
    begin
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange();
    end;

    var
        GlobalJobSetup: Record "Jobs Setup";

    internal procedure DrillDownShipToAddress()
    var
        Job: Record Job;
        ShipToAddress: Record "Ship-to Address";
    begin
        Job.Get("Job No.");
        Job.TestField("Sell-to Customer No.");
        ShipToAddress.FilterGroup(2);
        ShipToAddress.SetRange("HISInstallation Site", true);
        ShipToAddress.SetRange("Customer No.", Job."Sell-to Customer No.");
        ShipToAddress.FilterGroup(0);
        if (Page.RunModal(0, ShipToAddress) in [Action::LookupOK, Action::OK]) and (ShipToAddress.Code <> '') then
            Rec.Validate("HISInstallation Site", ShipToAddress.Code)
        else
            Rec.Validate("HISInstallation Site", '');
    end;

    internal procedure FindPlanVersion()
    begin
        GlobalJobSetup.GetRecordOnce();
        case GlobalJobSetup."HIS Plan Value Version" of
            Enum::KVSPSAPSPVersionSelectionType::"Active Version":
                Rec.SetRange(Active, true);
            Enum::KVSPSAPSPVersionSelectionType::"Origin Budget":
                FindAndFilterOriginVersion();
            Enum::KVSPSAPSPVersionSelectionType::"Previous Version":
                FindAndFilterPrevVersion();
        end;
    end;

    internal procedure GetGeneralProductPostingGroup(): Code[20]
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        if (Rec.Type <> Rec.Type::"Work Package") or
           (Rec."No." = '')
        then
            exit('');
        WorkPackage.Get(Rec."No.");
        exit(WorkPackage.GetGeneralProductPostingGroup());
    end;

    internal procedure ResetHandymanExportStatus()
    var
        UserSetup: Record "User Setup";
        ResetExportedStatusErr: Label 'You are not allowed to reset the Handyman export status.';
    begin
        UserSetup.Get(UserId);
        if UserSetup.HISAllowResetHandymanStatus and Rec.HISExported then begin
            Rec.HISExported := false;
            Rec.Modify();
        end
        else
            Error(ResetExportedStatusErr);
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

    local procedure FindAndFilterOriginVersion()
    var
        JobPSPHeader: Record KVSPSAJobPSPHeader;
    begin
        JobPSPHeader.SetRange("Job No.", Rec."Job No.");
#pragma warning disable AA0210 // there are not many records
        JobPSPHeader.SetRange("Origin Budget", true);
#pragma warning restore AA0210
        JobPSPHeader.FindFirst();

        Rec.SetRange("Version No.", JobPSPHeader."Version No.");
        Rec.SetRange("Job Budget Name", JobPSPHeader."Job Budget Name");
    end;

    local procedure FindAndFilterPrevVersion()
    var
        JobPSPHeader: Record KVSPSAJobPSPHeader;
    begin
        JobPSPHeader.SetRange("Job No.", Rec."Job No.");
        JobPSPHeader.SetRange(Active, true);
        JobPSPHeader.FindFirst();
        JobPSPHeader.SetRange(Active); // TODO - Mit Herrn Engel besprechn - siehe auch budgetline.tableext.
        JobPSPHeader.Next(-1);

        Rec.SetRange("Version No.", JobPSPHeader."Version No.");
        Rec.SetRange("Job Budget Name", JobPSPHeader."Job Budget Name");
    end;

    local procedure FillInstallationSiteToNextEndTotal()
    var
        PSPLine: Record KVSPSAJobPSPLine;
        InstallationSiteValue: Code[10];
    begin
        InstallationSiteValue := Rec."HISInstallation Site";
        PSPLine.SetRange("Job No.", Rec."Job No.");
        PSPLine.SetRange("Job Budget Name", Rec."Job Budget Name");
        PSPLine.SetRange("Version No.", Rec."Version No.");
        PSPLine.SetFilter("Line No.", '>%1', Rec."Line No.");
        if PSPLine.FindSet(true) then
            repeat
                if PSPLine.Type = PSPLine.Type::"End-Total" then
                    exit;
                if PSPLine.Type = PSPLine.Type::"Work Package" then begin
                    PSPLine."HISInstallation Site" := InstallationSiteValue;
                    PSPLine.Modify();
                end;
            until PSPLine.Next() = 0;
    end;
}
