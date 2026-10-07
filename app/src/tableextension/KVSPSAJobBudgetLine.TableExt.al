// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-31  AnMa    200189875   Neues Feld "Gewünschtes Wareneingangsdatum"
tableextension 50203 HISKVSPSAJobBudgetLine extends "KVSPSA Job Budget Line"
{
    fields
    {
        modify("No.")
        {
            trigger OnAfterValidate()
            begin
                FillEffortType();
                CheckWorkPackage();
            end;
        }
        // Ticket#200189116 — gesperrte Artikel bei Einkaufsbeleg erstellen im PSP
        modify("Variant Code")
        {
            trigger OnAfterValidate()
            var
                ItemVariant: record "Item Variant";
            begin
                if rec."Variant Code" = '' then
                    exit;
                if ItemVariant.Get(rec."No.", rec."Variant Code") then
                    ItemVariant.TestField(Blocked, false);
            end;
        }
        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                CustomerReference: Record "HISCustomer Reference";
                Job: Record Job;
                PageCustomerReferences: Page "HISCustomer References";
            begin
                Job.Get("Job No.");
                CustomerReference.FilterGroup(2);
                CustomerReference.SetRange("Job No.", Job."No.");
                CustomerReference.FilterGroup(0);
                CustomerReference.SetRange(Treated, false);
                PageCustomerReferences.LookupMode := true;
                PageCustomerReferences.SetTableView(CustomerReference);
                if PageCustomerReferences.RunModal() = Action::LookupOK then begin
                    PageCustomerReferences.GetRecord(CustomerReference);
                    "HISCustomer Reference" := CustomerReference."Customer Reference No.";
                end;
            end;
        }
        field(50001; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                Rec."HISShip-to Job Address" := false;
                Rec."HISShip-to Customer No." := '';
                Rec."HISShip-to Customer Address" := '';
                if Rec."HISShip-to Vendor No." = '' then
                    Rec."HISShip-to Vendor Address" := '';
            end;
        }
        field(50002; "HISShip-to Vendor Address"; Code[10])
        {
            Caption = 'Ship-to Vendor Address';
            DataClassification = CustomerContent;
            TableRelation = "Order Address".Code where(
                "Vendor No." = field("HISShip-to Vendor No."));
        }
        field(50003; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;

            trigger OnValidate()
            begin
                Rec."HISShip-to Job Address" := false;
                Rec."HISShip-to Vendor No." := '';
                Rec."HISShip-to Vendor Address" := '';
                if Rec."HISShip-to Customer No." = '' then
                    Rec."HISShip-to Customer Address" := '';
            end;
        }
        field(50004; "HISShip-to Customer Address"; Code[10])
        {
            Caption = 'Ship-to Customer Address';
            DataClassification = CustomerContent;
            TableRelation = "Ship-to Address".Code where(
                "Customer No." = field("HISShip-to Customer No."));

            trigger OnValidate()
            begin
                "HISShip-to Job Address" := false;
            end;
        }
        field(50005; "HISShip-to Job Address"; Boolean)
        {
            Caption = 'Ship-to Job Address';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                if Rec."HISShip-to Job Address" then begin
                    Job.Get("Job No.");
                    Rec."HISShip-to Customer No." := Job."Sell-to Customer No.";
                    if Job."Ship-to Code" <> '' then
                        Rec."HISShip-to Customer Address" := Job."Ship-to Code"
                    else
                        Rec."HISShip-to Customer Address" := '';
                    Rec."HISShip-to Vendor No." := '';
                    Rec."HISShip-to Vendor Address" := '';
                end else begin
                    Rec."HISShip-to Customer No." := '';
                    Rec."HISShip-to Customer Address" := '';
                end;
            end;
        }
        field(50009; HISShipmentMethodCode; Code[10])
        {
            Caption = 'Shipment Method Code';
            DataClassification = CustomerContent;
            TableRelation = "Shipment Method";
        }
        field(50010; "HISVendor Item No."; Text[50])
        {
            Caption = 'Vendor Item No.';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if Rec.Type <> Rec.Type::Item then
                    exit;
                if Rec."No." <> '' then
                    exit;
                if Rec."HISVendor Item No." = '' then
                    exit;
                Rec.validate("No.", GetItemByVendorItemNo(Rec."HISVendor Item No."));
            end;
        }
        field(50011; "HISPurchase By Vendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where(
                "No." = field("Purchase By Vendor")));
            Caption = 'Purchase By Vendor';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50020; "HISExpected Rcpt. Date"; Date)
        {
            Caption = 'Excpected Rcpt. Date';
            DataClassification = CustomerContent;
        }
        field(50021; "HISPromised Delivery Date"; Date)
        {
            CalcFormula = max("Purchase Line"."Promised Receipt Date" where(
                "Job No." = field("Job No."),
                "KVSPSATo-Do No." = field("To-Do No.")));
            Caption = 'Promised Del. Date (latest)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50022; "HISDate Shipped"; Date)
        {
            CalcFormula = max("Purch. Rcpt. Line"."Posting Date" where(
                "Job No." = field("Job No."),
                "KVSPSATo-Do No." = field("To-Do No.")));
            Caption = 'Date Shipped';
            Description = 'HIS288.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        // Start HIS Ticket#200189875 
        field(50023; "HISRequested Receipt Date"; Date)
        {
            Caption = 'Requested Receipt Date';
            DataClassification = CustomerContent;
        }
        // Stop HIS Ticket#200189875 
        field(50030; "HISCauser of Demand"; Code[50])
        {
            Caption = 'Causer of Demand Code';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(50031; "HISCauser of Demand Name"; Text[80])
        {
            CalcFormula = lookup(User."Full Name" where("User Name" = field("HISCauser of Demand")));
            Caption = 'Causer of Demand Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50032; "HISPurch. Order No."; Code[20])
        {
            CalcFormula = lookup("Purchase Line"."Document No." where(
                "Document Type" = const(Order),
                "Job No." = field("Job No."),
                Type = const(Item),
                "KVSPSATo-Do No." = field("To-Do No."),
                "No." = field("No."),
                "Location Code" = field("Location Code"),
                "Variant Code" = field("Variant Code")));
            Caption = 'Purch. Order No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; "HISEPlan Import"; Boolean)
        {
            Caption = 'EPlan Import';
            DataClassification = CustomerContent;
        }
        field(50050; "HISBudget Calculation"; Boolean)
        {
            Caption = 'Budget Calculation';
            DataClassification = CustomerContent;
        }
        field(50051; "HISSupplement Number"; Code[20])
        {
            Caption = 'Supplement Number';
            DataClassification = CustomerContent;
            TableRelation = HISSupplementNumber;
        }
        field(50100; "HISCalc. Unit Cost"; Decimal)
        {
            BlankZero = true;
            Caption = 'Calc. Unit Cost';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';

            trigger OnValidate()
            begin
                "HISCalc. Cost Amount" := "HISCalc. Unit Cost" * "HISCalc. Quantity";
            end;
        }
        field(50101; "HISCalc. Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Calc. Quantity';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';

            trigger OnValidate()
            begin
                "HISCalc. Cost Amount" := "HISCalc. Unit Cost" * "HISCalc. Quantity";
            end;
        }
        field(50102; "HISCalc. Cost Amount"; Decimal)
        {
            BlankZero = true;
            Caption = 'Calc. Cost Amount';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            Editable = false;
        }
        field(50500; HISBudgetOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.OverheadLevel1LCY where(
                JobNo = field("Job No."),
                JobBudgetName = field("Job Budget Name"),
                VersionNo = field("Version No."),
                PSPLineNo = field("PSP Line No."),
                LineNo = field("Line No."),
                SalesBudget = const(false)));
            Caption = 'Budget Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50501; HISBudgetOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.OverheadLevel2LCY where(
                JobNo = field("Job No."),
                JobBudgetName = field("Job Budget Name"),
                VersionNo = field("Version No."),
                PSPLineNo = field("PSP Line No."),
                LineNo = field("Line No."),
                SalesBudget = const(false)));
            Caption = 'Budget Overhead Level 2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50502; HISBudgetAdministrationOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.AdministrationOverheadLCY where(
                JobNo = field("Job No."),
                JobBudgetName = field("Job Budget Name"),
                VersionNo = field("Version No."),
                PSPLineNo = field("PSP Line No."),
                LineNo = field("Line No."),
                SalesBudget = const(false)));
            Caption = 'Budget Administration Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50503; HISBudgetSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.SalesOverheadLCY where(
                JobNo = field("Job No."),
                JobBudgetName = field("Job Budget Name"),
                VersionNo = field("Version No."),
                PSPLineNo = field("PSP Line No."),
                LineNo = field("Line No."),
                SalesBudget = const(false)));
            Caption = 'Budget Sales Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50504; HISBudgetRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.RiskOverheadLCY where(
                JobNo = field("Job No."),
                JobBudgetName = field("Job Budget Name"),
                VersionNo = field("Version No."),
                PSPLineNo = field("PSP Line No."),
                LineNo = field("Line No."),
                SalesBudget = const(false)));
            Caption = 'Budget Risk Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50505; HISBudgetInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.InterestOverheadLCY where(
                JobNo = field("Job No."),
                JobBudgetName = field("Job Budget Name"),
                VersionNo = field("Version No."),
                PSPLineNo = field("PSP Line No."),
                LineNo = field("Line No."),
                SalesBudget = const(false)));
            Caption = 'Budget Interest Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50508; HISBudgetTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.TotalCostWithOhL1LCY where(
                JobNo = field("Job No."),
                JobBudgetName = field("Job Budget Name"),
                VersionNo = field("Version No."),
                PSPLineNo = field("PSP Line No."),
                LineNo = field("Line No."),
                SalesBudget = const(false)));
            Caption = 'Budget Total Cost including Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50509; HISBudgetTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobBudgetEntryAdd.TotalCostWithOhL2LCY where(
                JobNo = field("Job No."),
                JobBudgetName = field("Job Budget Name"),
                VersionNo = field("Version No."),
                PSPLineNo = field("PSP Line No."),
                LineNo = field("Line No."),
                SalesBudget = const(false)));
            Caption = 'Budget Total Cost including Overhead Level 1+2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50510; HISUsageOverheadLevel1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.OverheadLevel1LCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("Work Package Code"),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                BudgetLineNo = field("Line No.")));
            Caption = 'Usage Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; HISUsageOverheadLevel2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.OverheadLevel2LCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("Work Package Code"),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                BudgetLineNo = field("Line No.")));
            Caption = 'Usage Overhead Level 2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; HISUsageAdministrationOhLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.AdministrationOverheadLCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("Work Package Code"),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                BudgetLineNo = field("Line No.")));
            Caption = 'Usage Administration Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; HISUsageSalesOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.SalesOverheadLCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("Work Package Code"),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                BudgetLineNo = field("Line No.")));
            Caption = 'Usage Sales Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; HISUsageRiskOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.RiskOverheadLCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("Work Package Code"),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                BudgetLineNo = field("Line No.")));
            Caption = 'Usage Risk Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; HISUsageInterestOverheadLCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.InterestOverheadLCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("Work Package Code"),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                BudgetLineNo = field("Line No.")));
            Caption = 'Usage Interest Overhead (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50518; HISUsageTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.TotalCostWithOhL1LCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("Work Package Code"),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                BudgetLineNo = field("Line No.")));
            Caption = 'Usage Total Cost including Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; HISUsageTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(HISJobLedgerEntryAdd.TotalCostWithOhL2LCY where(
                JobNo = field("Job No."),
                EntryType = const(Usage),
                PostingDate = field("Date Filter"),
                WorkPackageCode = field("Work Package Code"),
                PhaseCode = field("Phase Code"),
                TaskCode = field("Task Code"),
                StepCode = field("Step Code"),
                BudgetLineNo = field("Line No.")));
            Caption = 'Usage Total Cost including Overhead Level 1+2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50610; HISEffortTypeCode; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortType;
        }
        field(50615; HISCommitmentWOHLvl1LCY; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl1LCY where(
                "Document Type" = const(Order),
                "Job No." = field("Job No."),
                "KVSPSAWork Package Code" = field("Work Package Code"),
                "KVSPSAPhase Code" = field("Phase Code"),
                "KVSPSATask Code" = field("Task Code"),
                "KVSPSAStep Code" = field("Step Code"),
                "KVSPSABudget Line No." = field("Line No.")));
            Caption = 'Commitment with Overhead Level 1 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50616; HISCommitmentWOHLvl2LCY; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl2LCY where(
                "Document Type" = const(Order),
                "Job No." = field("Job No."),
                "KVSPSAWork Package Code" = field("Work Package Code"),
                "KVSPSAPhase Code" = field("Phase Code"),
                "KVSPSATask Code" = field("Task Code"),
                "KVSPSAStep Code" = field("Step Code"),
                "KVSPSABudget Line No." = field("Line No.")));
            Caption = 'Commitment with Overhead Level 2 (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50617; HISStepDescription; Text[100])
        {
            CalcFormula = lookup(KVSPSAStep.Description where(Code = field("Step Code"),
                                                                "Job No." = field("Job No.")));
            Caption = 'Step Description';
            Editable = false;
            FieldClass = FlowField;
        }
        // Start HIS Ticket#200188890
