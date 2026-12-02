// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-06-09  AnMa    200186086   procedure KFZ-Code setzen

tableextension 50014 HISPurchaseLine extends "Purchase Line"
{
    fields
    {
        modify("Job No.")
        {
            trigger OnBeforeValidate()
            begin
                if Rec."Job No." <> xRec."Job No." then
                    Rec.TestStatusOpen();
            end;

            trigger OnAfterValidate()
            var
                PurchaseHeaderLoc: Record "Purchase Header";
                JobPostingApprovalMgt: Codeunit HISJobPostingApprovalMgt;
                JobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;

            begin
                if not Rec.IsTemporary and
                   (Rec."Job No." <> '')
                then begin
                    PurchaseHeaderLoc.Get(Rec."Document Type", Rec."Document No.");
                    JobPostingApprovalMgt.IsJobPostingAllowed(Rec."Job No.", PurchaseHeaderLoc."Posting Date");
                end;

                if Rec."Document Type" = Rec."Document Type"::Order then begin
                    // skip CheckFinalInvoiceInJob if message is already displayed on purchase header
                    PurchaseHeaderLoc.Get(Rec."Document Type", Rec."Document No.");
                    if PurchaseHeaderLoc."KVSPSAJob No." <> Rec."Job No." then
                        JobStatusBudgetModifCheck.CheckFinalInvoiceInJob(Rec."Job No.", xRec."Job No.");
                end;
            end;
        }
        modify("KVSPSABudget Line No.")
        {
            trigger OnAfterValidate()
            var
                KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
                HISEnumMapping: Codeunit HISEnumMapping;
                KVSPSAFindPSPAndBudgetLine: Codeunit KVSPSAFindPSPAndBudgetLine;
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
        modify("KVSPSATo-Do No.")
        {
            trigger OnAfterValidate()
            var
                JobBudgetLine: Record "KVSPSA Job Budget Line";
            begin
                if Rec.IsTemporary then
                    exit;

                JobBudgetLine.SetCurrentKey("To-Do No.", Active);
                JobBudgetLine.SetRange("Job No.", Rec."Job No.");
                JobBudgetLine.SetRange("To-Do No.", Rec."KVSPSATo-Do No.");
                JobBudgetLine.SetRange(Active, true);
                JobBudgetLine.SetLoadFields("HISCustomer Reference");
                if JobBudgetLine.FindLast() then
                    Rec."HISCustomer Reference" := JobBudgetLine."HISCustomer Reference";
            end;
        }
        modify("Line Discount %")
        {
            trigger OnBeforeValidate()
            var
                MinDiscountErr: Label 'The minimum value that is allowed for %1 is -100.', Comment = '%1 = Fieldcaption of Line Discount %';
            begin
                if Rec."Line Discount %" < -100 then
                    Error(MinDiscountErr, Rec.FieldCaption("Line Discount %"));
            end;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            begin
                if Rec."No." <> '' then
                    GetFAPostingTypeDim();
            end;
        }
        modify("Requested Receipt Date")
        {
            trigger OnAfterValidate()
            begin
                if "Requested Receipt Date" <> 0D then
                    Validate("HISReceipt not later than", "Requested Receipt Date");
            end;
        }
        modify("Unit Cost (LCY)")
        {
            trigger OnAfterValidate()
            begin
                Rec.InitOutstandingAmount();
            end;
        }
        field(50000; "HISActual Quantity"; Decimal)
        {
            Caption = 'Actual Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                CannotBeGreaterErr: Label '%1 cannot be more than %2.';
            begin
                if "HISActual Quantity" > xRec."HISActual Quantity" then
                    Error(CannotBeGreaterErr, FieldCaption("HISActual Quantity"), xRec."HISActual Quantity");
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
            TableRelation = "HISGuarantee Statement"."No." where(
                Type = const(HISPartnerType::Vendor),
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
        field(50600; HISOutstAmtWithOHLvl1LCY; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 1';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50601; HISOutstAmtWithOHLvl2LCY; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 2';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    trigger OnInsert()
    begin
        GetFAPostingTypeDim();
    end;

    var
        OrigPurchaseLine: Record "Purchase Line";
        InitOutstandingAmounts, OrigPurchaseLineSet : Boolean;

    procedure HISGetOrigPurchaseLine(var PurchaseLine: Record "Purchase Line"): Boolean
    begin
        PurchaseLine := OrigPurchaseLine;
        exit(OrigPurchaseLineSet);
    end;

    procedure HISResetOrigPurchaseLine()
    begin
        Clear(OrigPurchaseLine);
        OrigPurchaseLineSet := false;
    end;

    procedure HISSetOrigPurchaseLine(PurchaseLine: Record "Purchase Line")
    begin
        OrigPurchaseLine := PurchaseLine;
        OrigPurchaseLineSet := true;
    end;

    internal procedure GetInitOutstandingAmounts(): Boolean
    begin
        exit(InitOutstandingAmounts);
    end;

    internal procedure HISInitOutStandingAmountWithOverhead()
    var
        AdditionManagement: Codeunit HISAdditionManagement;
    begin
        if Rec.Quantity = 0 then begin
            Rec.HISOutstAmtWithOHLvl1LCY := 0;
            Rec.HISOutstAmtWithOHLvl2LCY := 0;
        end else begin
            Rec.HISOutstAmtWithOHLvl1LCY :=
                Rec."Outstanding Amount" * (1 + AdditionManagement.GetAdditionLevel1(Rec."Job No.", Rec."KVSPSAWork Package Code", Rec."Gen. Prod. Posting Group", Rec.GetDate()) / 100);
            Rec.HISOutstAmtWithOHLvl2LCY :=
              Rec.HISOutstAmtWithOHLvl1LCY * (1 + AdditionManagement.GetAdditionLevel2(Rec."Job No.", Rec."KVSPSAWork Package Code", Rec."Gen. Prod. Posting Group", Rec.GetDate()) / 100);
            Rec.HISOutstAmtWithOHLvl1LCY := Round(Rec.HISOutstAmtWithOHLvl1LCY);
            Rec.HISOutstAmtWithOHLvl2LCY := Round(Rec.HISOutstAmtWithOHLvl2LCY);
        end;
    end;

    internal procedure SetInitOutstandingAmounts(NewValue: Boolean)
    begin
        InitOutstandingAmounts := NewValue;
    end;

    internal procedure UpdateQtyBaseAndWorkPackageCodeFromPurchInvLedgerEntry()
    var
        PurchInvLedgerEntry: Record "KVSPSAPurch. Inv. Ledger Entry";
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
#pragma warning disable AA0210
        PurchInvLedgerEntry.SetRange("Job No.", "Job No.");
#pragma warning restore AA0210
        PurchInvLedgerEntry.FindFirst();

        Rec.Validate("KVSPSAWork Package Code", PurchInvLedgerEntry."Work Package Code");
        if Rec.Quantity = 0 then begin
            PurchInvLedgerEntry.CalcSums("Quantity (Base)");
            Rec.Validate("Quantity (Base)", (PurchInvLedgerEntry."Quantity (Base)" * (-1)));
        end;
        Rec.Modify();
    end;

    internal procedure ValidateJobNoToPurchLine(FieldNumber: Integer; ShortcutDimCode: Code[20]);
    var
        ExtDimensionMgt: Codeunit HISExtDimensionMgt;
        JobNoDimValue: Code[20];
    begin
        if Rec."Job No." <> '' then
            exit;

        JobNoDimValue := ExtDimensionMgt.GetJobNoFromShortCutDim(ShortcutDimCode, FieldNumber);

        if JobNoDimValue <> '' then begin
            Rec.Validate("Job No.", JobNoDimValue);
            Rec.Modify();
        end;
    end;

    local procedure GetFAPostingTypeDim()
    var
        FaPostingDimLoc: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        if Rec.Type <> Enum::"Purchase Line Type"::"Fixed Asset" then
            exit;

        FaPostingDimLoc.AssignFAPostingDim(Enum::"Gen. Journal Line FA Posting Type"::"Acquisition Cost", false, Rec."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(Rec."Dimension Set ID", Rec."Shortcut Dimension 1 Code", Rec."Shortcut Dimension 2 Code");
    end;

    // START HIS Ticket#200186086
    procedure SetPurchLineKFZDimension(var PurchLine: Record "Purchase Line"; KFZCode: Code[20]): Boolean
    var
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        DimensionValue: Record "Dimension Value";
        DimMgt: Codeunit DimensionManagement;
        NewDimensionSetID: Integer;
    begin
        if not DimensionValue.Get('KFZ', KFZCode) then
            exit(false);

        if DimensionValue.Blocked then
            exit(false);

        DimMgt.GetDimensionSet(
            TempDimSetEntry,
            PurchLine."Dimension Set ID");

        TempDimSetEntry.SetRange("Dimension Code", 'KFZ');
        if TempDimSetEntry.FindFirst() then
            exit(false);

        TempDimSetEntry.Reset();

        TempDimSetEntry.Init();
        TempDimSetEntry."Dimension Set ID" := PurchLine."Dimension Set ID";
        TempDimSetEntry.Validate("Dimension Code", 'KFZ');
        TempDimSetEntry.Validate("Dimension Value Code", KFZCode);
        TempDimSetEntry.Insert();

        NewDimensionSetID :=
            DimMgt.GetDimensionSetID(TempDimSetEntry);

        if NewDimensionSetID = PurchLine."Dimension Set ID" then
            exit(false);

        PurchLine.Validate("Dimension Set ID", NewDimensionSetID);

        exit(true);
    end;
    // STOP HIS Ticket#200186086
}
