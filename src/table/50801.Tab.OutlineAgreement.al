table 50801 "HISOutline Agreement"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     39           created

    Caption = 'Outline Agreement';
    DataCaptionFields = "No.", "Customer Name";
    DrillDownPageID = "HISOutline Agreements";
    LookupPageID = "HISOutline Agreements";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    OutlineAgreementSetup.Get;
                    NoSeriesMgt.TestManual(OutlineAgreementSetup."Outline Agreement Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(10; "Customer No."; Code[20])
        {
            Caption = 'Partner No.';
            TableRelation = IF ("Agreement Partner Type" = CONST(Customer)) Customer
            ELSE
            IF ("Agreement Partner Type" = CONST(Vendor)) Vendor;

            trigger OnValidate()
            var
                CustomerLoc: Record Customer;
                VendorLoc: Record Vendor;
            begin
                if "Customer No." <> xRec."Customer No." then begin
                    if CheckIfUsed then begin
                        if not Confirm(C_KVS_ConfirmCustomerChangeIfUsedQst, false, TableCaption, "No.") then begin
                            "Customer No." := xRec."Customer No.";
                        end;
                    end;
                end;
                if "Customer No." = '' then begin
                    "Customer Name" := '';
                    exit;
                end;
                // HIS.DAKO++
                if "Agreement Partner Type" = "Agreement Partner Type"::Customer then begin
                    // HIS.DAKO--
                    CustomerLoc.Get("Customer No.");
                    "Customer Name" := CustomerLoc.Name;
                    // HIS.DAKO++
                end else begin
                    VendorLoc.Get("Customer No.");
                    "Customer Name" := VendorLoc.Name;
                end;
                // HIS.DAKO--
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
            CalcFormula = Sum("KVSPSAJobPSPLine"."Total Price (LCY)" WHERE("HISOutline Agreement No." = FIELD("No."),
                                                                            Active = CONST(true)));
            Caption = 'Total Stock (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Accruals (LCY)"; Decimal)
        {
            CalcFormula = Sum("Job Ledger Entry"."Total Cost (LCY)" WHERE("HISOutline Agreement No." = FIELD("No."),
                                                                           "KVSPSAWork Package Code" = FIELD("Work Package Filter"),
                                                                           "Entry Type" = CONST(Usage)));
            Caption = 'Accrual Postings (LCY)';
            Description = 'Work Package Filter MUST be set!';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Invoiced (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            CalcFormula = - Sum("Job Ledger Entry"."Total Price (LCY)" WHERE("HISOutline Agreement No." = FIELD("No."),
                                                                             "Entry Type" = CONST(Sale)));
            Caption = 'Invoiced (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Work Package Filter"; Code[20])
        {
            Caption = 'Work Package Filter';
            FieldClass = FlowFilter;
        }
        field(50000; "Agreement Partner Type"; Option)
        {
            Caption = 'Agreement Partner Type';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
            OptionCaption = 'Customer,Vendor';
            OptionMembers = Customer,Vendor;
        }
        field(50001; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "AZ No.")
        {
        }
        key(Key3; "BM No.")
        {
        }
        key(Key4; "Customer No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "AZ No.", "BM No.", "Customer No.", "Customer Name")
        {
        }
    }

    trigger OnDelete()
    begin
        if CheckIfUsed then begin
            Error(C_KVS_UsedDeleteErr, TableCaption, "No.");
        end;
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            OutlineAgreementSetup.Get;
            OutlineAgreementSetup.TestField("Outline Agreement Nos.");
            NoSeriesMgt.InitSeries(OutlineAgreementSetup."Outline Agreement Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        OutlineAgreementSetup: Record "HISOutline Agreement Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        C_KVS_UsedDeleteErr: Label 'You cannot delete %1 %2 because the record is used.', Comment = 'You cannot delete Outline Agreement ABC001 because the record is used.';
        C_KVS_ConfirmCustomerChangeIfUsedQst: Label '%1 %2 has been used in job planning or posting, do you want to change the customer anyway?';
        HasGotOutlineAgreementSetup: Boolean;

    procedure AssistEdit(OldOutlineAgreementPar: Record "HISOutline Agreement"): Boolean
    var
        OutlineAgreementLoc: Record "HISOutline Agreement";
    begin
        with OutlineAgreementLoc do begin
            OutlineAgreementLoc := Rec;
            OutlineAgreementSetup.Get;
            OutlineAgreementSetup.TestField("Outline Agreement Nos.");
            if NoSeriesMgt.SelectSeries(OutlineAgreementSetup."Outline Agreement Nos.", OldOutlineAgreementPar."No. Series", "No. Series") then begin
                OutlineAgreementSetup.Get;
                OutlineAgreementSetup.TestField("Outline Agreement Nos.");
                NoSeriesMgt.SetSeries("No.");
                Rec := OutlineAgreementLoc;
                exit(true);
            end;
        end;
    end;

    local procedure CheckIfUsed() IsUsedRetVal: Boolean
    begin
        SetWorkPackageFilter;
        CalcFields("Total Stock (LCY)", "Invoiced (LCY)", "Accruals (LCY)");
        IsUsedRetVal :=
          ("Total Stock (LCY)" <> 0) or
          ("Invoiced (LCY)" <> 0) or
          ("Accruals (LCY)" <> 0);
    end;

    procedure SetWorkPackageFilter()
    begin
        GetOutlineAgreementSetup;
        if OutlineAgreementSetup."Work Package Accruals" <> '' then begin
            SetFilter("Work Package Filter", OutlineAgreementSetup."Work Package Accruals");
        end;
    end;

    local procedure GetOutlineAgreementSetup()
    begin
        if HasGotOutlineAgreementSetup then begin
            exit;
        end;
        OutlineAgreementSetup.Get;
        HasGotOutlineAgreementSetup := true;
    end;
}

