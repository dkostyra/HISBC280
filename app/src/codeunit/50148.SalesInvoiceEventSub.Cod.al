// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-18  AnMa    200179919   Change Caption "VAT Registration No."
// 2026-03-05  AnMa    200178847   Correction Bundle Print field "Item No."
codeunit 50148 HISSalesInvoiceEventSub
{
    // MasterDoc Sales Invoice Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;


    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Sales Invoice Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        MasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID"), 0, 2));

        // Add AZ-List captions
        if HISMasterDocSingleInstMgt.GetShowAdvance() then begin
            MasterDoc.AddCustomFieldValue('HISAdvPaymentServicesCaption', HISMasterDocReportMgt.GetAdvPaymentServicesCaption());
            MasterDoc.AddCustomFieldValue('HISAdvPaymentsCaption', HISMasterDocReportMgt.GetAdvPaymentsCaption());
            MasterDoc.AddCustomFieldValue('HISAdvPaymentPostingDateCaption', HISMasterDocReportMgt.GetAdvPaymentDateCaption());
            MasterDoc.AddCustomFieldValue('HISAdvPaymentDocumentNoCaption', HISMasterDocReportMgt.GetAdvPaymentDocumentNoCaption());
            MasterDoc.AddCustomFieldValue('HISAdvPaymentNetAmountCaption', HISMasterDocReportMgt.GetAdvPaymentNetAmountCaption());
            MasterDoc.AddCustomFieldValue('HISAdvPaymentVATAmountCaption', HISMasterDocReportMgt.GetAdvPaymentVATAmountCaption());
            MasterDoc.AddCustomFieldValue('HISAdvPaymentGrossAmountCaption', HISMasterDocReportMgt.GetAdvPaymentGrossAmountCaption());
            MasterDoc.AddCustomFieldValue('HISAdvPaymentDateCaption', HISMasterDocReportMgt.GetAdvPaymentDateCaption());
        end;

        // Use alternative doc caption, if provided
        if HISMasterDocSingleInstMgt.GetAlternativeDocCaption() <> '' then
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_Doc_CaptionToken(), HISMasterDocSingleInstMgt.GetAlternativeDocCaption());
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Sales Invoice Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Lines

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnBeforeCheckForPageAndBlockBreak, '', false, false)]
    local procedure OnBeforeCheckForPageAndBlockBreak(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentHeader: Record "Sales Invoice Header"; var DocumentLine: Record "Sales Invoice Line"; var skipLine: Boolean; var isHandled: Boolean; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Hide not invoiced positions
        if HISMasterDocSingleInstMgt.GetPrintInvoicedPositionsOnly() then begin
            // if DocumentLine.Type in [DocumentLine.Type::Item, DocumentLine.Type::"G/L Account", DocumentLine.Type::"Fixed Asset"] then
            //     if DocumentLine."Line Amount" = 0 then
            //         skipLine := true;
            if DocumentLine.Type in [DocumentLine.Type::KVSKBABundle, DocumentLine.Type::KVSKBASubtotal] then
                if not BundleSubtotalHasLineAmount(DocumentLine) then
                    skipLine := true;
            if DocumentLine.Type in [DocumentLine.Type::KVSKBAEndSubtotalBundle] then begin
                DocumentLine.CalcFields(KVSKBASubtotal);
                if DocumentLine.KVSKBASubtotal = 0 then
                    skipLine := true;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnBeforeAddDocumentLine, '', false, false)]
    local procedure OnBeforeAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Invoice Header"; var DocumentLine: Record "Sales Invoice Line" temporary; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        MasterDoc.AddCustomFieldValue('HISHideBundleComponent', Format(HideBundleComponent(DocumentLine), 0, 2));

        case CompanyInformation.HISMasterDocLayoutVariant of
            CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                DocumentLineBuffer."Description 2" := '';
        end; //case
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnAfterAddDocumentLine, '', false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Invoice Header"; var DocumentLine: Record "Sales Invoice Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        if HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID") then
            // Start HIS Ticket#200178847
            if not HideBundleComponent(DocumentLine) then begin
                // Stop HIS Ticket#200178847
                HISMasterDocReportMgt.AddItemNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."No.");
                HISMasterDocReportMgt.AddDiscountLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."Line Discount %");
            end;
    end;

    // Document Footer

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnPostDataItemDocFooterText, '', false, false)]
    local procedure OnPostDataItemDocFooterText(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Invoice Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Add Prepayments List
        if HISMasterDocSingleInstMgt.GetShowAdvance() and
            (DocumentHeader."KVSADVAdvance Document Type" = DocumentHeader."KVSADVAdvance Document Type"::AdvInvoice)
        then
            AddAdvPaymentsList(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnBeforeAddPaymentTerms, '', false, false)]
    local procedure OnBeforeAddPaymentTerms(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var PaymentTerms: Record "Payment Terms"; var isHandled: Boolean; var DocumentHeader: Record "Sales Invoice Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Prevent printing std payment terms for invoice
        isHandled := true;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        i: Integer;
        NoOfBlocks: Integer;
    begin
        // Add Text from HIS Textcode to invoice
        SalesReceivablesSetup.GetRecordOnce();
        if SalesReceivablesSetup."HISText Code for Sales Invoice" <> '' then begin
            NoOfBlocks := HISMasterDocReportMgt.FindExtTextBlocks(DocumentHeaderBuffer, SalesReceivablesSetup."HISText Code for Sales Invoice");
            i := 1;
            while (i <= NoOfBlocks) do begin
                HISMasterDocReportMgt.AddHISFooterLine(MasterDoc, DocumentHeaderBuffer, HISMasterDocReportMgt.GetExtTextBlockLine(i));
                i += 1;
            end;
        end;

        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnPreDataItemVATSpec, '', false, false)]
