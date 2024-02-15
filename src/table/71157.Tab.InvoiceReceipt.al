table 71157 "HISInvoice Receipt"
{
    // ---------------------------------------------
    // KUMAVISION: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         16.10.08 sk     created
    // 01         16.11.09 sst    new local function CheckExternalDocNo
    // 02         02.02.12 sst    description Length changed from 80 to 50 (as in Purchase Line)
    // 03         16.02.12 sk     new fields + Due Date Calculation:
    //                            - 32 Payment Terms Code (Code10)
    //                            - 33 Due Date (Date)
    //                            - 34 Pmt. Discount Date (Date)
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-09-09  stw     1593         Fixes for BC14 (No. Series, Posting Group Length, USer ID)

    Caption = 'Invoice Receipt';
    LookupPageID = "HISInvoice Receipt List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    PurchSetup.Get;
                    NoSeriesMgt.TestManual(PurchSetup."Invoice Receipt Nos.");
                end;
            end;
        }
        field(2; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';

            trigger OnValidate()
            begin
                // Start gl03.sk
                Validate("Payment Terms Code");
                // Stop gl03.sk
            end;
        }
        field(3; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                if Vend.Get("Vendor No.") then begin
                    if Vend."Primary Contact No." <> '' then
                        "Contact No." := Vend."Primary Contact No."
                    else begin
                        ContBusRel.Reset;
                        ContBusRel.SetCurrentKey("Link to Table", "No.");
                        ContBusRel.SetRange("Link to Table", ContBusRel."Link to Table"::Vendor);
                        ContBusRel.SetRange("No.", "Vendor No.");
                        if ContBusRel.Find('-') then
                            "Contact No." := ContBusRel."Contact No.";
                    end;
                    Description := Vend.Name;
                    Name := Vend.Name;
                    "Currency Code" := Vend."Currency Code";
                    "Gen. Bus. Posting Group" := Vend."Gen. Bus. Posting Group";
                    "VAT Bus. Posting Group" := Vend."VAT Bus. Posting Group";
                    // Start gl03.sk
                    Validate("Payment Terms Code", Vend."Payment Terms Code");
                    // Stop gl03.sk
                end;

                // Start GL02.sst
                CheckExternalDocNo;
                // Stop GL02.sst

                CreateDim(DATABASE::Vendor, "Vendor No.",
                  DATABASE::Job, '',
                  DATABASE::"Salesperson/Purchaser", InvReceipt."Forwarded to",
                  DATABASE::Campaign, '',
                  DATABASE::"Responsibility Center", '');
            end;
        }
        field(4; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            TableRelation = Contact;

            trigger OnLookup()
            begin
                if ("Vendor No." <> '') and (Cont.Get("Contact No.")) then
                    Cont.SetRange("Company No.", Cont."Company No.")
                else
                    if "Vendor No." <> '' then begin
                        ContBusRel.Reset;
                        ContBusRel.SetCurrentKey("Link to Table", "No.");
                        ContBusRel.SetRange("Link to Table", ContBusRel."Link to Table"::Vendor);
                        ContBusRel.SetRange("No.", "Vendor No.");
                        if ContBusRel.Find('-') then
                            Cont.SetRange("Company No.", ContBusRel."Contact No.");
                    end else
                        Cont.SetFilter("Company No.", '<>''''');

                if "Contact No." <> '' then
                    if Cont.Get("Contact No.") then;
                if PAGE.RunModal(0, Cont) = ACTION::LookupOK then begin
                    xRec := Rec;
                    Validate("Contact No.", Cont."No.");
                end;
            end;

            trigger OnValidate()
            begin
                if ("Vendor No." <> '') and ("Contact No." <> '') then begin
                    Cont.Get("Contact No.");
                    ContBusRel.Reset;
                    ContBusRel.SetCurrentKey("Link to Table", "No.");
                    ContBusRel.SetRange("Link to Table", ContBusRel."Link to Table"::Vendor);
                    ContBusRel.SetRange("No.", "Vendor No.");
                    if ContBusRel.Find('-') then
                        if ContBusRel."Contact No." <> Cont."Company No." then
                            Error(C_GL002, Cont."No.", Cont.Name, "Vendor No.");
                end;

                Cont.Get("Contact No.");
                ContBusRel.Reset;
                ContBusRel.SetCurrentKey("Link to Table", "Contact No.");
                ContBusRel.SetRange("Link to Table", ContBusRel."Link to Table"::Vendor);
                ContBusRel.SetRange("Contact No.", Cont."Company No.");
                if ContBusRel.Find('-') then begin
                    if ("Vendor No." <> '') and
                       ("Vendor No." <> ContBusRel."No.")
                    then
                        Error(C_GL003, Cont."No.", Cont.Name, "Vendor No.")
                    else
                        if "Vendor No." = '' then
                            Validate("Vendor No.", ContBusRel."No.");
                end;
                Name := Cont.Name;
            end;
        }
        field(5; "Invoice Date"; Date)
        {
            Caption = 'Invoice Date';

            trigger OnValidate()
            begin
                // Start gl03.sk
                Validate("Payment Terms Code");
                // Stop gl03.sk
            end;
        }
        field(6; "Ext. Document No."; Code[35])
        {
            Caption = 'Ext. Document No.';
            NotBlank = true;

            trigger OnValidate()
            begin
                // Start GL02.sst
                CheckExternalDocNo;
                // Stop GL02.sst
            end;
        }
        field(7; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(8; "Invoice Amount Gross"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Invoice Amount Gross';
        }
        field(9; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Registered,Forwarded,Document created,Document posted,Cancelled';
            OptionMembers = Registered,Forwarded,"Document created","Document posted",Cancelled;
        }
        field(10; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            TableRelation = IF ("Creation Type" = CONST(Invoice)) "Purchase Header"."No." WHERE("Document Type" = CONST(Invoice))
            ELSE
            IF ("Creation Type" = CONST("Credit Memo")) "Purchase Header"."No." WHERE("Document Type" = CONST("Credit Memo"));
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(11; "Posted Document No."; Code[20])
        {
            Caption = 'Posted Document No.';
            Editable = false;
            TableRelation = IF ("Creation Type" = CONST(Invoice)) "Purch. Inv. Header"."No."
            ELSE
            IF ("Creation Type" = CONST("Credit Memo")) "Purch. Cr. Memo Hdr."."No.";
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(12; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            Editable = false;
        }
        field(13; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(14; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(15; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(16; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            Editable = false;
            TableRelation = "Gen. Journal Template";
        }
        field(17; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            Editable = false;
            TableRelation = "Gen. Journal Batch".Name WHERE("Journal Template Name" = FIELD("Journal Template Name"));
        }
        field(18; "Creation Type"; Option)
        {
            Caption = 'Creation Type';
            Editable = false;
            InitValue = Journal;
            OptionCaption = ' ,Invoice,Journal,Credit Memo';
            OptionMembers = " ",Invoice,Journal,"Credit Memo";
        }
        field(19; Name; Text[100])
        {
            Caption = 'Name';
            Editable = false;
        }
        field(20; "Responsible Purchaser"; Code[20])
        {
            Caption = 'Responsible Purchaser';
        }
        field(21; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Invoice,Credit Memo';
            OptionMembers = Invoice,"Credit Memo";

            trigger OnValidate()
            begin
                TestField("Invoice Amount Gross", 0);
                TestField("Invoice Amount Net", 0);
            end;
        }
        field(22; "Invoice Amount Net"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Invoice Amount Net';
        }
        field(23; "VAT Bus. Posting Group"; Code[20])
        {
            Caption = 'VAT Bus. Posting Group ';
            Editable = true;
            TableRelation = "VAT Business Posting Group";

            trigger OnValidate()
            begin
                if (xRec."Vendor No." = "Vendor No.") and
                   (xRec."VAT Bus. Posting Group" <> "VAT Bus. Posting Group") then
                    Modify;
            end;
        }
        field(24; Comment; Boolean)
        {
            CalcFormula = Exist("Purch. Comment Line" WHERE("Document Type" = CONST("Invoice Receipt"),
                                                             "No." = FIELD("No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(26; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(27; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
        }
        field(28; "Forward Date"; Date)
        {
            Caption = 'Forward Date';
            Editable = true;

            trigger OnValidate()
            begin
                if (Status = Status::Forwarded) and ("Forward Date" <> xRec."Forward Date") then
                    Error(C_GL009);

                if (Status = Status::Registered) and ("Forward Date" <> 0D) then
                    Status := Status::Forwarded;
            end;
        }
        field(29; "Forwarded to"; Code[20])
        {
            Caption = 'forwarded to';
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            begin
                if (Status = Status::Forwarded) and ("Forwarded to" <> xRec."Forwarded to") then
                    Error(C_GL009);
            end;
        }
        field(30; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Business Post. Group';
            TableRelation = "Gen. Business Posting Group";

            trigger OnValidate()
            begin
                if (xRec."Vendor No." = "Vendor No.") and
                   (xRec."Gen. Bus. Posting Group" <> "Gen. Bus. Posting Group")
                then
                    if GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp, "Gen. Bus. Posting Group") then begin
                        "VAT Bus. Posting Group" := GenBusPostingGrp."Def. VAT Bus. Posting Group";
                    end;
            end;
        }
        field(31; "Order No."; Code[20])
        {
            Caption = 'Order No.';
        }
        field(32; "Payment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";

            trigger OnValidate()
            begin
                // Start gl03.skNo. - OnValidate()
                DocDate := "Invoice Date";
                "Invoice Date" := GetNewDocDate("Payment Terms Code", "Invoice Date", 0D, "Receipt Date");

                "Due Date" := 0D;
                "Pmt. Discount Date" := 0D;
                case "Document Type" of
                    "Document Type"::Invoice:
                        if ("Payment Terms Code" <> '') and ("Invoice Date" <> 0D) then begin
                            PaymentTerms.Get("Payment Terms Code");
                            "Due Date" := CalcDate(PaymentTerms."Due Date Calculation", "Invoice Date");
                            "Pmt. Discount Date" := CalcDate(PaymentTerms."Discount Date Calculation", "Invoice Date");
                        end;
                    "Document Type"::"Credit Memo":
                        if ("Payment Terms Code" <> '') and ("Invoice Date" <> 0D) then begin
                            PaymentTerms.Get("Payment Terms Code");
                            if PaymentTerms."Calc. Pmt. Disc. on Cr. Memos" then begin
                                "Due Date" := CalcDate(PaymentTerms."Due Date Calculation", "Invoice Date");
                                "Pmt. Discount Date" :=
                                  CalcDate(PaymentTerms."Discount Date Calculation", "Invoice Date");
                            end else
                                "Due Date" := "Invoice Date";
                        end;
                    else
                        "Due Date" := "Invoice Date";
                end;

                "Invoice Date" := DocDate;
                // Stop gl03.sk
            end;
        }
        field(33; "Due Date"; Date)
        {
            Caption = 'Due Date';
        }
        field(34; "Pmt. Discount Date"; Date)
        {
            Caption = 'Pmt. Discount Date';
        }
        field(480; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions;
            end;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Ext. Document No.", "Vendor No.")
        {
        }
        key(Key3; "Receipt Date", "Vendor No.", "Ext. Document No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Error(C_GL004);
    end;

    trigger OnInsert()
    begin
        PurchSetup.Get;
        if "No." = '' then begin
            PurchSetup.TestField("Invoice Receipt Nos.");
            NoSeriesMgt.InitSeries(PurchSetup."Invoice Receipt Nos.", xRec."No. Series", "Receipt Date", "No.", "No. Series");
        end;
        "User ID" := UserId;
        "Entry Date" := Today;
    end;

    trigger OnModify()
    begin
        if Status > Status::Forwarded then
            Error(C_GL001, FieldCaption(Status), Status);
    end;

    var
        Vend: Record Vendor;
        Cont: Record Contact;
        ContBusRel: Record "Contact Business Relation";
        PurchSetup: Record "Purchases & Payables Setup";
        UserSetup: Record "User Setup";
        GLAcc: Record "G/L Account";
        DimVal: Record "Dimension Value";
        SalesPerson: Record "Salesperson/Purchaser";
        VATPostSetup: Record "VAT Posting Setup";
        GenBusPostingGrp: Record "Gen. Business Posting Group";
        InvReceipt: Record "HISInvoice Receipt";
        C_GL001: Label 'You can not make any modifications if the %1 is %2.';
        C_GL002: Label 'Contact %1 %2 is related to a different company than vendor %3.';
        C_GL003: Label 'Contact %1 %2 is not related to vendor %3.';
        C_GL004: Label 'You can not delete a %1. Blease cancel the document.';
        C_GL005: Label 'You are not allowed to change the field %1.';
        C_GL006: Label 'Amount must be positive if document type is %1.';
        C_GL007: Label 'Amount must be negative if document type is %1.';
        C_GL008: Label '%1 %2 exists already.';
        PaymentTerms: Record "Payment Terms";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        C_GL009: Label 'This field cannot be changed if the status is "Forwarded".';
        DimMgt: Codeunit DimensionManagement;
        DocDate: Date;

    internal procedure AssistEdit(OldInvReceipt: Record "HISInvoice Receipt"): Boolean
    begin
        PurchSetup.Get;
        PurchSetup.TestField("Invoice Receipt Nos.");
        if NoSeriesMgt.SelectSeries(PurchSetup."Invoice Receipt Nos.", OldInvReceipt."No. Series", "No. Series") then begin
            PurchSetup.Get;
            PurchSetup.TestField("Invoice Receipt Nos.");
            NoSeriesMgt.SetSeries("No.");
            exit(true);
        end;
    end;

    internal procedure Navigate()
    var
        NavigatePage: Page Navigate;
    begin
        NavigatePage.SetDoc("Posting Date", "Posted Document No.");
        NavigatePage.Run;
    end;

    internal procedure CreateDim(Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20]; Type3: Integer; No3: Code[20]; Type4: Integer; No4: Code[20]; Type5: Integer; No5: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
        DimMgt: Codeunit DimensionManagement;
    begin
        // ToDo : GetDefaultDimension
        // SourceCodeSetup.Get;
        // TableID[1] := Type1;
        // No[1] := No1;
        // TableID[2] := Type2;
        // No[2] := No2;
        // TableID[3] := Type3;
        // No[3] := No3;
        // TableID[4] := Type4;
        // No[4] := No4;
        // TableID[5] := Type5;
        // No[5] := No5;

        // "Global Dimension 1 Code" := '';
        // "Global Dimension 2 Code" := '';
        // "Dimension Set ID" :=
        //   DimMgt.GetDefaultDimID(TableID, No, SourceCodeSetup.Purchases, "Global Dimension 1 Code", "Global Dimension 2 Code", 0, 0);
    end;

    local procedure CheckExternalDocNo()
    var
        invrcpt: Record "HISInvoice Receipt";
    begin
        // Lokale Funktion, prüft, ob ext. Belegnr. bereits vorhandne ist.
        // Start GL02.sst
        if ("Ext. Document No." <> '') then begin
            InvReceipt.Reset;
            InvReceipt.SetCurrentKey("Ext. Document No.", "Vendor No.");
            InvReceipt.SetRange("Ext. Document No.", "Ext. Document No.");
            InvReceipt.SetRange("Vendor No.", "Vendor No.");
            InvReceipt.SetRange("No.", '<>%1', "No.");
            if not InvReceipt.IsEmpty then
                Error(C_GL008, FieldCaption("Ext. Document No."), "Ext. Document No.");
        end;
        // Stop GL02.sst
    end;

    internal procedure ShowDimensions()
    var
        OldDimSetID: Integer;
    begin
        // ToDo : ShowDimensions
        // OldDimSetID := "Dimension Set ID";
        // "Dimension Set ID" :=
        //   DimMgt.EditDimensionSet2(
        //     "Dimension Set ID", StrSubstNo('%1 %2', "Document Type"::Invoice, "No."),
        //     "Global Dimension 1 Code", "Global Dimension 2 Code");
        // if OldDimSetID <> "Dimension Set ID" then begin
        //     Modify;
        // end;
    end;

    local procedure GetNewDocDate(PaymTermsCodePar: Code[20]; DocDatePar: Date; PostingDatePar: Date; ReceiptDatePar: Date): Date
    var
        PaymentTermsLoc: Record "Payment Terms";
    Begin
        // Start gl01.sk
        IF PaymentTermsLoc.GET(PaymTermsCodePar) THEN BEGIN
            CASE PaymentTermsLoc."Due Date Calc. (Purch.)" OF
                PaymentTermsLoc."Due Date Calc. (Purch.)"::"Document Date":
                    EXIT(DocDatePar);
                PaymentTermsLoc."Due Date Calc. (Purch.)"::"Posting Date":
                    EXIT(PostingDatePar);
                PaymentTermsLoc."Due Date Calc. (Purch.)"::"Receipt Date":
                    // Start gl03.sk
                    IF ReceiptDatePar = 0D THEN
                        ERROR(C_GL001)
                    ELSE
                        // Stop gl03.sk
                        EXIT(ReceiptDatePar);
            END;
        END;
        // Stop gl01.sk
    End;

}

