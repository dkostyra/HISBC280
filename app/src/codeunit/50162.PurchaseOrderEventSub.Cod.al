// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-25  AnMa    200179237   Insert Text Line "Blanked Order No."
// 2026-02-23  AnMa    200189021   Anpassung EB-Kopf    
// 2026-07-02  AnMa    200189371   Übernahme Kundenreferenz in EB-Kopf 

codeunit 50162 HISPurchaseOrderEventSub
{
    // MasterDoc Purchase Order Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        KVSKBADocumentLineFormat: Record KVSKBADocumentLineFormat;
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;

        HISAdvPrepaymentPlanCaptionLbl: Label 'Advance Prepayment Plan', Comment = 'Anzahlungsplan';
        HISHeaderAddRefText1Lbl: Label 'Order No.: %1 / %2%3%4', Comment = 'Bestellnr.: %1 / %2%3%4';
        HISHeaderAddRefText2Lbl: Label 'Customer Order No.: %1', Comment = 'Bestellnr. Kunde: %1';


    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnUpdateRequestPageSettings, '', false, false)]
    local procedure OnUpdateRequestPageSettings(InitEventType: Enum KVSKBADocumentInitEventType; RequestPageAlreadyOpen: Boolean; var NoOfCopies: Integer; var ShowInternalInfo: Boolean; var ArchiveDocument: Boolean; var LogInteraction: Boolean; var PrintOnNotePaper: Boolean; var PrintOrderCancelation: Boolean)
    begin
        // if InitEventType = InitEventType::OnOpenPage then
        //     if not RequestPageAlreadyOpen then
        //         HISMasterDocSingleInstMgt.SetHidePrices(true);
    end;

    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Purchase Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    var
        PurchaseLine: Record "Purchase Line";
        LastJobNo: Code[20];
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        MasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID"), 0, 2));
        MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_InvoiceToAddressCaptionToken(), HISMasterDocReportMgt.GetOrderAddressCaption());

        if HISMasterDocSingleInstMgt.GetHidePrices() then begin
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_UnitPriceCaptionToken(), '');
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_AmountCaptionToken(), '');
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_VAT_PrintTotalsToken(), '0');
        end;

        if HISMasterDocSingleInstMgt.GetPrintAdvancePaymentPlan() and (DocumentHeader."KVSADVAdvance Chain No." > 0) then
            MasterDoc.AddCustomFieldValue('HISAdvPaymentPlanCaption', HISAdvPrepaymentPlanCaptionLbl);

        // Check for different JobNos in Lines
        LastJobNo := '';
        HISMasterDocSingleInstMgt.SetPrintJobNoInLines(false);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", DocumentHeader."Document Type");
        PurchaseLine.SetRange("Document No.", DocumentHeader."No.");
        PurchaseLine.SetFilter("Job No.", '<>%1', '');
        if PurchaseLine.FindSet(false) then
            repeat
                if LastJobNo = '' then
                    LastJobNo := PurchaseLine."Job No."
                else
                    if LastJobNo <> PurchaseLine."Job No." then begin
                        HISMasterDocSingleInstMgt.SetPrintJobNoInLines(true);
                        exit;
                    end;
            until PurchaseLine.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Purchase Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Lines

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnBeforeAddDocumentLine, '', false, false)]
    local procedure OnBeforeAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Purchase Header"; var DocumentLine: Record "Purchase Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        if HISMasterDocSingleInstMgt.GetHidePrices() then begin
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocLine_UnitPriceToken(), '');
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocLine_LineAmountToken(), '');
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnAfterAddDocumentLine, '', false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Purchase Header"; var DocumentLine: Record "Purchase Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
        if HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID") then begin
            HISMasterDocReportMgt.AddVendorItemNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."Vendor Item No.");
            HISMasterDocReportMgt.AddItemNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."No.");
            HISMasterDocReportMgt.AddDiscountLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."Line Discount %");
            //HISMasterDocReportMgt.AddDateLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine.FieldCaption("Planned Receipt Date"), DocumentLine."Planned Receipt Date");
            HISMasterDocReportMgt.AddDateLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentHeaderBuffer.GetShipmentDateCaption(), DocumentLine."Requested Receipt Date");
            // Start HIS Ticket#200179237
            HISMasterDocReportMgt.AddBlankedOrderNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."Blanket Order No.");
            // Stop HIS Ticket#200179237    
        end;
        if HISMasterDocSingleInstMgt.GetPrintJobNoInLines() then
            if DocumentLine."Job No." <> '' then
                MasterDoc.AddDocLine_Text(DocumentHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                    CopyStr(DocumentLine.FieldCaption("Job No.") + ': ' + DocumentLine."Job No.", 1, 250),
                    KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(DocumentHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLine.KVSKBAIndentation));
    end;

    // Document Footer
    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnPreDataItemDocFooterText, '', false, false)]
    local procedure OnPreDataItemDocFooterText(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var isHandled: Boolean; var DocumentHeader: Record "Purchase Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
    begin
        // prevent printing HWS Footer text at std. location
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
            isHandled := true;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Purchase Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    var
        NoOfBlocks: Integer;
        i: Integer;
    begin
        // Add Purchase Order Informations by extended Text block to HIS footer
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        // Add AdvPaymentPlan
        if HISMasterDocSingleInstMgt.GetPrintAdvancePaymentPlan() and (DocumentHeader."KVSADVAdvance Chain No." > 0) then
            HISMasterDocReportMgt.AddAdvPaymentPlan(DocumentHeaderBuffer, MasterDoc, DocumentHeader."KVSADVAdvance Chain No.");

        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
            // print HWS Footer text at custom footer
            HISMasterDocReportMgt.AddHISFooterTextPurchaseHeader(MasterDoc, DocumentHeaderBuffer, DocumentHeader);

        if CompanyInformation.HISPurchOrderFooterExtTextCode <> '' then begin
            NoOfBlocks := HISMasterDocReportMgt.FindExtTextBlocks(DocumentHeaderBuffer, CompanyInformation.HISPurchOrderFooterExtTextCode);
            i := 1;
            while (i <= NoOfBlocks) do begin
                HISMasterDocReportMgt.AddHISFooterLine(MasterDoc, DocumentHeaderBuffer, HISMasterDocReportMgt.GetExtTextBlockLine(i));
                i += 1;
            end;
        end;

        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Purchase Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        Vendor: Record Vendor;
        TempDocHdgBuffer: Record KVSKBADocumentHeadingBuffer temporary;
        SalesPurchPerson2_FaxNoLoc: Text[30];
        SalesPurchPerson2_PhoneNoLoc: Text[30];
        SalesPurchPerson2_NameLoc: Text[50];
        SalesPurchPerson_NameLoc: Text[50];
        SalesPurchPerson2_EmailLoc: Text[80];
        Textbuffer1: Text[100];
        Textbuffer2: Text[100];
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
        if not Vendor.Get(DocHeader."Pay-to Vendor No.") then
            Clear(Vendor);

        // START HIS Ticket#200189021
        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Intralogistics then begin
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        TempDocHeaderBuffer."Doc No. Caption", TempDocHdgBuffer.FormatBoldWhiteSmoke(),
                        DocHeader."No." + ' / ' + DocHeader."KVSPSAJob No.", TempDocHdgBuffer.FormatBoldWhiteSmoke(), '', '', '', '', '', '');
            // START HIS Ticket#200189371
            if (DocHeader."HISCustomer Reference" <> '') then
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                            Copystr(DocHeader.FieldCaption("HISCustomer Reference"), 1, 100), TempDocHdgBuffer.FormatBoldWhiteSmoke(),
                            DocHeader."HISCustomer Reference", TempDocHdgBuffer.FormatBoldWhiteSmoke(), '', '', '', '', '', '')
            // STOP HIS Ticket#200189371
        end else
            // STOP HIS Ticket#200189021 
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                TempDocHeaderBuffer."Doc No. Caption", TempDocHdgBuffer.FormatBoldWhiteSmoke(),
                DocHeader."No.", TempDocHdgBuffer.FormatBoldWhiteSmoke(), '', '', '', '', '', '');

        if DocHeader."HISVendor Quote No." <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                Copystr(DocHeader.FieldCaption("HISVendor Quote No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
                DocHeader."HISVendor Quote No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."KVSPSAJob No." <> '' then
            if not HISMasterDocSingleInstMgt.GetPrintJobNoInLines() then
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                    copystr(DocHeader.FieldCaption("KVSPSAJob No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
                    DocHeader."KVSPSAJob No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        DocHeader.CalcFields("KVSPSAJob Description");
        // Start HIS Ticket#200183927
        //if DocHeader."KVSPSAJob Description" <> '' then
        if (DocHeader."KVSPSAJob Description" <> '') and (HISMasterDocSingleInstMgt.GetPurchOrderPrintJobDescirption()) then
            // Start HIS Ticket#200183927
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                CopyStr(DocHeader.FieldCaption("KVSPSAJob Description"), 1, 100), TempDocHdgBuffer.FormatDefault(),
                DocHeader."KVSPSAJob Description", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
          TempDocHeaderBuffer.GetVendorCaption(), TempDocHdgBuffer.FormatDefault(),
          DocHeader."Pay-to Vendor No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."Your Reference" <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              CopyStr(DocHeader.FieldCaption(DocHeader."Your Reference"), 1, 100), TempDocHdgBuffer.FormatDefault(),
              DocHeader."Your Reference", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."VAT Registration No." <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              CopyStr(DocHeader.FieldCaption(DocHeader."VAT Registration No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
              DocHeader."VAT Registration No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if Vendor."Our Account No." <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              CopyStr(Vendor.FieldCaption("Our Account No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
              Vendor."Our Account No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Spacer
        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Add individual Job Info Fields
        if HISMasterDocReportMgt.ShowJobIndividualInformation(CompanyInformation) then
            if CompanyInformation.HISMasterDocLayoutVariant <> CompanyInformation.HISMasterDocLayoutVariant::KommunikationNetze then
                if HISMasterDocReportMgt.AddIndividualInformation(MasterDoc, TempDocHeaderBuffer, DocHeader."KVSPSAJob No.") then
                    // Add Spacer, if individual fields are found
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                    '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Retrieve Contact Person Info
        MasterDoc.GetSalesPurchasePersonInformation(
            KVSKBAPrintSalesPerson::"Salesperson Code1", DocHeader."Purchaser Code", '', DocHeader."Assigned User ID",
            SalesPurchPerson_NameLoc, SalesPurchPerson2_NameLoc, SalesPurchPerson2_PhoneNoLoc, SalesPurchPerson2_FaxNoLoc, SalesPurchPerson2_EmailLoc,
            HISMasterDocReportMgt.GetReportIDAsText(TempDocHeaderBuffer));

        if SalesPurchPerson_NameLoc <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetPurchasePersonCaption(), TempDocHdgBuffer.FormatDefault(),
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

        // Special 2 Col Heading for Intralogistics
        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Intralogistics then begin
            Textbuffer1 := GetOrderNoAddition(DocHeader);
            Textbuffer2 := '';
            if Textbuffer1 <> '' then
                Textbuffer1 := StrSubstNo(HISHeaderAddRefText1Lbl, DocHeader."No.", DocHeader."KVSPSAJob No.", '-', Textbuffer1)
            else
                Textbuffer1 := StrSubstNo(HISHeaderAddRefText1Lbl, DocHeader."No.", DocHeader."KVSPSAJob No.", '', '');
            if DocHeader."HISCustomer Reference" <> '' then
                Textbuffer2 := StrSubstNo(HISHeaderAddRefText2Lbl, DocHeader."HISCustomer Reference");
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingLine2,
              Textbuffer1, TempDocHdgBuffer.FormatBold(),
              Textbuffer2, TempDocHdgBuffer.FormatBold(), '', '', '', '', '', '');
        end;

        // Add Heading line, if defined
        HISMasterDocReportMgt.AddPurchDocHeadingText(TempDocHeaderBuffer, CompanyInformation, MasterDoc);
    end;

    local procedure GetOrderNoAddition(PurchaseHeader: Record "Purchase Header"): Text[20];
    var
        PurchaseLine: Record "Purchase Line";
        WorkPackage: Record "KVSPSAWork Package";
        PSPLine: Record KVSPSAJobPSPLine;
    begin
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Job No.", PurchaseHeader."KVSPSAJob No.");
        PurchaseLine.SetFilter("KVSPSAWork Package Code", '<>%1', '');
        if PurchaseLine.FindFirst() then begin
            PSPLine.SetRange("Job No.", PurchaseLine."Job No.");
            PSPLine.SetRange(Type, PSPLine.Type::"Work Package");
            PSPLine.SetRange("No.", PurchaseLine."KVSPSAWork Package Code");
            if PSPLine.FindFirst() then
                if PSPLine."HISPrint Order No. Addition" then begin
                    WorkPackage.Get(PurchaseLine."KVSPSAWork Package Code");
                    exit(WorkPackage."HISAdd. Order No. Text");
                end;
        end;
        exit('');
    end;
}