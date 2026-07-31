// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-05  AnMa    200178847   Correction Bundle Print field "Item No."
// 2026-02-18  AnMa    200179919   Change Caption "VAT Registration No."
// 2026-07-23  AnMa    200191336   Proforma Rechnung vs Gebuchte Rechnung HEE

codeunit 50147 HISSalesProformaInvEventSub
{
    // MasterDoc Sales Proforma Invoice Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;

    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesProformainvoice, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Sales Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    var
        JobSetup: Record "Jobs Setup";
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        MasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID"), 0, 2));

        // Start HIS Ticket#200191336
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
        // Stop HIS Ticket#200191336

        if not JobSetup.Get() then
            exit;

        if HISMasterDocSingleInstMgt.GetPrintCustomCaption() then
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_Doc_CaptionToken(), JobSetup."HISSales Proforma Inv. Caption");
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesProformainvoice, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Sales Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Lines

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesProformainvoice, OnBeforeCheckForPageAndBlockBreak, '', false, false)]
    local procedure OnBeforeCheckForPageAndBlockBreak(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentHeader: Record "Sales Header"; var DocumentLine: Record "Sales Line"; var skipLine: Boolean; var isHandled: Boolean; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Hide not invoiced/shipped positions depending on the selected quantity type
        if HISMasterDocSingleInstMgt.GetPrintInvoicedPositionsOnly() then begin
            if DocumentLine.Type in [DocumentLine.Type::Item, DocumentLine.Type::"G/L Account", DocumentLine.Type::"Fixed Asset"] then
                if not HasLineAmount(DocumentLine, HISMasterDocSingleInstMgt.GetQuantityType()) then //  DocumentLine."Line Amount" = 0 then
                    skipLine := true;
            if DocumentLine.Type in [DocumentLine.Type::KVSKBABundle, DocumentLine.Type::KVSKBASubtotal] then
                if not BundleSubtotalHasLineAmount(DocumentLine, HISMasterDocSingleInstMgt.GetQuantityType()) then
                    skipLine := true;
            if DocumentLine.Type in [DocumentLine.Type::KVSKBAEndSubtotalBundle] then
                if not TotalHasLineAmount(DocumentLine, HISMasterDocSingleInstMgt.GetQuantityType()) then
                    skipLine := true;
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesProformainvoice, OnBeforeAddDocumentLine, '', false, false)]
    local procedure OnBeforeAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Header"; var DocumentLine: Record "Sales Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        MasterDoc.AddCustomFieldValue('HISHideBundleComponent', Format(HideBundleComponent(DocumentLine), 0, 2));

        case CompanyInformation.HISMasterDocLayoutVariant of
            CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                DocumentLineBuffer."Description 2" := '';
        end; //case
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesProformainvoice, OnAfterAddDocumentLine, '', false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Header"; var DocumentLine: Record "Sales Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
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

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesProformainvoice, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAKFWSalesProfInvoiceCust, KVSPSAOnBeforeAddEfficiencyPeriodText, '', false, false)]
    local procedure KVSPSAOnBeforeAddEfficiencyPeriodText(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentHeader: Record "Sales Header"; var MasterDoc: Codeunit KVSKBAMasterDoc; var IsHandled: Boolean)
    begin
        // Prevent Printing EfficiencyDate in Footer
        IsHandled := true;
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Sales Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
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
                (CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Intralogistics) then
            if HISMasterDocReportMgt.AddIndividualInformation(MasterDoc, TempDocHeaderBuffer, DocHeader."KVSPSAJob No.") then
                // Add Spacer, if individual fields are found
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                    '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Retrieve Contact Person Info
        MasterDoc.GetSalesPurchasePersonInformation(DocHeader.KVSKBAPrintSalesperson, DocHeader."Salesperson Code", DocHeader.KVSKBASalespersonCode2,
                                     DocHeader."Assigned User ID", SalesPurchPerson_NameLoc, SalesPurchPerson2_NameLoc,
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

    local procedure BundleSubtotalHasLineAmount(DocumentLine: Record "Sales Line"; QuantityType: Option): Boolean
    var
        SalesLine: Record "Sales Line";
    begin
        // Check Bundle/Subtotal header line for amounts/qty to consider
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", DocumentLine."Document Type");
        SalesLine.SetRange("Document No.", DocumentLine."Document No.");
        SalesLine.SetFilter("Line No.", '>%1', DocumentLine."Line No.");
        if SalesLine.FindSet(false) then
            repeat
                if SalesLine.KVSKBAIndentation <= DocumentLine.KVSKBAIndentation then
                    // no more lines found in substructure
                    exit(false);
                if HasLineAmount(SalesLine, QuantityType) then // SalesLine."Line Amount" <> 0 then
                    exit(true);
            until SalesLine.Next() = 0;
        exit(false);
    end;

    local procedure TotalHasLineAmount(DocumentLine: Record "Sales Line"; QuantityType: Option): Boolean
    var
        SalesLine: Record "Sales Line";
    begin
        // Check total line for amounts/qty to consider (backwards)
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", DocumentLine."Document Type");
        SalesLine.SetRange("Document No.", DocumentLine."Document No.");
        SalesLine.SetFilter("Line No.", '<%1', DocumentLine."Line No.");
        if SalesLine.FindLast() then
            repeat
                if SalesLine.KVSKBAIndentation <= DocumentLine.KVSKBAIndentation then
                    // no more lines found in substructure
                    exit(false);
                if HasLineAmount(SalesLine, QuantityType) then // SalesLine."Line Amount" <> 0 then
                    exit(true);
            until SalesLine.Next(-1) = 0;
        exit(false);
    end;

    local procedure HasLineAmount(DocumentLine: Record "Sales Line"; QuantityType: Option): Boolean
    begin
        // Check line for amount/qty to consider
        if DocumentLine."Line Amount" <> 0 then
            case QuantityType of
                0: // Standard
                    if DocumentLine.Quantity <> 0 then
                        exit(true);
                1: // Qty to invoice
                    if DocumentLine."Qty. to Invoice" <> 0 then
                        exit(true);
                2: // Qty to ship
                    if DocumentLine."Qty. to Ship" <> 0 then
                        exit(true);
            end;
        exit(false);
    end;

    local procedure HideBundleComponent(DocumentLine: Record "Sales Line"): Boolean
    var
        SalesLine: Record "Sales Line";
    begin
        if not HISMasterDocSingleInstMgt.GetHideBundleComponents() then
            exit;

        SalesLine.Copy(DocumentLine);
        repeat
            if SalesLine.Type = SalesLine.Type::KVSKBABundle then
                exit(true)
            else
                if SalesLine.Type in [SalesLine.Type::KVSKBAEndSubtotalBundle, SalesLine.Type::KVSKBASubtotal] then
                    exit(false);
        until SalesLine.Next(-1) = 0;
    end;
}