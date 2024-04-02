
tableextension 50203 "HISKVSPSA Job Budget Line" extends "KVSPSA Job Budget Line"
{
    fields
    {
        modify("No.")
        {
            trigger onafterValidate()
            begin
                FillEffortType();
            end;
        }
        modify("Usage Qty. (Base)")
        {
            Description = 'TODO: Früher gab es eine Erweiterung der Flowfieldformel um Auslösen auszufiltern. dies ist nicht mehr möglich.';
        }

        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS126.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rCustRef: Record "HISCustomer Reference";
                rJob: Record Job;
                fCustRef: Page "HISCustomer References";
            begin
                rJob.Get("Job No.");
                FilterGroup(2);
                rCustRef.SetRange("Job No.", rJob."No.");
                FilterGroup(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode := true;
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal() = Action::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference" := rCustRef."Customer Reference No.";
                end;
            end;
        }
        field(50001; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = CustomerContent;
            Description = 'HIS135.DAKO';
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin
                "HISShip-to Job Address" := false;
                "HISShip-to Customer No." := '';
                "HISShip-to Customer Address" := '';
                if "HISShip-to Vendor No." = '' then
                    "HISShip-to Vendor Address" := '';
            end;
        }
        field(50002; "HISShip-to Vendor Address"; Code[10])
        {
            Caption = 'Ship-to Vendor Address';
            DataClassification = CustomerContent;
            Description = 'HIS135.DAKO';
            TableRelation = "Order Address".Code where("Vendor No." = field("HISShip-to Vendor No."));
        }
        field(50003; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            Description = 'HIS135.DAKO';
            TableRelation = Customer."No.";

            trigger OnValidate()
            begin
                "HISShip-to Job Address" := false;
                "HISShip-to Vendor No." := '';
                "HISShip-to Vendor Address" := '';
                if "HISShip-to Customer No." = '' then
                    "HISShip-to Customer Address" := '';
            end;
        }
        field(50004; "HISShip-to Customer Address"; Code[10])
        {
            Caption = 'Ship-to Customer Address';
            DataClassification = CustomerContent;
            Description = 'HIS135.DAKO';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("HISShip-to Customer No."));

            trigger OnValidate()
            begin
                "HISShip-to Job Address" := false;
            end;
        }
        field(50005; "HISShip-to Job Address"; Boolean)
        {
            Caption = 'Ship-to Job Address';
            DataClassification = CustomerContent;
            Description = 'HIS146.DAKO';

            trigger OnValidate()
            var
                lrJob: Record Job;
            begin
                if "HISShip-to Job Address" then begin
                    lrJob.Get("Job No.");
                    "HISShip-to Customer No." := lrJob."Sell-to Customer No.";
                    if lrJob."Ship-to Code" <> '' then
                        "HISShip-to Customer Address" := lrJob."Ship-to Code"
                    else
                        "HISShip-to Customer Address" := '';
                    "HISShip-to Vendor No." := '';
                    "HISShip-to Vendor Address" := '';
                end else begin
                    "HISShip-to Customer No." := '';
                    "HISShip-to Customer Address" := '';
                end;
            end;
        }
        field(50009; HISShipmentMethodCode; Code[10])
        {
            Caption = 'Shipment Method Code';
            Dataclassification = Customercontent;
            TableRelation = "Shipment Method";
        }
        field(50010; "HISVendor Item No."; Text[50])
        {
            Caption = 'Vendor Item No.';
            DataClassification = CustomerContent;
        }
        field(50011; "HISPurchase By Vendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Purchase By Vendor")));
            Caption = 'Purchase By Vendor';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50020; "HISExpected Rcpt. Date"; Date)
        {
            Caption = 'Excpected Rcpt. Date';
            DataClassification = CustomerContent;
            Description = 'HIS217.DAKO';
        }
        field(50021; "HISPromised Delivery Date"; Date)
        {
            CalcFormula = max("Purchase Line"."Promised Receipt Date" where(
                "Job No." = field("Job No."),
                                                                             "KVSPSATo-Do No." = field("To-Do No.")));
            Caption = 'Promised Del. Date (latest)';
            Description = 'HIS288.DAKO';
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
        field(50030; "HISCauser of Demand"; Code[50])
        {
            Caption = 'Causer of Demand Code';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'HIS259.DAKO';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(50031; "HISCauser of Demand Name"; Text[80])
        {
            CalcFormula = lookup(User."Full Name" where("User Name" = field("HISCauser of Demand")));
            Caption = 'Causer of Demand Name';
            Description = 'HIS259.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50032; "HISPurch. Order No."; Code[20])
        {
            CalcFormula = lookup("Purchase Line"."Document No." where("Document Type" = const(Order),
                                                                       Type = const(Item),
                                                                       "No." = field("No."),
                                                                       "Location Code" = field("Location Code"),
                                                                       "Variant Code" = field("Variant Code")));
            Caption = 'Purch. Order No.';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; "HISEPlan Import"; Boolean)
        {
            Caption = 'EPlan Import';
            DataClassification = CustomerContent;
            Description = 'HIS301.DAKO';
        }
        field(50050; "HISBudget Calculation"; Boolean)
        {
            Caption = 'Budget Calculation';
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
        field(50500; "HISBudgetOverheadLevel 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISOverhead Level 1 (LCY)" where(
                "Job No." = field("Job No."),
                "Job Budget Name" = field("Job Budget Name"),
                "Version No." = field("Version No."),
                "PSP Line No." = field("PSP Line No."),
                "Line No." = field("Line No."),
                "Sales Budget" = const(false)));
            Caption = 'Budget Overhead Level 1 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50501; "HISBudgetOverheadLevel 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISOverhead Level 2 (LCY)" where(
                "Job No." = field("Job No."),
                "Job Budget Name" = field("Job Budget Name"),
                "Version No." = field("Version No."),
                "PSP Line No." = field("PSP Line No."),
                "Line No." = field("Line No."),
                "Sales Budget" = const(false)));
            Caption = 'Budget Overhead Level 2 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50502; "HISBudget Administr. Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISAdministrationOverhead(LCY)" where(
                "Job No." = field("Job No."),
                "Job Budget Name" = field("Job Budget Name"),
                "Version No." = field("Version No."),
                "PSP Line No." = field("PSP Line No."),
                "Line No." = field("Line No."),
                "Sales Budget" = const(false)));
            Caption = 'Budget Administration Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50503; "HISBudget Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISSales Overhead (LCY)" where(
                "Job No." = field("Job No."),
                "Job Budget Name" = field("Job Budget Name"),
                "Version No." = field("Version No."),
                "PSP Line No." = field("PSP Line No."),
                "Line No." = field("Line No."),
                "Sales Budget" = const(false)));
            Caption = 'Budget Sales Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50504; "HISBudget Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISRisk Overhead (LCY)" where(
                "Job No." = field("Job No."),
                                                                                  "Job Budget Name" = field("Job Budget Name"),
                                                                                  "Version No." = field("Version No."),
                                                                                  "PSP Line No." = field("PSP Line No."),
                                                                                  "Line No." = field("Line No."),
                                                                                  "Sales Budget" = const(false)));
            Caption = 'Budget Risk Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50505; "HISBudgetInterestOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISInterest Overhead (LCY)" where(
                "Job No." = field("Job No."),
                   "Job Budget Name" = field("Job Budget Name"),
                   "Version No." = field("Version No."),
                   "PSP Line No." = field("PSP Line No."),
                   "Line No." = field("Line No."),
                   "Sales Budget" = const(false)));
            Caption = 'Budget Interest Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50509; "HISBudgetTotalCost w Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("KVSPSA Job Budget Entry"."HISTotalCostwithOverhead (LCY)" where(
                "Job No." = field("Job No."),
                          "Job Budget Name" = field("Job Budget Name"),
                          "Version No." = field("Version No."),
                          "PSP Line No." = field("PSP Line No."),
                          "Line No." = field("Line No."),
                          "Sales Budget" = const(false)));
            Caption = 'Budget Total Cost including Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50510; "HISUsg. Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISOverhead Level 1 (LCY)" where(
                "Job No." = field("Job No."),
                                                                                 "Entry Type" = const(Usage),
                                                                                 "Posting Date" = field("Date Filter"),
                                                                                 "KVSPSAWork Package Code" = field("Work Package Code"),
                                                                                 "KVSPSAPhase Code" = field("Phase Code"),
                                                                                 "KVSPSATask Code" = field("Task Code"),
                                                                                 "KVSPSAStep Code" = field("Step Code"),
                                                                                 "KVSPSABudget Line No." = field("Line No."),
                                                                                 "Gen. Prod. Posting Group" = filter(<> 'AUSLOESE')));
            Caption = 'Usage Overhead Level 1 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; "HISUsg. Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISOverhead Level 2 (LCY)" where(
                "Job No." = field("Job No."),
                                                                                 "Entry Type" = const(Usage),
                                                                                 "Posting Date" = field("Date Filter"),
                                                                                 "KVSPSAWork Package Code" = field("Work Package Code"),
                                                                                 "KVSPSAPhase Code" = field("Phase Code"),
                                                                                 "KVSPSATask Code" = field("Task Code"),
                                                                                 "KVSPSAStep Code" = field("Step Code"),
                                                                                 "KVSPSABudget Line No." = field("Line No."),
                                                                                 "Gen. Prod. Posting Group" = filter(<> 'AUSLOESE')));
            Caption = 'Usage Overhead Level 2 (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; "HISUsgAdministration Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISAdministrationOverhead(LCY)" where(
                "Job No." = field("Job No."),
                     "Entry Type" = const(Usage),
                     "Posting Date" = field("Date Filter"),
                     "KVSPSAWork Package Code" = field("Work Package Code"),
                     "KVSPSAPhase Code" = field("Phase Code"),
                     "KVSPSATask Code" = field("Task Code"),
                     "KVSPSAStep Code" = field("Step Code"),
                     "KVSPSABudget Line No." = field("Line No."),
                     "Gen. Prod. Posting Group" = filter(<> 'AUSLOESE')));
            Caption = 'Usage Administration Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; "HISUsg. Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISSales Overhead (LCY)" where(
                "Job No." = field("Job No."),
                                                                               "Entry Type" = const(Usage),
                                                                               "Posting Date" = field("Date Filter"),
                                                                               "KVSPSAWork Package Code" = field("Work Package Code"),
                                                                               "KVSPSAPhase Code" = field("Phase Code"),
                                                                               "KVSPSATask Code" = field("Task Code"),
                                                                               "KVSPSAStep Code" = field("Step Code"),
                                                                               "KVSPSABudget Line No." = field("Line No."),
                                                                               "Gen. Prod. Posting Group" = filter(<> 'AUSLOESE')));
            Caption = 'Usage Sales Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; "HISUsg. Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISRisk Overhead (LCY)" where(
                "Job No." = field("Job No."),
                                                                              "Entry Type" = const(Usage),
                                                                              "Posting Date" = field("Date Filter"),
                                                                              "KVSPSAWork Package Code" = field("Work Package Code"),
                                                                              "KVSPSAPhase Code" = field("Phase Code"),
                                                                              "KVSPSATask Code" = field("Task Code"),
                                                                              "KVSPSAStep Code" = field("Step Code"),
                                                                              "KVSPSABudget Line No." = field("Line No."),
                                                                              "Gen. Prod. Posting Group" = filter(<> 'AUSLOESE')));
            Caption = 'Usage Risk Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; "HISUsgInterest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISInterest Overhead (LCY)" where(
                "Job No." = field("Job No."),
                                                                                  "Entry Type" = const(Usage),
                                                                                  "Posting Date" = field("Date Filter"),
                                                                                  "KVSPSAWork Package Code" = field("Work Package Code"),
                                                                                  "KVSPSAPhase Code" = field("Phase Code"),
                                                                                  "KVSPSATask Code" = field("Task Code"),
                                                                                  "KVSPSAStep Code" = field("Step Code"),
                                                                                  "KVSPSABudget Line No." = field("Line No."),
                                                                                  "Gen. Prod. Posting Group" = filter(<> 'AUSLOESE')));
            Caption = 'Usage Interest Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; "HISUsgTotalCost with Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Ledger Entry"."HISTotalCostwithOverhead (LCY)" where(
                "Job No." = field("Job No."),
                      "Entry Type" = const(Usage),
                      "Posting Date" = field("Date Filter"),
                      "KVSPSAWork Package Code" = field("Work Package Code"),
                      "KVSPSAPhase Code" = field("Phase Code"),
                      "KVSPSATask Code" = field("Task Code"),
                      "KVSPSAStep Code" = field("Step Code"),
                      "KVSPSABudget Line No." = field("Line No."),
                      "Gen. Prod. Posting Group" = filter(<> 'AUSLOESE')));
            Caption = 'Usage Total Cost including Overhead (LCY)';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;

            TableRelation = "HISEffort Type";
        }
        field(50615; "HISCommitment w OH Lvl 1 (LCY)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Purchase Line"."HISOutstAmt w. OH Lvl 1 (LCY)" where("Document Type" = const(Order),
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
        field(50616; "HISCommitment w OH Lvl 2 (LCY)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Purchase Line"."HISOutstAmt w. OH Lvl 2 (LCY)" where("Document Type" = const(Order),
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
    }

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
            Rec.Type::"G/L Account":
                begin
                    GLAccount.Get(Rec."No.");
                    Rec."HISEffort Type Code" := GLAccount."HISEffort Type Code";
                end;
            Rec.Type::"Group (Resource)":
                begin
                    ResourceGroup.Get(Rec."No.");
                    Rec."HISEffort Type Code" := ResourceGroup."HISEffort Type Code";
                end;
            Rec.Type::Item:
                begin
                    Item.Get(Rec."No.");
                    Rec."HISEffort Type Code" := Item."HISEffort Type Code";
                end;
            Rec.Type::Resource:
                begin
                    Resource.Get(Rec."No.");
                    Rec."HISEffort Type Code" := Resource."HISEffort Type Code";
                end;
            else
                Rec.FieldError(Rec.Type);
        end;
    end;
}