#pragma warning disable AL0615
        field(50618; HISTransferOrderNo; Code[20])
        {
            CalcFormula = max("Transfer Line"."Document No." where(
                "KVSPSAJob No." = field("Job No."),
                "KVSPSABudget Line No." = field("Line No.")));
            Caption = 'Transfer Order No. (UAUF-Nr.)';
            Editable = false;
            FieldClass = FlowField;
        }
#pragma warning restore AL0615
#pragma warning disable AL0615
        field(50619; HISTransferOrderArchNo; Code[20])
        {
            CalcFormula = max(HISTransferOrderArchiveLine."Document No." where(
                "KVSPSAJobNo" = field("Job No."),
                "KVSPSABudgetLineNo" = field("Line No.")));
            Caption = 'Transfer Order Archive No. (UAUF-Nr.)';
            Editable = false;
            FieldClass = FlowField;
        }
#pragma warning restore AL0615
        // Stop HIS Ticket#200188890
    }

    var
        GlobalJobSetup: Record "Jobs Setup";

    internal procedure CheckWorkPackage()
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        if not WorkPackage.Get(Rec."Work Package Code") then
            exit;
        if WorkPackage.HISNoSalesPriceInBudget then begin
            Rec.Validate("Manual Sales Price", true);
            Rec.Validate("Unit price (LCY)", 0);
        end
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
        GLAccount: Record "G/L Account";
        Item: Record Item;
        Resource: Record Resource;
        ResourceGroup: Record "Resource Group";
    begin
        if Rec."No." = '' then
            exit;
        case Rec.Type of
            Enum::KVSPSAJobBudgetLineType::"G/L Account":
                begin
                    GLAccount.Get(Rec."No.");
                    GLAccount.TestField("Gen. Prod. Posting Group");
                    exit(GLAccount."Gen. Prod. Posting Group");
                end;
            Enum::KVSPSAJobBudgetLineType::"Group (Resource)":
                begin
                    ResourceGroup.Get(Rec."No.");
                    ResourceGroup.TestField(KVSPSAGenProductPostingGroup);
                    exit(ResourceGroup.KVSPSAGenProductPostingGroup);
                end;
            Enum::KVSPSAJobBudgetLineType::Resource:
                begin
                    Resource.Get(Rec."No.");
                    Resource.TestField("Gen. Prod. Posting Group");
                    exit(Resource."Gen. Prod. Posting Group");
                end;
            Enum::KVSPSAJobBudgetLineType::Item:
                begin
                    Item.Get(Rec."No.");
                    Item.TestField("Gen. Prod. Posting Group");
                    exit(Item."Gen. Prod. Posting Group");
                end;
            else
                Rec.FieldError(Type);
        end;
    end;

    internal procedure HISSetCurrentFieldNo(CurrentFieldNo: Integer)
    begin
        CurrFieldNo := CurrentFieldNo;
    end;

    local procedure FillEffortType()
    var
        GLAccount: Record "G/L Account";
        Item: Record Item;
        Resource: Record Resource;
        ResourceGroup: Record "Resource Group";
    begin
        if Rec."No." = '' then
            exit;

        case Rec.Type of
            Enum::KVSPSAJobBudgetLineType::"G/L Account":
                begin
                    GLAccount.Get(Rec."No.");
                    Rec.HISEffortTypeCode := GLAccount.HISEffortTypeCode;
                end;
            Enum::KVSPSAJobBudgetLineType::"Group (Resource)":
                begin
                    ResourceGroup.Get(Rec."No.");
                    Rec.HISEffortTypeCode := ResourceGroup.HISEffortTypeCode;
                end;
            Enum::KVSPSAJobBudgetLineType::Item:
                begin
                    Item.Get(Rec."No.");
                    Rec.HISEffortTypeCode := Item.HISEffortTypeCode;
                end;
            Enum::KVSPSAJobBudgetLineType::Resource:
                begin
                    Resource.Get(Rec."No.");
                    Rec.HISEffortTypeCode := Resource.HISEffortTypeCode;
                end;
            else
                Rec.FieldError(Rec.Type);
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
        JobPSPHeader.SetRange(Active); // TODO - Mit Herrn Engel besprechn - siehe auch pspline.tableext.
        JobPSPHeader.Next(-1);

        Rec.SetRange("Version No.", JobPSPHeader."Version No.");
        Rec.SetRange("Job Budget Name", JobPSPHeader."Job Budget Name");
    end;

    local procedure GetItemByVendorItemNo(VendorItemNo: Text[100]): Code[20]
    var
        Item: record Item;
        ItemList: page "Item List";
    begin
        if VendorItemNo = '' then
            exit('');

        if Rec.Type <> Rec.Type::Item then
            exit('');

        if Rec."No." <> '' then
            exit('');

        if Rec."HISVendor Item No." = '' then
            exit('');
        item.setrange("Vendor Item No.", VendorItemNo);
        if Item.IsEmpty then
            exit('');
        item.FindSet();
        if item.Count = 1 then
            exit(item."No.")
        else
            if GuiAllowed then begin
                ItemList.LookupMode := true;
                Itemlist.SetTableView(item);
                if Itemlist.RunModal() = Action::LookupOK then begin
                    Itemlist.GetRecord(item);
                    exit(item."No.");
                end;
            end else
                exit(item."No.")
    end;
}
