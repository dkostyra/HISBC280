codeunit 50032 HISAZDCBridgeLib
{
    // ToDo KVS DC: Wahrscheinlich in DC implementiert, Check, if Codeunit still necessary
    // BridgeApp vorhanden
    /*
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2023-10-06  stw  HOER99-1763  Created
    // 001 2023-10-19  stw  HOER99-1763  open DC Pages with PDF instead of Advance Pages
    //                                   Fill Job No.

    Permissions = TableData "KVSADVAdvance Planning Entry" = rm;
    SingleInstance = true;
    TableNo = "CDC Document Value";

    trigger OnRun()
    begin
        case Rec.Code of
            GetApplyToInvoiceNoFieldCode:
                LookupAppliesToInvoiceNo(Rec);
        end;
    end;

    var
        MarkedAdvancePlanningEntries: Record "KVSADVAdvance Planning Entry";
        TempAdvancePlanningEntries: Record "KVSADVAdvance Planning Entry" temporary;
        AmountsDifferTxt: Label 'The planned advance amount of all advance planning entries differs from the captued invoice amount:\Planned: %1\Captured: %2\\';
        ContinueQst: Label 'If you continue the Advance Planning Lines will be automatically updated. Do you wish to continue?';
        ContinueWithoutUpdateQst: Label 'If you continue the Advance Invoice will be created anyway. Do you wish to continue?';
        DatesDifferTxt: Label 'The planned invoice date of at least one advance planning entry differs from the captued invoice date:\Planned: %1\Captured: %2\\';
        DifferencesFoundTxt: Label 'Differences have been found between the selected Advance Planning Entry and the Invoice:\';
        MultipleOrdersSelectedErr: Label 'Only advance planning entries of a single order may be chosen for an advance invoice.';
        NoAdvPlanningEntriesExistWithOrderNoErr: Label 'No open advance planning entries exist for the vendor %1 based on the order %2.';
        NoAdvPlanningEntriesExistWithoutOrderNoErr: Label 'No open advance planning entries exist for the vendor %1 based on any order.';
        NoLinesFoundTxt: Label 'WARNING: No lines recognized.';
        NoOrderMatchAllowedErr: Label 'No Order Match must be used for Advance Documents as they are not based on the order positions itself but on the related Advance Planning Chart.';
        SelectAdvInvoiceToApplyToMsg: Label 'Please select the posted Advance Invoice the Credit Memo %1 should be applied with.';

    local procedure LookupAppliesToInvoiceNo(var DocumentValue: Record "CDC Document Value")
    var
        Document: Record "CDC Document";
        InvoiceNo: Code[20];
    begin
        Document.Get(DocumentValue."Document No.");
        if not LookupAdvanceInvoiceNo(Document, InvoiceNo) then
            exit;

        DocumentValue."Value (Text)" := InvoiceNo;
    end;

    internal procedure GetAdvanceDocTypeFieldCode(): Code[20]
    begin
        exit('ADVANCEDOCTYPE');
    end;

    internal procedure GetApplyToInvoiceNoFieldCode(): Code[20]
    begin
        exit('ADVANCEAPPLYTO');
    end;

    local procedure GetDocumentIsAdvanceDocument(Document: Record "CDC Document"): Boolean
    var
        "Field": Record "CDC Template Field";
        FieldRule: Record "CDC Template Field Rule";
        CaptureMgt: Codeunit "CDC Capture Management";
        AdvanceDocType: Text;
    begin
        // Code based on Function GetIsInvoice of codeunit 6085709 CDCPurchDocManagement
        if not Field.Get(Document."Template No.", Field.Type::Header, GetAdvanceDocTypeFieldCode) then
            exit(false);
        CaptureMgt.FilterRule(Field, FieldRule);
        FieldRule.FindLast;

        AdvanceDocType := CaptureMgt.GetText(Document, Field.Type::Header, GetAdvanceDocTypeFieldCode, 0);
        if AdvanceDocType = '' then
            AdvanceDocType := FillAdvanceDocTypeByDefault(Document, Field);

        exit(UpperCase(FieldRule.Rule) <> UpperCase(AdvanceDocType));
    end;

    local procedure LookupAdvanceInvoiceNo(Document: Record "CDC Document"; var SelectedInvoiceNo: Code[20]): Boolean
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        PurchDocManagement: Codeunit "CDC Purch. Doc. - Management";
        VendorLedgerEntriesList: Page "Vendor Ledger Entries";
        OrderNo: Code[20];
    begin
        VendorLedgerEntry.FilterGroup(2);
        VendorLedgerEntry.SetRange("Vendor No.", Document.GetSourceID);
        VendorLedgerEntry.SetRange(Open, true);

        OrderNo := CopyStr(PurchDocManagement.GetOurDocumentNo(Document), 1, MaxStrLen(OrderNo));
        if OrderNo <> '' then begin
            VendorLedgerEntry.SetRange("Adv. Source No.", OrderNo);
        end;

        VendorLedgerEntry.SetRange("KVSADVAdvance Document Type", VendorLedgerEntry."KVSADVAdvance Document Type"::AdvInvoice);
        VendorLedgerEntry.FilterGroup(0);

        VendorLedgerEntriesList.SetTableView(VendorLedgerEntry);
        VendorLedgerEntriesList.LookupMode(true);
        if VendorLedgerEntriesList.RunModal <> ACTION::LookupOK then
            exit(false);

        VendorLedgerEntriesList.GetRecord(VendorLedgerEntry);
        SelectedInvoiceNo := VendorLedgerEntry."Document No.";
        exit(true);
    end;

    local procedure FillAdvanceDocTypeByDefault(var Document: Record "CDC Document"; "Field": Record "CDC Template Field"): Text
    var
        CaptionEndWord: array[100] of Record "CDC Document Word";
        CaptionStartWord: array[100] of Record "CDC Document Word";
        TemplFieldCaption: Record "CDC Template Field Caption";
        CaptureEngine: Codeunit "CDC Capture Engine";
        CaptureMgt: Codeunit "CDC Capture Management";
        CodePart: Code[250];
        TopMostCodePart: Code[250];
        TopMostY: Integer;
        CaptionPart: Text[250];
    begin
        // Code based on Section "FIND THE DOCUMENT TYPE" of codeunit 6085703 CDCPurchFullCapture
        TemplFieldCaption.SetRange("Template No.", Document."Template No.");
        TemplFieldCaption.SetRange(Type, Field.Type);
        TemplFieldCaption.SetRange(Code, Field.Code);
        if not TemplFieldCaption.FindSet(false) then
            exit;

        TopMostY := 0;

        repeat
            if StrPos(TemplFieldCaption.Caption, ':') <> 0 then begin
                CodePart := DelChr(CopyStr(TemplFieldCaption.Caption, 1, StrPos(TemplFieldCaption.Caption, ':') - 1), '<>', ' ');
                CaptionPart := DelChr(CopyStr(TemplFieldCaption.Caption, StrPos(TemplFieldCaption.Caption, ':') + 1), '<>', ' ');
                if (CodePart <> '') and (CaptionPart <> '') then begin
                    TemplFieldCaption.Caption := CaptionPart;
                    if CaptureEngine.FindCaption(Document."No.", 1, Field, TemplFieldCaption, CaptionStartWord, CaptionEndWord) then
                        if (CaptionStartWord[1].Top < TopMostY) or (TopMostY = 0) then begin
                            TopMostY := CaptionStartWord[1].Top;
                            TopMostCodePart := CodePart;
                        end;
                end;
            end;
        until TemplFieldCaption.Next = 0;

        // By default assign regular invoice
        if TopMostCodePart = '' then
            TopMostCodePart := CodePart;

        CaptureMgt.UpdateFieldValue(Document."No.", 0, 0, Field, TopMostCodePart, true, false);
        exit(TopMostCodePart);
    end;

    local procedure DeleteDCCommentByText(DocumentNo: Code[20]; CommentText: Text[250])
    var
        DocumentComment: Record "CDC Document Comment";
    begin
        DocumentComment.SetRange("Document No.", DocumentNo);
        DocumentComment.SetRange(Comment, CommentText);
        if DocumentComment.FindFirst then
            DocumentComment.Delete(true);
    end;

    local procedure SelectAdvPlanningEntriesForAdvanceDocument(var Document: Record "CDC Document")
    var
        AdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
        Currency: Record Currency;
        DCTemplate: Record "CDC Template";
        DCDataTranslation: Record "CDC Data Translation";
        PurchPayablesSetup: Record "Purchases & Payables Setup";
        PurchaseHeaderLoc: Record "Purchase Header";
        PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
        PurchAdvancePlanningEntr: Page "Purch. Advance Planning Entr.";
        OrderNo: Code[20];
        VendorNo: Code[20];
        DCInvoiceDate: Date;
        CumulatedDifferenceAmount: Decimal;
        CurrentDifferenceAmount: Decimal;
        DCAmount: Decimal;
        OriginalAdvAmount: Decimal;
        TotalDifferenceAmount: Decimal;
        LastEntryNo: Integer;
        WarningText: Text;
        AdvSourceNo: Code[20];
        NewAdvancePlanningEntryCreated: Boolean;
    begin
        Commit;

        // Filter for Advance Planning Entries
        AdvancePlanningEntry.FilterGroup(2);
        VendorNo := CopyStr(Document.GetSourceID, 1, MaxStrLen(VendorNo));
        AdvancePlanningEntry.SetRange("Source Account No.", VendorNo);

        OrderNo := CopyStr(PurchDocMgt.GetOurDocumentNo(Document), 1, MaxStrLen(OrderNo));
        if OrderNo <> '' then
            AdvancePlanningEntry.SetRange("Source No.", OrderNo);

        AdvancePlanningEntry.SetRange("Advance Invoice No.", '');
        AdvancePlanningEntry.FilterGroup(0);

        // Error if no Entries exist
        if not AdvancePlanningEntry.FindFirst then
            if CreateNewAdvancePlanningEntry(Document, VendorNo, OrderNo, true, AdvancePlanningEntry) then
                NewAdvancePlanningEntryCreated := true
            else
                if OrderNo <> '' then
                    Error(NoAdvPlanningEntriesExistWithOrderNoErr, VendorNo, OrderNo)
                else
                    Error(NoAdvPlanningEntriesExistWithoutOrderNoErr, VendorNo);

        // Prepare data
        DCInvoiceDate := PurchDocMgt.GetDocumentDate(Document);
        if PurchaseHeaderLoc.Get(PurchaseHeaderLoc."Document Type"::Order, OrderNo) then
            if PurchaseHeaderLoc."Prices Including VAT" then begin
                DCAmount := PurchDocMgt.GetAmountInclVAT(Document);
            end else begin
                DCAmount := PurchDocMgt.GetAmountExclVAT(Document);
            end;

        if NewAdvancePlanningEntryCreated then begin // Use previously created entry
            MarkedAdvancePlanningEntries := AdvancePlanningEntry;
            MarkedAdvancePlanningEntries.Mark(true);
            MarkedAdvancePlanningEntries.SetRecFilter;
        end else begin // Show selectable advances
            PurchAdvancePlanningEntr.SetTableView(AdvancePlanningEntry);
            PurchAdvancePlanningEntr.LookupMode(true);
            PurchAdvancePlanningEntr.SetParameter(Document, DCAmount, DCInvoiceDate, OrderNo, VendorNo);
            if PurchAdvancePlanningEntr.RunModal <> ACTION::LookupOK then
                Error(''); // Stop processing

            PurchAdvancePlanningEntr.GetSelectedRecords(MarkedAdvancePlanningEntries);
            if not MarkedAdvancePlanningEntries.FindSet(false) then
                Error(''); // Stop processing

            // Check no advance planning entries of multiple orders have been selected
            AdvSourceNo := MarkedAdvancePlanningEntries."Source No.";
            while MarkedAdvancePlanningEntries.Next <> 0 do
                if MarkedAdvancePlanningEntries."Source No." <> AdvSourceNo then
                    Error(MultipleOrdersSelectedErr);
        end;

        // Compare Entries with DC Document
        LastEntryNo := MarkedAdvancePlanningEntries."Entry No.";

        MarkedAdvancePlanningEntries.SetFilter("Date of Invoice", '<>%1', DCInvoiceDate);
        if MarkedAdvancePlanningEntries.FindFirst then
            WarningText := StrSubstNo(DatesDifferTxt, MarkedAdvancePlanningEntries."Date of Invoice", DCInvoiceDate);
        MarkedAdvancePlanningEntries.SetRange("Date of Invoice");

        MarkedAdvancePlanningEntries.CalcSums("Adv.Amount");
        OriginalAdvAmount := MarkedAdvancePlanningEntries."Adv.Amount";
        TotalDifferenceAmount := DCAmount - OriginalAdvAmount;
        if TotalDifferenceAmount <> 0 then
            WarningText += StrSubstNo(AmountsDifferTxt, OriginalAdvAmount, DCAmount);

        if WarningText = '' then
            exit;

        // Show Warning
        DCTemplate.Get(Document."Template No.");
        if DCTemplate."HISUpdate Adv. Plan on Register" then
            WarningText := DifferencesFoundTxt + WarningText + ContinueQst
        else
            WarningText := DifferencesFoundTxt + WarningText + ContinueWithoutUpdateQst;

        if not Confirm(WarningText) then
            Error(''); // Stop processing

        // Update Advance Planning Entries
        if PurchaseHeaderLoc."Currency Code" = '' then
            Currency.InitRoundingPrecision
        else
            Currency.Get(PurchaseHeaderLoc."Currency Code");

        MarkedAdvancePlanningEntries.FindSet(true);
        CumulatedDifferenceAmount := 0;

        PurchPayablesSetup.Get;

        DCDataTranslation.SetRange("Template No.", Document."Template No.");
        DCDataTranslation.SetRange(Type, DCDataTranslation.Type::"Header Field");
        DCDataTranslation.SetRange("Field Code", 'AMOUNTEXCLVAT');
        if DCDataTranslation.FindFirst then;

        repeat
            if not DCTemplate."HISUpdate Adv. Plan on Register" then begin
                TempAdvancePlanningEntries := MarkedAdvancePlanningEntries; // Store original advance planning entry to restore it after the inovice has been created
                if not TempAdvancePlanningEntries.Insert(false) then
                    TempAdvancePlanningEntries.Modify(false);
            end;

            if MarkedAdvancePlanningEntries."Date of Invoice" <> DCInvoiceDate then
                MarkedAdvancePlanningEntries.Validate("Date of Invoice", DCInvoiceDate);

            if MarkedAdvancePlanningEntries."Adv.Amount" <> 0 then
                if OriginalAdvAmount <> DCAmount then begin
                    // Split difference proportionally
                    if MarkedAdvancePlanningEntries."Entry No." = LastEntryNo then
                        CurrentDifferenceAmount := TotalDifferenceAmount - CumulatedDifferenceAmount
                    else begin
                        CurrentDifferenceAmount := Round(TotalDifferenceAmount * MarkedAdvancePlanningEntries."Adv.Amount" / OriginalAdvAmount, Currency."Amount Rounding Precision");
                        CumulatedDifferenceAmount += CurrentDifferenceAmount;
                    end;

                    MarkedAdvancePlanningEntries.Validate("Adv.Amount",
                      MarkedAdvancePlanningEntries."Adv.Amount" + CurrentDifferenceAmount);
                end;

            MarkedAdvancePlanningEntries.Modify(false);
        until MarkedAdvancePlanningEntries.Next = 0;
        Commit;
    end;

    local procedure SelectApplyToInvoiceNoForAdvanceCreditMemo(var Document: Record "CDC Document")
    var
        DCTEmplateField: Record "CDC Template Field";
        CaptureMgt: Codeunit "CDC Capture Management";
        InvoiceNo: Code[20];
    begin
        if CaptureMgt.GetText(Document, 0, GetApplyToInvoiceNoFieldCode, 0) <> '' then
            exit;

        DCTEmplateField.Get(Document."Template No.", DCTEmplateField.Type::Header, GetApplyToInvoiceNoFieldCode);
        Message(SelectAdvInvoiceToApplyToMsg, Document."No.");
        Commit;

        if not LookupAdvanceInvoiceNo(Document, InvoiceNo) then
            Error(''); // Stop processing

        CaptureMgt.UpdateFieldValue(Document."No.", 1, 0, DCTEmplateField, InvoiceNo, true, false);
        Commit;
    end;

    local procedure CreatePurchaseLinesFromAdvPlanningEntries(var PurchaseHeader: Record "Purchase Header"; TemplateCode: Code[20])
    var
        AdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
        DCTEmplate: Record "CDC Template";
        ManagementAdvance: Codeunit "Prepayment Mgt.";
        NextLineNoLoc: Integer;
    begin
        MarkedAdvancePlanningEntries.MarkedOnly(true);
        MarkedAdvancePlanningEntries.FindSet(false); // Always has to be filled at this moment

        PurchaseHeader.Validate(Advance, true);
        PurchaseHeader.Validate("Advance Document Type", PurchaseHeader."Advance Document Type"::AdvInvoice);
        PurchaseHeader.Validate("Adv. Source Type", PurchaseHeader."Adv. Source Type"::Purchase);
        PurchaseHeader.Validate("Adv. Source No.", MarkedAdvancePlanningEntries."Source No.");
        // START KVS001.stw
        if MarkedAdvancePlanningEntries."Job No." <> '' then begin
            PurchaseHeader.Validate("KVSPSAJob No.", MarkedAdvancePlanningEntries."Job No.");
        end;
        // STOP KVS001.stw
        PurchaseHeader.Modify(false);

        repeat
            NextLineNoLoc := NextLineNoLoc + 1000;
            ManagementAdvance.TransferAdvPlanToPurchLine(PurchaseHeader, MarkedAdvancePlanningEntries, NextLineNoLoc, true);
        until MarkedAdvancePlanningEntries.Next = 0;

        DCTEmplate.Get(TemplateCode);
        if DCTEmplate."HISUpdate Adv. Plan on Register" then // Advance Plan has been updated regardless of this setting to create the invoice correctly. If Advance Plan should not have been updated, we need to revert it at this point.
            exit;
        if not TempAdvancePlanningEntries.FindSet then
            exit;

        repeat
            AdvancePlanningEntry.Get(TempAdvancePlanningEntries."Entry No.");
            if AdvancePlanningEntry."Date of Invoice" <> TempAdvancePlanningEntries."Date of Invoice" then
                AdvancePlanningEntry.Validate("Date of Invoice", TempAdvancePlanningEntries."Date of Invoice");
            if AdvancePlanningEntry."Adv.Amount" <> TempAdvancePlanningEntries."Adv.Amount" then
                AdvancePlanningEntry.Validate("Adv.Amount", TempAdvancePlanningEntries."Adv.Amount");
            AdvancePlanningEntry.Modify(false);
        until TempAdvancePlanningEntries.Next = 0;
    end;

    local procedure CreatePurchaseLinesFromAdvInvoiceLines(var Document: Record "CDC Document"; var PurchaseHeader: Record "Purchase Header")
    var
        Currency: Record Currency;
        PurchaseLine: Record "Purchase Line";
        PurchInvHeader: Record "Purch. Inv. Header";
        VendLedgerEntry: Record "Vendor Ledger Entry";
        CaptureMgt: Codeunit "CDC Capture Management";
        PurchDocManagement: Codeunit "CDC Purch. Doc. - Management";
        PurchInvNo: Code[20];
        CumulatedDifferenceAmount: Decimal;
        CurrentDifferenceAmount: Decimal;
        DCAmount: Decimal;
        OriginalAdvAmount: Decimal;
        TotalDifferenceAmount: Decimal;
        LastLineNo: Integer;
    begin
        PurchInvNo := CopyStr(CaptureMgt.GetText(Document, 0, GetApplyToInvoiceNoFieldCode, 0), 1, MaxStrLen(PurchInvNo));
        if PurchInvNo = '' then
            Error('');

        // Create Lines based on Advance Invoice Lines
        if PurchInvHeader.Get(PurchInvNo) and (PurchInvHeader."Vendor Ledger Entry No." <> 0) then
            VendLedgerEntry.Get(PurchInvHeader."Vendor Ledger Entry No.")
        else begin
            VendLedgerEntry.SetRange("Vendor No.", PurchaseHeader."Pay-to Vendor No.");
            VendLedgerEntry.SetRange("Document Type", VendLedgerEntry."Document Type"::Invoice);
            VendLedgerEntry.SetRange("Document No.", PurchInvNo);
            VendLedgerEntry.FindFirst;
        end;

        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader.Validate(Advance, true);
        PurchaseHeader.Validate("Advance Document Type", PurchaseHeader."Advance Document Type"::"AdvCredit Memo");

        PurchaseHeader.Validate("Applies-to Doc. Type", PurchaseHeader."Applies-to Doc. Type"::Invoice);
        PurchaseHeader.Validate("Applies-to Doc. No.", VendLedgerEntry."Document No.");
        PurchaseHeader.AutoPostingAdvCreditMemo(VendLedgerEntry."Entry No.", '');

        PurchaseHeader.Validate("Adv. Source Type", PurchaseHeader."Adv. Source Type"::Purchase);
        PurchaseHeader.Validate("Adv. Source No.", VendLedgerEntry."Adv. Source No.");

        PurchaseHeader.SetHideValidationDialog(false);

        // Calculate amount difference and split proportionally towards all lines
        PurchaseHeader.CalcFields("Amount Including VAT"); // Advance Credit Memoes always use PricesInclusiveVAT
        DCAmount := PurchDocManagement.GetAmountInclVAT(Document);

        TotalDifferenceAmount := DCAmount - PurchaseHeader."Amount Including VAT";
        OriginalAdvAmount := PurchaseHeader."Amount Including VAT";
        if TotalDifferenceAmount = 0 then
            exit;

        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetFilter(Quantity, '<>%1', 0);
        if not PurchaseLine.FindLast then
            exit;
        LastLineNo := PurchaseLine."Line No.";

        PurchaseLine.FindSet(false);
        CumulatedDifferenceAmount := 0;
        repeat
            if PurchaseLine."Line No." = LastLineNo then
                CurrentDifferenceAmount := TotalDifferenceAmount - CumulatedDifferenceAmount
            else begin
                CurrentDifferenceAmount := Round(TotalDifferenceAmount * PurchaseLine."Amount Including VAT" / OriginalAdvAmount, Currency."Amount Rounding Precision");
                CumulatedDifferenceAmount += CurrentDifferenceAmount;
            end;
            PurchaseLine.Validate("Direct Unit Cost", PurchaseLine."Direct Unit Cost" + CurrentDifferenceAmount);
            PurchaseLine.Modify(false);
        until PurchaseLine.Next = 0;
    end;

    internal procedure CreateNewAdvancePlanningEntry(Document: Record "CDC Document"; VendorNo: Code[20]; OrderNo: Code[20]; ShowNewEntryRequiredMessage: Boolean; var AdvancePlanningEntry: Record "KVSADVAdvance Planning Entry"): Boolean
    var
        PurchaseHeader: Record "Purchase Header";
        LastAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
        CDCTemplate: Record "CDC Template";
        TempAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry" temporary;
        PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
        CreateNewAdvPlanEntry: Page HISCreateNewAdvPlanEntry;
        DCAmount: Decimal;
    begin
        CDCTemplate.Get(Document."Template No.");
        if not CDCTemplate."HISAllow Create Adv. Entry" then
            exit(false);

        DCAmount := PurchDocMgt.GetAmountExclVAT(Document);
        if OrderNo <> '' then
            if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, OrderNo) then
                if PurchaseHeader."Prices Including VAT" then
                    DCAmount := PurchDocMgt.GetAmountInclVAT(Document);

        CreateNewAdvPlanEntry.SetParameter(VendorNo, OrderNo, PurchDocMgt.GetDocumentDate(Document), DCAmount, CopyStr(PurchDocMgt.GetPostingDescription(Document), 1, MaxStrLen(AdvancePlanningEntry.Description)), ShowNewEntryRequiredMessage);
        Commit;
        if not (CreateNewAdvPlanEntry.RunModal in [ACTION::OK, ACTION::Yes, ACTION::LookupOK]) then
            exit(false);

        CreateNewAdvPlanEntry.GetRecord(TempAdvancePlanningEntry);

        if TempAdvancePlanningEntry."Source No." = '' then
            exit(false);

        LastAdvancePlanningEntry.LockTable;
        if LastAdvancePlanningEntry.FindLast then;

        AdvancePlanningEntry.Init;
        AdvancePlanningEntry."Entry No." := LastAdvancePlanningEntry."Entry No." + 1;
        AdvancePlanningEntry.Validate("Source Type", TempAdvancePlanningEntry."Source Type");
        AdvancePlanningEntry.Validate("Source No.", TempAdvancePlanningEntries."Source No.");
        AdvancePlanningEntry.Insert(true);

        AdvancePlanningEntry.Validate("Planing Type", AdvancePlanningEntry."Planing Type"::Advance);
        AdvancePlanningEntry.Validate("Date of Invoice", TempAdvancePlanningEntry."Date of Invoice");

        AdvancePlanningEntry.Validate("Adv.Amount", TempAdvancePlanningEntry."Adv.Amount");

        AdvancePlanningEntry.Description := TempAdvancePlanningEntry.Description;
        AdvancePlanningEntry."Description 2" := TempAdvancePlanningEntry."Description 2";

        AdvancePlanningEntry.FromAdvancePlanningEntryToAdvancePlanningEntry(TempAdvancePlanningEntry, true);

        AdvancePlanningEntry.Modify(true);
        Commit;

        exit(true);
    end;

    local procedure _Subscriber()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 6085706, 'OnBeforeShowAfterRegister', '', false, false)]
    local procedure ShowAdvanceDocInsteadRegularOnePurchRegisterOnBeforeShowAfterRegister(var Document: Record "CDC Document"; var Handled: Boolean)
    var
        PurchCrMemoHeader: Record "Purch. Cr. Memo Hdr.";
        PurchHeader: Record "Purchase Header";
        PurchInvHeader: Record "Purch. Inv. Header";
    begin
        if not GetDocumentIsAdvanceDocument(Document) then
            exit;

        if PurchHeader.Get(Document."Created Doc. Subtype", Document."Created Doc. No.") then begin
            if not PurchHeader.Advance then
                exit;
            if PurchHeader."Document Type" = PurchHeader."Document Type"::"Credit Memo" then
                // START KVS001.stw
                // PAGE.RUNMODAL(PAGE::"Purch.Advance Credit Memo",PurchHeader)
                PAGE.RunModal(PAGE::"CDC Purch. Cr. Memo With Image", PurchHeader)
            // STOP KVS001.stw
            else
                // START KVS001.stw
                // PAGE.RUNMODAL(PAGE::"Purch.Advance Invoice",PurchHeader);
                PAGE.RunModal(PAGE::"CDC Purch. Invoice With Image", PurchHeader);
            // STOP KVS001.stw

            Handled := true;
        end else
            if PurchHeader."Document Type" = PurchHeader."Document Type"::"Credit Memo" then begin
                PurchCrMemoHeader.SetRange("Pre-Assigned No.", Document."Created Doc. No.");
                PurchCrMemoHeader.SetRange(Advance, true);
                if PurchCrMemoHeader.FindFirst then begin
                    PAGE.RunModal(PAGE::"Posted Purchase Adv.Cr.Memo", PurchCrMemoHeader);
                    Handled := true;
                end;
            end else begin
                PurchInvHeader.SetRange("Pre-Assigned No.", Document."Created Doc. No.");
                PurchInvHeader.SetRange(Advance, true);
                if PurchInvHeader.FindFirst then begin
                    PAGE.RunModal(PAGE::"Posted Purchase Adv. Invoice", PurchInvHeader);
                    Handled := true;
                end;
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 6085703, 'OnBeforeCalculateDueDate', '', false, false)]
    local procedure AutoFillAdvanceDocTypePurchFullCaptureOnBeforeCalculateDueDate(var Document: Record "CDC Document"; var Handled: Boolean)
    var
        "Field": Record "CDC Template Field";
        CaptureMgt: Codeunit "CDC Capture Management";
    begin
        if not Field.Get(Document."Template No.", Field.Type::Header, GetAdvanceDocTypeFieldCode) then
            exit;

        if CaptureMgt.GetText(Document, Field.Type::Header, Field.Code, 0) = '' then
            FillAdvanceDocTypeByDefault(Document, Field);
    end;

    [EventSubscriber(ObjectType::Codeunit, 6085709, 'OnBeforeAutoMatchEnabled', '', false, false)]
    local procedure SupressAutoMatchForAdvanceDocumentsPurchDocMgtOnBeforeAutoMatchEnabled(var Document: Record "CDC Document"; var Result: Boolean; var IsHandled: Boolean)
    begin
        if not GetDocumentIsAdvanceDocument(Document) then
            exit;

        IsHandled := true;
        Result := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. - Validation", 'OnBeforeValidateAmtAccounts', '', false, false)]
    local procedure SupressAccountCheckForAdvanceDocumentsPurchDocValidateOnBeforeValidateAmtAccounts(var Document: Record "CDC Document"; Template: Record "CDC Template"; var IsValid: Boolean; var IsHandled: Boolean)
    begin
        if not GetDocumentIsAdvanceDocument(Document) then
            exit;

        // Supress Account check
        IsHandled := true;
        IsValid := true;

        // Delete unwanted comments
        DeleteDCCommentByText(Document."No.", NoLinesFoundTxt);
    end;

    [EventSubscriber(ObjectType::Page, 6085702, 'OnOpenPageEvent', '', false, false)]
    local procedure ForbidOrderMatchForAdvanceDocumentsPurchShowMatchOnBeforeOpenPurchInvoiceMatch(var Rec: Record "CDC Document")
    begin
        if not GetDocumentIsAdvanceDocument(Rec) then
            exit;

        Error(NoOrderMatchAllowedErr);
    end;

    [EventSubscriber(ObjectType::Page, 6085704, 'OnOpenPageEvent', '', false, false)]
    local procedure ForbidOrderMatchForAdvanceDocumentsPurchShowMatchOnBeforeOpenPurchCrMemoMatch(var Rec: Record "CDC Document")
    begin
        if not GetDocumentIsAdvanceDocument(Rec) then
            exit;

        Error(NoOrderMatchAllowedErr);
    end;

    [EventSubscriber(ObjectType::Codeunit, 6085575, 'OnBeforeRunLineCaptureCodeunit', '', false, false)]
    local procedure SupressLineCapturingForAdvanceDocumentsCaptureEngineOnBeforeRunLineCaptureCodeunit(var Document: Record "CDC Document"; var Handled: Boolean)
    var
        DocCategory: Record "CDC Document Category";
    begin
        if not DocCategory.Get(Document."Document Category Code") then
            exit;
        if DocCategory."Destination Header Table No." <> DATABASE::"Purchase Header" then
            exit;
        if not GetDocumentIsAdvanceDocument(Document) then
            exit;
        Handled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, 6085706, 'OnBeforeRegisterDocument', '', false, false)]
    local procedure SelectAdvPlanningEntriesOrApplyToInvoiceNoPurchRegisterOnBeforeRegisterDocument(var Document: Record "CDC Document")
    var
        FieldRule: Record "CDC Template Field Rule";
        PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
    begin
        Clear(MarkedAdvancePlanningEntries);
        TempAdvancePlanningEntries.Reset;
        TempAdvancePlanningEntries.DeleteAll(false);

        if not GetDocumentIsAdvanceDocument(Document) then
            exit;

        if PurchDocMgt.GetIsInvoice(Document) then
            SelectAdvPlanningEntriesForAdvanceDocument(Document)
        else
            SelectApplyToInvoiceNoForAdvanceCreditMemo(Document);
    end;

    [EventSubscriber(ObjectType::Codeunit, 6085706, 'OnBeforeCreateWithoutMatchCreateLinesByHeaderAmounts2', '', false, false)]
    local procedure CreatePurchaseLinesForAdvanceDocumentPurchRegisterOnBeforeCreateWithoutMatchCreateLinesByHeaderAmounts(var Document: Record "CDC Document"; var PurchaseHeader: Record "Purchase Header"; PurchaserCode: Code[20]; var IsHandled: Boolean)
    var
        FieldRule: Record "CDC Template Field Rule";
    begin
        if not GetDocumentIsAdvanceDocument(Document) then
            exit;

        if PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::"Credit Memo" then
            CreatePurchaseLinesFromAdvPlanningEntries(PurchaseHeader, Document."Template No.")
        else
            CreatePurchaseLinesFromAdvInvoiceLines(Document, PurchaseHeader);

        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, 6085706, 'OnBeforePurchHeaderInsert', '', false, false)]
    local procedure SetAdvanceFieldsOnBeforePurchHeaderInsert(Document: Record "CDC Document"; var PurchHeader: Record "Purchase Header")
    begin
        if not GetDocumentIsAdvanceDocument(Document) then
            exit;

        PurchHeader.Validate(Advance, true);
        if PurchHeader."Document Type" = PurchHeader."Document Type"::Invoice then begin
            PurchHeader.Validate("Advance Document Type", PurchHeader."Advance Document Type"::AdvInvoice);
        end else begin
            PurchHeader.Validate("Advance Document Type", PurchHeader."Advance Document Type"::"AdvCredit Memo");
        end;
    end;
    */
}
