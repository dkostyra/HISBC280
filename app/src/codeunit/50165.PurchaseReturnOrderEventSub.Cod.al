codeunit 50165 HISPurchaseReturnOrderEventSub
{
    // MasterDoc Purchase Return Order Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        KVSKBADocumentLineFormat: Record KVSKBADocumentLineFormat;
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;



    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseReturnOrder, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Purchase Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    var
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        MasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID"), 0, 2));
        MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_ShipRetDateCaptionToken(), DocumentHeaderBuffer.GetExpectedDateCaption());
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseReturnOrder, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Purchase Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Lines

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseReturnOrder, OnBeforeAddDocumentLine, '', false, false)]
    local procedure OnBeforeAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Purchase Header"; var DocumentLine: Record "Purchase Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocLine_ShipRetDateToken(), Format(DocumentLine."Expected Receipt Date"));
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseReturnOrder, OnAfterAddDocumentLine, '', false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Purchase Header"; var DocumentLine: Record "Purchase Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        if HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID") then begin
            HISMasterDocReportMgt.AddItemNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."No.");
            HISMasterDocReportMgt.AddDiscountLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."Line Discount %");
        end;
        if HISMasterDocSingleInstMgt.GetPrintJobNoInLines() then
            if DocumentLine."Job No." <> '' then
                MasterDoc.AddDocLine_Text(DocumentHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                    CopyStr(DocumentLine.FieldCaption("Job No.") + ': ' + DocumentLine."Job No.", 1, 250),
                    KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(DocumentHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLine.KVSKBAIndentation));
    end;

    // Document Footer

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseReturnOrder, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Purchase Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
            // Add additional ShipmentInfos
            HISMasterDocReportMgt.AddAdditionalBaseShipmentInfo(DocumentHeaderBuffer, MasterDoc, DocumentHeader.KVSKBAShippingAgentCode, '');

        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Purchase Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        Vendor: Record Vendor;
        PurchaseLine: Record "Purchase Line";
        TempDocHdgBuffer: Record KVSKBADocumentHeadingBuffer temporary;
        SalesPurchPerson2_FaxNoLoc: Text[30];
        SalesPurchPerson2_PhoneNoLoc: Text[30];
        SalesPurchPerson2_NameLoc: Text[50];
        SalesPurchPerson_NameLoc: Text[50];
        SalesPurchPerson2_EmailLoc: Text[80];
        OrderNo: Code[20];
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
        if not Vendor.Get(DocHeader."Pay-to Vendor No.") then
            Clear(Vendor);
        OrderNo := '';

        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
            OrderNo := FindPurchaseOrderNo(DocHeader);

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
        if DocHeader."KVSPSAJob Description" <> '' then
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

        if OrderNo <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                Copystr(PurchaseLine.FieldCaption("Order No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
                OrderNo, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Spacer
        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Add individual Job Info Fields
        if HISMasterDocReportMgt.ShowJobIndividualInformation(CompanyInformation) then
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
    end;

    local procedure FindPurchaseOrderNo(var DocHeader: Record "Purchase Header") OrderNo: Code[20]
    var
        PurchaseLine: Record "Purchase Line";
    begin
        OrderNo := '';
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", DocHeader."Document Type");
        PurchaseLine.SetRange("Document No.", DocHeader."No.");
        PurchaseLine.SetFilter("Order No.", '<>%1', '');
        if PurchaseLine.FindSet() then
            repeat
                if OrderNo = '' then
                    OrderNo := PurchaseLine."Order No."
                else
                    if OrderNo <> PurchaseLine."Order No." then begin
                        OrderNo := '';
                        exit(OrderNo);
                    end;
            until PurchaseLine.Next() = 0;
        exit(OrderNo);
    end;
}