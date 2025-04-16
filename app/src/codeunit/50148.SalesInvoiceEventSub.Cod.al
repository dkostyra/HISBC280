codeunit 50148 HISSalesInvoiceEventSub
{
    // MasterDoc Sales Quote Event Subscriber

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

    // Document Footer

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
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

        //if DocHeader."Your Reference" <> '' then
        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
          CopyStr(DocHeader.FieldCaption(DocHeader."Your Reference"), 1, 100), TempDocHdgBuffer.FormatDefault(),
          DocHeader."Your Reference", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."VAT Registration No." <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              CopyStr(DocHeader.FieldCaption(DocHeader."VAT Registration No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
              DocHeader."VAT Registration No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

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
        MasterDoc.GetSalesPurchasePersonInformation(DocHeader.KVSKBAPrintSalesperson, DocHeader."Salesperson Code", DocHeader.KVSKBASalespersonCode2,
                                     DocHeader.KVSKBAAssignedUserID, SalesPurchPerson_NameLoc, SalesPurchPerson2_NameLoc,
                                     SalesPurchPerson2_PhoneNoLoc, SalesPurchPerson2_FaxNoLoc, SalesPurchPerson2_EmailLoc, HISMasterDocReportMgt.GetReportIDAsText(TempDocHeaderBuffer));

        if SalesPurchPerson_NameLoc <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetSalesPersonCaption(), TempDocHdgBuffer.FormatDefault(),
              SalesPurchPerson_NameLoc, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if SalesPurchPerson2_NameLoc <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetClerkCaption(), TempDocHdgBuffer.FormatDefault(),
              SalesPurchPerson2_NameLoc, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if SalesPurchPerson2_PhoneNoLoc <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetPhoneNoCaption(), TempDocHdgBuffer.FormatDefault(),
              SalesPurchPerson2_PhoneNoLoc, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if SalesPurchPerson2_FaxNoLoc <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetFaxNoCaption(), TempDocHdgBuffer.FormatDefault(),
              SalesPurchPerson2_FaxNoLoc, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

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
}