#pragma warning disable AL0432
    local procedure OnPreDataItemVATSpec(var KVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentHeader: Record "Sales Invoice Header"; var TempVATAmountLine: Record "VAT Amount Line" temporary; var SkipVATSpecVerification: Boolean; var IsHandled: Boolean; var KVSKBAMasterDoc: Codeunit KVSKBAMasterDoc);
#pragma warning restore AL0432
    var
        PaymentTerms: Record "Payment Terms";
        TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary;
        AdvTotal: Decimal;
        AdvTotalInclVAT: Decimal;
        IsHandled2: Boolean;
    begin
        // Calc Total for Payment Terms
        DocumentHeader.CalcFields("KVSADVPrint Closing Invoice");
        if DocumentHeader."KVSADVPrint Closing Invoice" then
            if HISMasterDocSingleInstMgt.GetShowAdvance() then
                if CollectAdvCustLedgerEntriesClosingInv(TempCustLedgerEntry, DocumentHeader, AdvTotal, AdvTotalInclVAT) then
                    KVSKBADocumentHeaderBuffer."Total incl.VAT" -= AdvTotalInclVAT;

        // print modified Payment Terms
        HISMasterDocReportMgt.AddPaymentTermsExtended(KVSKBADocumentHeaderBuffer, PaymentTerms, IsHandled2, DocumentHeader."Payment Terms Code", DocumentHeader."Language Code", DocumentHeader."Due Date", DocumentHeader."Pmt. Discount Date", KVSKBAMasterDoc);

        //SkipVATSpecVerification := true; // uncomment to force VAT Spec
        if DocumentHeader."KVSADVPrint Closing Invoice" then
            if HISMasterDocSingleInstMgt.GetShowAdvance() then
                UpdateVATSpec(TempCustLedgerEntry, DocumentHeader, TempVATAmountLine);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAKFWSalesInvoiceCust, KVSPSAOnBeforeAddEfficiencyPeriodText, '', false, false)]
    local procedure KVSPSAOnBeforeAddEfficiencyPeriodText(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentHeader: Record "Sales Invoice Header"; var MasterDoc: Codeunit KVSKBAMasterDoc; var IsHandled: Boolean)
    begin
        // Prevent Printing EfficiencyDate in Footer
        IsHandled := true;
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Sales Invoice Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        TempDocHdgBuffer: Record KVSKBADocumentHeadingBuffer temporary;
        SalesPurchPerson2_FaxNoLoc: Text[30];
        SalesPurchPerson2_PhoneNoLoc: Text[30];
        SalesPurchPerson2_NameLoc: Text[50];
        SalesPurchPerson_NameLoc: Text[50];
        SalesPurchPerson2_EmailLoc: Text[80];
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            TempDocHeaderBuffer."Doc No. Caption", TempDocHdgBuffer.FormatBoldWhiteSmoke(),
            DocHeader."No.", TempDocHdgBuffer.FormatBoldWhiteSmoke(), '', '', '', '', '', '');

        if DocHeader."KVSPSAJob No." <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                CopyStr(DocHeader.FieldCaption("KVSPSAJob No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
                DocHeader."KVSPSAJob No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
          TempDocHeaderBuffer.GetCustomerCaption(), TempDocHdgBuffer.FormatDefault(),
          DocHeader."Bill-to Customer No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."External Document No." <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetYourOrderCaption(), TempDocHdgBuffer.FormatDefault(),
              DocHeader."External Document No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."Your Reference" <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              CopyStr(DocHeader.FieldCaption(DocHeader."Your Reference"), 1, 100), TempDocHdgBuffer.FormatDefault(),
              DocHeader."Your Reference", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."VAT Registration No." <> '' then
            // Start HIS Ticket#200179919  
            if (CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Intralogistics) then
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        CopyStr(HISMasterDocReportMgt.GetVATRegistrationNoCaption(), 1, 100), TempDocHdgBuffer.FormatDefault(),
                        DocHeader."VAT Registration No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '')
            else
                // Stop HIS Ticket#200179919 
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                    CopyStr(DocHeader.FieldCaption(DocHeader."VAT Registration No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
                    DocHeader."VAT Registration No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Spacer
        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Add individual Job Info Fields
        if HISMasterDocReportMgt.ShowJobIndividualInformation(CompanyInformation) or
            (CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Intralogistics)
        then
            if HISMasterDocReportMgt.AddIndividualInformation(MasterDoc, TempDocHeaderBuffer, DocHeader."KVSPSAJob No.") then
                // Add Spacer, if individual fields are found
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                    '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Retrieve Contact Person Info
        MasterDoc.GetSalesPurchasePersonInformation(DocHeader.KVSKBAPrintSalesperson, DocHeader."Salesperson Code", DocHeader.KVSKBASalespersonCode2,
                                     DocHeader.KVSKBAAssignedUserID, SalesPurchPerson_NameLoc, SalesPurchPerson2_NameLoc,
                                     SalesPurchPerson2_PhoneNoLoc, SalesPurchPerson2_FaxNoLoc, SalesPurchPerson2_EmailLoc, HISMasterDocReportMgt.GetReportIDAsText(TempDocHeaderBuffer));

        if SalesPurchPerson_NameLoc <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetSalesPersonCaption(), TempDocHdgBuffer.FormatDefault(),
              SalesPurchPerson_NameLoc, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if SalesPurchPerson2_NameLoc <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              HISMasterDocReportMgt.GetContactPersonCaption(), TempDocHdgBuffer.FormatDefault(),
              SalesPurchPerson2_NameLoc, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if SalesPurchPerson2_PhoneNoLoc <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetPhoneNoCaption(), TempDocHdgBuffer.FormatDefault(),
              SalesPurchPerson2_PhoneNoLoc, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // if SalesPurchPerson2_FaxNoLoc <> '' then
        //     MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
        //       TempDocHeaderBuffer.GetFaxNoCaption(), TempDocHdgBuffer.FormatDefault(),
        //       SalesPurchPerson2_FaxNoLoc, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if SalesPurchPerson2_EmailLoc <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetEmailCaption(), TempDocHdgBuffer.FormatDefault(),
              SalesPurchPerson2_EmailLoc, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if TempDocHeaderBuffer.HISGetHomePage() <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                TempDocHeaderBuffer.GetHomePageCaption(), TempDocHdgBuffer.FormatDefault(),
                TempDocHeaderBuffer.HISGetHomePage(),
                TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        HISMasterDocReportMgt.AddEfficiencyDateText(MasterDoc, TempDocHeaderBuffer, DocHeader."Language Code", DocHeader."KVSPSAEfficiency Period");
    end;

    local procedure BundleSubtotalHasLineAmount(DocumentLine: Record "Sales Invoice Line"): Boolean
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("Document No.", DocumentLine."Document No.");
        SalesInvoiceLine.SetFilter("Line No.", '>%1', DocumentLine."Line No.");
        if SalesInvoiceLine.FindSet(false) then
            repeat
                if SalesInvoiceLine.KVSKBAIndentation <= DocumentLine.KVSKBAIndentation then
                    // no more lines found in substructure
                    exit(false);
                if SalesInvoiceLine."Line Amount" <> 0 then
                    exit(true);
            until SalesInvoiceLine.Next() = 0;
        exit(false);
    end;

    local procedure AddAdvPaymentsList(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentHeader: Record "Sales Invoice Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary;
        AdvTotal: Decimal;
        AdvTotalInclVAT: Decimal;
    begin
        // Add Prepayments List
        if CollectAdvCustLedgerEntries(TempCustLedgerEntry, DocumentHeader, AdvTotal, AdvTotalInclVAT) then
            if TempCustLedgerEntry.FindSet(false) then
                repeat
                    TempCustLedgerEntry.CalcFields(Amount, "KVSADVNet Amount");
                    HISMasterDocReportMgt.AddHISAdvPaymentLine(MasterDoc, DocumentHeaderBuffer,
                        HISMasterDocReportMgt.FormatAmount(AdvTotal, DocumentHeader."Currency Code"),
                        HISMasterDocReportMgt.FormatAmount(AdvTotalInclVAT, DocumentHeader."Currency Code"),
                        Format(TempCustLedgerEntry."Posting Date"),
                        TempCustLedgerEntry."Document No.",
                        HISMasterDocReportMgt.FormatAmount(TempCustLedgerEntry."KVSADVNet Amount", DocumentHeader."Currency Code"),
                        HISMasterDocReportMgt.FormatAmount(TempCustLedgerEntry.Amount - TempCustLedgerEntry."KVSADVNet Amount", DocumentHeader."Currency Code"),
                        HISMasterDocReportMgt.FormatAmount(TempCustLedgerEntry.Amount, DocumentHeader."Currency Code"),
                        Format(TempCustLedgerEntry."Closed at Date"));
                until TempCustLedgerEntry.Next() = 0;
    end;

    local procedure CollectAdvCustLedgerEntries(var TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary; DocumentHeader: Record "Sales Invoice Header"; var AdvTotal: Decimal; var AdvTotalInclVAT: Decimal): Boolean
    var
        Job: Record Job;
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        // Collect prepayment entries
        TempCustLedgerEntry.DeleteAll(false);
        Clear(TempCustLedgerEntry);
        if Job.Get(DocumentHeader."KVSPSAJob No.") then begin
            CustLedgerEntry.Reset();
            CustLedgerEntry.SetCurrentKey("Customer No.", "KVSADVAdvance Document Type", KVSADVAdvance, "KVSPSAJob No.", "Posting Date");
            CustLedgerEntry.SetRange("Customer No.", DocumentHeader."Bill-to Customer No.");
            CustLedgerEntry.SetRange(KVSADVAdvance, true);
            CustLedgerEntry.SetRange("KVSPSAJob No.", Job."No.");
            CustLedgerEntry.SetFilter("KVSADVAdvance Document Type", '%1|%2', CustLedgerEntry."KVSADVAdvance Document Type"::AdvInvoice, CustLedgerEntry."KVSADVAdvance Document Type"::"AdvCredit Memo");
            CustLedgerEntry.SetFilter("Posting Date", '..%1', DocumentHeader."Posting Date");

            if CustLedgerEntry.Find('-') then
                repeat
                    CustLedgerEntry.CalcFields(Amount, "KVSADVNet Amount");
                    TempCustLedgerEntry := CustLedgerEntry;
                    TempCustLedgerEntry.Insert();
                    AdvTotalInclVAT += CustLedgerEntry.Amount;
                    AdvTotal += CustLedgerEntry."KVSADVNet Amount";
                until CustLedgerEntry.Next() = 0;
        end;
        exit(not TempCustLedgerEntry.IsEmpty());
    end;

    local procedure CollectAdvCustLedgerEntriesClosingInv(var TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary; DocumentHeader: Record "Sales Invoice Header"; var AdvTotal: Decimal; var AdvTotalInclVAT: Decimal): Boolean
    var
        Job: Record Job;
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        // Collect prepayment entries
        TempCustLedgerEntry.DeleteAll(false);
        Clear(TempCustLedgerEntry);
        if Job.Get(DocumentHeader."KVSPSAJob No.") then begin
            CustLedgerEntry.Reset();
            CustLedgerEntry.SetCurrentKey("Customer No.", "KVSADVAdvance Document Type", KVSADVAdvance, "KVSPSAJob No.", "Posting Date");
            CustLedgerEntry.SetRange("Customer No.", DocumentHeader."Bill-to Customer No.");
            CustLedgerEntry.SetRange("KVSADVAdvance Document Type", CustLedgerEntry."KVSADVAdvance Document Type"::"AdvClos. Credit Memo");
            CustLedgerEntry.SetRange("KVSPSAJob No.", Job."No.");
            CustLedgerEntry.SetFilter("Posting Date", '..%1', DocumentHeader."Posting Date");

            if CustLedgerEntry.Find('-') then
                repeat
                    CustLedgerEntry.CalcFields(Amount, "KVSADVNet Amount");
                    TempCustLedgerEntry := CustLedgerEntry;
                    TempCustLedgerEntry.Insert();
                    AdvTotalInclVAT -= CustLedgerEntry.Amount;
                    AdvTotal -= CustLedgerEntry."KVSADVNet Amount";
                until CustLedgerEntry.Next() = 0;
        end;
        exit(not TempCustLedgerEntry.IsEmpty());
    end;

    local procedure HideBundleComponent(DocumentLine: Record "Sales Invoice Line"): Boolean
    var
        SalesInvLine: Record "Sales Invoice Line";
    begin
        if not HISMasterDocSingleInstMgt.GetHideBundleComponents() then
            exit;

        SalesInvLine.Copy(DocumentLine);
        repeat
            if SalesInvLine.Type = SalesInvLine.Type::KVSKBABundle then
                exit(true)
            else
                if SalesInvLine.Type in [SalesInvLine.Type::KVSKBAEndSubtotalBundle, SalesInvLine.Type::KVSKBASubtotal] then
                    exit(false);
        until SalesInvLine.Next(-1) = 0;
    end;

#pragma warning disable AL0432
    local procedure UpdateVATSpec(var TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary; var DocumentHeader: Record "Sales Invoice Header"; var TempVATAmountLine: Record "VAT Amount Line" temporary)
#pragma warning restore AL0432
    var
        TempSalesCrMemoHeader: Record "Sales Cr.Memo Header" temporary;
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        // Add Prepayments VAT Lines to VAT Spec

        DocumentHeader.CalcFields("KVSADVPrint Closing Invoice");
        if not DocumentHeader."KVSADVPrint Closing Invoice" then
            exit;

        if TempCustLedgerEntry.FindSet(false) then begin
            // Collect CrMemos
            repeat
                case TempCustLedgerEntry."Document Type" of
                    TempCustLedgerEntry."Document Type"::"Credit Memo":
                        if not TempSalesCrMemoHeader.Get(TempCustLedgerEntry."Document No.") then begin
                            TempSalesCrMemoHeader."No." := TempCustLedgerEntry."Document No.";
                            TempSalesCrMemoHeader.Insert(false);
                        end;
                end;
            until TempCustLedgerEntry.Next() = 0;

            // Search for corresponding cr. memo lines and add to VAT Spec
            TempSalesCrMemoHeader.Reset();
            if TempSalesCrMemoHeader.FindSet(false) then
                repeat
                    SalesCrMemoLine.Reset();
                    SalesCrMemoLine.SetRange("Document No.", TempSalesCrMemoHeader."No.");
                    if SalesCrMemoLine.Findset(false) then
                        repeat
                            if SalesCrMemoLine."VAT Identifier" <> '' then begin
                                TempVATAmountLine.Init();
                                TempVATAmountLine."VAT Identifier" := SalesCrMemoLine."VAT Identifier";
                                TempVATAmountLine."VAT Calculation Type" := SalesCrMemoLine."VAT Calculation Type";
                                TempVATAmountLine."Tax Group Code" := SalesCrMemoLine."Tax Group Code";
                                TempVATAmountLine."VAT %" := SalesCrMemoLine."VAT %";
                                TempVATAmountLine."VAT Base" := -SalesCrMemoLine.Amount;
                                TempVATAmountLine."Amount Including VAT" := -SalesCrMemoLine."Amount Including VAT";
                                TempVATAmountLine."Line Amount" := -SalesCrMemoLine.Amount;   // "Line Amount" LineAmount ist in der Gutschrift mit VAT !!!
                                TempVATAmountLine."Inv. Disc. Base Amount" := 0;   // Rechnungsrabattgrundlage nicht berücksichtigen
                                TempVATAmountLine."Invoice Discount Amount" := -SalesCrMemoLine."Inv. Discount Amount";
                                TempVATAmountLine."VAT Clause Code" := SalesCrMemoLine."VAT Clause Code";
                                TempVATAmountLine.InsertLine();
                            end;
                        until SalesCrMemoLine.Next() = 0;
                until TempSalesCrMemoHeader.Next() = 0;
        end;
    end;
}