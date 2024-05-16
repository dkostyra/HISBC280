table 50801 "HISOutline Agreement"
{
    Caption = 'Outline Agreement';
    DataCaptionFields = "No.", "Customer Name";
    DataClassification = CustomerContent;
    DrillDownPageId = "HISOutline Agreements";
    LookupPageId = "HISOutline Agreements";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            var
                NoSeries: Codeunit "No. Series";
            begin
                if "No." <> xRec."No." then begin
                    OutlineAgreementSetup.Get();
                    NoSeries.TestManual(OutlineAgreementSetup."Outline Agreement Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(10; "Customer No."; Code[20])
        {
            Caption = 'Partner No.';
            TableRelation = if ("Agreement Partner Type" = const(HISPartnerType::Customer)) Customer
            else
            if ("Agreement Partner Type" = const(HISPartnerType::Vendor)) Vendor;

            trigger OnValidate()
            var
                CustomerLoc: Record Customer;
                VendorLoc: Record Vendor;
            begin
                if "Customer No." <> xRec."Customer No." then
                    if CheckIfUsed() then
                        if not Confirm(C_KVS_ConfirmCustomerChangeIfUsedQst, false, TableCaption, "No.") then
                            "Customer No." := xRec."Customer No.";
                if "Customer No." = '' then begin
                    "Customer Name" := '';
                    exit;
                end;
                if "Agreement Partner Type" = Enum::HISPartnerType::Customer then begin
                    CustomerLoc.Get("Customer No.");
                    "Customer Name" := CustomerLoc.Name;
                end else begin
                    VendorLoc.Get("Customer No.");
                    "Customer Name" := VendorLoc.Name;
                end;
            end;
        }
        field(11; "Customer Name"; Text[50])
        {
            Caption = 'Customer Name';
        }
        field(20; "Budget Volume"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Budget Volume';
        }
        field(21; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(30; "Max. Bonus %"; Decimal)
        {
            Caption = 'Max. Bonus (Payback) In %';
            DecimalPlaces = 0 : 2;
        }
        field(40; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(41; "AZ No."; Code[35])
        {
            Caption = 'AZ No.';
        }
        field(42; "BM No."; Code[35])
        {
            Caption = 'BM No.';
        }
        field(100; "Total Stock (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            CalcFormula = sum(KVSPSAJobPSPLine."Total Price (LCY)" where("HISOutline Agreement No." = field("No."),
                                                                            Active = const(true)));
            Caption = 'Total Stock (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Accruals (LCY)"; Decimal)
        {
            CalcFormula = sum("Job Ledger Entry"."Total Cost (LCY)" where("HISOutline Agreement No." = field("No."),
                                                                           "KVSPSAWork Package Code" = field("Work Package Filter"),
                                                                           "Entry Type" = const(Usage)));
            Caption = 'Accrual Postings (LCY)';
            Description = 'Work Package Filter MUST be set!';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Invoiced (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            CalcFormula = - sum("Job Ledger Entry"."Total Price (LCY)" where("HISOutline Agreement No." = field("No."),
                                                                             "Entry Type" = const(Sale)));
            Caption = 'Invoiced (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Work Package Filter"; Code[20])
        {
            Caption = 'Work Package Filter';
            FieldClass = FlowFilter;
        }
        field(50000; "Agreement Partner Type"; Enum HISPartnerType)
        {
            Caption = 'Agreement Partner Type';
        }
        field(50001; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "AZ No.") { }
        key(Key3; "BM No.") { }
        key(Key4; "Customer No.") { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "AZ No.", "BM No.", "Customer No.", "Customer Name") { }
    }

    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
    begin
        if Rec."No." = '' then begin
            OutlineAgreementSetup.Get();
            OutlineAgreementSetup.TestField("Outline Agreement Nos.");
            Rec."No. Series" := OutlineAgreementSetup."Outline Agreement Nos.";
            if NoSeries.AreRelated(Rec."No. Series", xrec."No. Series") then
                Rec."No. Series" := xrec."No. Series";
            Rec."No." := NoSeries.GetNextNo(Rec."No. Series", 0D);
        end;
    end;

    trigger OnDelete()
    begin
        if CheckIfUsed() then
            Error(C_KVS_UsedDeleteErr, TableCaption, "No.");
    end;

    var
        OutlineAgreementSetup: Record "HISOutline Agreement Setup";
        HasGotOutlineAgreementSetup: Boolean;
        C_KVS_ConfirmCustomerChangeIfUsedQst: Label '%1 %2 has been used in job planning or posting, do you want to change the customer anyway?';
        C_KVS_UsedDeleteErr: Label 'You cannot delete %1 %2 because the record is used.', Comment = 'You cannot delete Outline Agreement ABC001 because the record is used.';

    procedure AssistEdit(OldOutlineAgreementPar: Record "HISOutline Agreement"): Boolean
    var
        OutlineAgreement: Record "HISOutline Agreement";
        NoSeries: Codeunit "No. Series";
        x: Record "Sales Header";
    begin
        OutlineAgreement := Rec;
        OutlineAgreementSetup.Get();
        OutlineAgreementSetup.TestField("Outline Agreement Nos.");
        if NoSeries.LookupRelatedNoSeries(OutlineAgreementSetup."Outline Agreement Nos.", Rec."No. Series") then begin
            OutlineAgreement."No." := NoSeries.GetNextNo(Rec."No. Series");
            Rec := OutlineAgreement;
            exit(true);
        end;
    end;

    procedure SetWorkPackageFilter()
    begin
        GetOutlineAgreementSetup();
        if OutlineAgreementSetup."Work Package Accruals" <> '' then
            SetFilter("Work Package Filter", OutlineAgreementSetup."Work Package Accruals");
    end;

    local procedure CheckIfUsed() IsUsedRetVal: Boolean
    begin
        SetWorkPackageFilter();
        CalcFields("Total Stock (LCY)", "Invoiced (LCY)", "Accruals (LCY)");
        IsUsedRetVal :=
          ("Total Stock (LCY)" <> 0) or
          ("Invoiced (LCY)" <> 0) or
          ("Accruals (LCY)" <> 0);
    end;

    local procedure GetOutlineAgreementSetup()
    begin
        if HasGotOutlineAgreementSetup then
            exit;
        OutlineAgreementSetup.Get();
        HasGotOutlineAgreementSetup := true;
    end;
}
