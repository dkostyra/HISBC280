tableextension 50014 "HISPurchase Line" extends "Purchase Line"
{
    fields
    {
        // TODO: HIS MinValue cannot be changed anymore. User has to modify the unit cost instead
        /*
        //Unsupported feature: Property Modification (MinValue) on ""Line Discount %"(Field 27)".
           { 27  ;   ;Line Discount %     ;Decimal       ;OnValidate=VAR
        ...
                                                   DecimalPlaces=0:5;
                                                   MinValue=-100;
                                                   MaxValue=100 }
        ...
        */

        modify("Requested Receipt Date")
        {
            trigger OnAfterValidate()
            begin
                if "Requested Receipt Date" <> 0D then
                    Validate("HISReceipt not later than", "Requested Receipt Date");
            end;
        }

        modify("KVSPSABudget Line No.")
        {
            trigger OnAfterValidate()
            var
                KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
                KVSPSAFindPSPAndBudgetLine: Codeunit KVSPSAFindPSPAndBudgetLine;
                HISEnumMapping: Codeunit HISEnumMapping;
                ErrorText: Text;
            begin
                if Rec."KVSPSABudget Line No." <> 0 then
                    if KVSPSAFindPSPAndBudgetLine.TestConnectedBudget(Rec."Job No.", Rec."KVSPSAWork Package Code", Rec."KVSPSAPhase Code", Rec."KVSPSATask Code", Rec."KVSPSAStep Code",
                                Rec."KVSPSABudget Line No.", Format(Rec.Type), HISEnumMapping.PurchaseLineTypeToJobBudgetLineType(Rec.Type), Rec."No.", Rec."Variant Code",
                                KVSPSAJobBudgetLine, ErrorText)
                    then
                        Rec.Validate("Expected Receipt Date", KVSPSAJobBudgetLine."Starting Date");

            end;
        }

        field(50000; "HISActual Quantity"; Decimal)
        {
            Caption = 'Actual Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;


            trigger OnValidate()
            var
                Text039: Label 'cannot be more than %1.';
            begin
                if "HISActual Quantity" > xRec."HISActual Quantity" then
                    Error('%1 ' + StrSubstNo(Text039, xRec."HISActual Quantity"), FieldCaption("HISActual Quantity"));
            end;
        }
        field(50001; "HISOrder Line Relationship"; Integer)
        {
            CalcFormula = count("CDC Purchase Line Relationship" where(
#pragma warning disable AL0603
                "Related Document Type" = field("Document Type"),
#pragma warning restore AL0603
                "Related Document No." = field("Document No."),
                "Related Line No." = field("Line No.")));
            Caption = 'Related Document Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50002; "HISInvoice Line Relationship"; Integer)
        {
            CalcFormula = count("CDC Purchase Line Relationship" where(
#pragma warning disable AL0603
                "Document Type" = field("Document Type"),
#pragma warning restore AL0603
                "Document No." = field("Document No."),
                "Document Line No." = field("Line No.")));
            Caption = 'Related Document Lines';
            Description = 'HIS012.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "HISPurch. Account"; Code[20])
        {
            CalcFormula = lookup("General Posting Setup"."Purch. Account" where(
                "Gen. Bus. Posting Group" = field("Gen. Bus. Posting Group"),
                "Gen. Prod. Posting Group" = field("Gen. Prod. Posting Group")));
            Caption = 'Purch. Account';
            Description = 'HIS226.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; "HISNo. 2"; Code[20])
        {
            Caption = 'No. 2';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = Item."No. 2";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                rItem: Record Item;
            begin
                if "HISNo. 2" <> '' then begin
                    rItem.SetRange("No. 2", "HISNo. 2");
                    if rItem.FindFirst() then
                        Validate("No.", rItem."No.");
                end;
            end;
        }
        field(50020; "HISGuarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = CustomerContent;
            Description = 'HIS317.DAKO';
            TableRelation = "HISGuarantee Statement"."No." where(Type = const(Vendor),
                                                               "Cust. Vend. No." = field("Buy-from Vendor No."),
                                                               "Job No." = field("Job No."),
                                                               "Order No." = field("Document No."));
        }
        field(50021; "HISGuarantee Statement Status"; Enum HISGuaranteeStatementStatus)
        {
            CalcFormula = lookup("HISGuarantee Statement".Status where("No." = field("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Description = 'HIS317.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50030; "HISCauser of Demand"; Code[50])
        {
            Caption = 'Causer of Demand Code';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'HIS259.DAKO';
            TableRelation = "User Setup";
            //This property is currently not supported
            //TestTableRelation = false;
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
        field(50064; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS146';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rCustRef: Record "HISCustomer Reference";
                rJob: Record Job;
                fCustRef: Page "HISCustomer References";
            begin
                rJob.Get("Job No.");
                rCustRef.FilterGroup(2);
                rCustRef.SetRange("Job No.", "Job No.");
                rCustRef.FilterGroup(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode(true);
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal() = Action::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference" := rCustRef."Customer Reference No.";
                end;
            end;
        }
        field(50065; "HISReceipt not later than"; Date)
        {
            Caption = 'Receipt not later than';
            DataClassification = CustomerContent;
            Description = 'HIS399';
        }
        field(50600; "HISOutstAmt w. OH Lvl 1 (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 1';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50601; "HISOutstAmt w. OH Lvl 2 (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 2';
            DataClassification = CustomerContent;
            Editable = false;
        }

    }

    internal procedure UpdateQtyBaseAndWorkPackageCodeFromPurchInvLedgerEntry()
    VAR
        KVSPSAPurchInvLedgerEntry: Record "KVSPSAPurch. Inv. Ledger Entry";
        PurchInvLedgerEntry: Record "KVSPSAPurch. Inv. Ledger Entry";
        PurchInvLedEntries: Page "KVSPSAPurch. Inv. Led. Entries";
        InvLedgerEntryContextErr: Label 'You can only use invoice entries for resources related to a project.';
    begin
        if (Type <> Type::Resource) or
            ("Job No." = '')
        then
            Error(InvLedgerEntryContextErr);

        Rec.TestField("KVSPSAWork Package Code", '');

        PurchInvLedgerEntry.SetCurrentKey("Purch. Doc. Type", "Purch. Doc. No.", "Purch. Doc. Line No.");
        PurchInvLedgerEntry.SetRange("Purch. Doc. Type", "Document Type");
        PurchInvLedgerEntry.SetRange("Purch. Doc. No.", "Document No.");
        PurchInvLedgerEntry.SetRange("Purch. Doc. Line No.", "Line No.");
        PurchInvLedgerEntry.SetRange("Job No.", "Job No.");
        PurchInvLedgerEntry.FindFirst();

        Rec.Validate("KVSPSAWork Package Code", PurchInvLedgerEntry."Work Package Code");
        if Rec.Quantity = 0 then begin
            PurchInvLedgerEntry.CALCSUMS("Quantity (Base)");
            Rec.Validate("Quantity (Base)", (PurchInvLedgerEntry."Quantity (Base)" * (-1)));
        end;
        Rec.Modify();
    end;

    internal PROCEDURE ValidateJobNoToPurchLine(FieldNumber: Integer; ShortcutDimCode: Code[20]);
    VAR
        ExtDimensionMgt: Codeunit HISExtDimensionMgt;
        JobNoDimValue: Code[20];
    BEGIN
        IF Rec."Job No." <> '' THEN
            exit;

        JobNoDimValue := ExtDimensionMgt.GetJobNoFromShortCutDim(ShortcutDimCode, FieldNumber);

        Rec.VALIDATE("Job No.", JobNoDimValue);
        Rec.MODIFY;
    END;

    internal procedure SetInitOutstandingAmounts(NewValue: Boolean)
    begin
        InitOutstandingAmounts := NewValue;
    end;

    internal procedure GetInitOutstandingAmounts(): Boolean
    begin
        exit(InitOutstandingAmounts);
    end;

    var
        InitOutstandingAmounts: Boolean;
}
