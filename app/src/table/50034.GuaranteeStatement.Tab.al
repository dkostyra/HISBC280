table 50034 "HISGuarantee Statement"
{
    Caption = 'Guarantee Statement';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISGuarantee Statement List";
    LookupPageId = "HISGuarantee Statement List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                if Job.Get("Job No.") then
                    Validate("Cust. Vend. No.", Job."Sell-to Customer No.");
            end;
        }
        field(3; "Cust. Vend. No."; Code[20])
        {
            Caption = 'Cust./Vend. No.';
            TableRelation = if (Type = const(HISPartnerType::Customer)) Customer."No."
            else
            if (Type = const(HISPartnerType::Vendor)) Vendor."No.";

            trigger OnValidate()
            var
                Customer: Record Customer;
                Vendor: Record Vendor;
            begin
                if "Cust. Vend. No." = '' then
                    "Cust. Vend. Name" := ''
                else
                    if Type = Enum::HISPartnerType::Customer then begin
                        Customer.Get("Cust. Vend. No.");
                        "Cust. Vend. Name" := Customer.Name;
                    end else begin
                        Vendor.Get("Cust. Vend. No.");
                        "Cust. Vend. Name" := Vendor.Name;
                    end;
            end;
        }
        field(4; "Guarantee Number"; Text[80])
        {
            Caption = 'Guarantee Number';
        }
        field(5; Guarantor; Code[20])
        {
            Caption = 'Guarantor';
            TableRelation = HISGuarantor."No.";
        }
        field(6; "Guarantee Type"; Code[20])
        {
            Caption = 'Guarantee Type';
            TableRelation = "HISGuarantee Type".Code;
        }
        field(7; "Order Value"; Decimal)
        {
            Caption = 'Order Value';

            trigger OnValidate()
            begin
                CalcPercentofOrderValue();
            end;
        }
        field(8; "Guarantee Value"; Decimal)
        {
            Caption = 'Guarantee Value';

            trigger OnValidate()
            begin
                CalcPercentofOrderValue();
            end;
        }
        field(9; "Percent of Order Value"; Decimal)
        {
            Caption = 'Percent of Order Value';

            trigger OnValidate()
            begin
                if "Order Value" <> 0 then
                    "Guarantee Value" := ("Order Value" / 100) * "Percent of Order Value"
                else
                    "Guarantee Value" := 0;
            end;
        }
        field(10; "Begin Date"; Date)
        {
            Caption = 'Begin Date';
        }
        field(11; "Duration"; DateFormula)
        {
            Caption = 'Duration';

            trigger OnValidate()
            begin
                "Ending Date" := CalcDate(Duration, "Begin Date");
            end;
        }
        field(12; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
        }
        field(13; Limited; Boolean)
        {
            Caption = 'Limited';
        }
        field(14; "Use attached Text"; Boolean)
        {
            Caption = 'Use attached Text';
        }
        field(15; "Sample Text of the Insurer"; Boolean)
        {
            Caption = 'Sample Text of the Insurer';
        }
        field(16; "Without Deposit"; Boolean)
        {
            Caption = 'Without Deposit';
        }
        field(17; "On first request"; Boolean)
        {
            Caption = 'On first request';
        }
        field(18; "without a reduction clause"; Boolean)
        {
            Caption = 'without a reduction clause';
        }
        field(20; "Cust. Vend. Name"; Text[50])
        {
            Caption = 'Cust./Vend. Name';
            Editable = false;
        }
        field(30; Status; enum HISGuaranteeStatementStatus)
        {
            Caption = 'Status';
            trigger OnValidate()
            begin
                if Status <> xRec.Status then begin
                    "Status changed at" := Today;
                    "Status changed by" := UserId;
                end;
            end;
        }
        field(31; "Courier Tracking Number"; Text[50])
        {
            Caption = 'Courier Tracking Number';
        }
        field(40; Type; Enum HISPartnerType)
        {
            Caption = 'Type';

            trigger OnValidate()
            begin
                if Type <> xRec.Type then begin
                    "Cust. Vend. No." := '';
                    "Cust. Vend. Name" := '';
                    if Type = Enum::HISPartnerType::Customer then
                        Status := Enum::HISGuaranteeStatementStatus::"Not yet applied"
                    else
                        Status := Enum::HISGuaranteeStatementStatus::" ";
                end;
            end;
        }
        field(50; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(55; "Work Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
            TableRelation = "KVSPSAWork Package".Code;
        }
        field(56; "To-Do No."; Code[10])
        {
            Caption = 'To-Do No.';
            TableRelation = "KVSPSA Job Budget Line"."To-Do No." where("Job No." = field("Job No."),
                                                                     "Work Package Code" = field("Work Package Code"));
            ValidateTableRelation = false;
        }
        field(60; Consumption; Decimal)
        {
            CalcFormula = sum("Purch. Inv. Line".Amount where("Job No." = field("Job No."),
                                                               "KVSPSAWork Package Code" = field("Work Package Code"),
                                                               "KVSPSATo-Do No." = field("To-Do No.")));
            Caption = 'Consumption';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Correspondence Type"; Option)
        {
            Caption = 'Correspondence Type';
            OptionCaption = 'digital,paper';
            OptionMembers = digital,paper;
        }
        field(90; "Guarantor Name"; Text[100])
        {
            CalcFormula = lookup(HISGuarantor.Name where("No." = field(Guarantor)));
            Caption = 'Guarantor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Status changed at"; Date)
        {
            Caption = 'Status changed at';
            Editable = false;
        }
        field(101; "Status changed by"; Code[50])
        {
            Caption = 'Status changed by';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(200; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
        }
        field(201; "DC Description"; Text[50])
        {
            Caption = 'DC Description';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "Job No.", "Guarantee Number", Status)
        {
        }
    }

    trigger OnInsert()
    begin
        if Rec."No." = '' then begin
            GeneralLedgerSetup.Get();
            GeneralLedgerSetup.TestField("HISGuarantee Statement Nos.");
            NoSeriesManagement.InitSeries(GeneralLedgerSetup."HISGuarantee Statement Nos.", xRec."No. Series", 0D, Rec."No.", Rec."No. Series");
        end;
    end;



    internal procedure AssistEdit(OldGStatement: Record "HISGuarantee Statement"): Boolean
    var
        GuaranteeStatement: Record "HISGuarantee Statement";
    begin
        GuaranteeStatement := Rec;
        GeneralLedgerSetup.Get();
        GeneralLedgerSetup.TestField("HISGuarantee Statement Nos.");
        if NoSeriesManagement.SelectSeries(GeneralLedgerSetup."HISGuarantee Statement Nos.", OldGStatement."No. Series", GuaranteeStatement."No. Series") then begin
            GeneralLedgerSetup.Get();
            GeneralLedgerSetup.TestField("HISGuarantee Statement Nos.");
            NoSeriesManagement.SetSeries(GuaranteeStatement."No.");
            Rec := GuaranteeStatement;
            exit(true);
        end;
    end;

    local procedure CalcPercentofOrderValue()
    begin
        if (Rec."Guarantee Value" <> 0) and (Rec."Order Value" <> 0) then
            Rec."Percent of Order Value" := (1 / (Rec."Order Value" / Rec."Guarantee Value")) * 100;
    end;

    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
}