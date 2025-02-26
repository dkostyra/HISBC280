codeunit 50162 HISPurchaseOrderEventSub
{
    // MasterDoc Purchase Order Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;

        HISHeaderAddRefText1Lbl: Label 'Order No.: %1 / %2%3%4', Comment = 'Bestellnr.: %1 / %2%3%4';
        HISHeaderAddRefText2Lbl: Label 'Customer Order No.: %1', Comment = 'Bestellnr. Kunde: %1';


    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Purchase Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Purchase Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Footer

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchaseOrder, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    var
        KVSKBADocumentTextTranslation: Record KVSKBADocumentTextTranslation;
    begin
        // Add Purchase Order Informations
        KVSKBADocumentTextTranslation.GetLanguage(DocumentHeaderBuffer."Language Code");
        if KVSKBADocumentTextTranslation.HISPurchaseOrderAfterText <> '' then
            // MasterDoc.AddDocFooterLine(
            //     DocumentHeaderBuffer, KVSKBADocumentTextTranslation.HISPurchaseOrderAfterText,
            //     KVSKBADocumentLineFormat.GetLineFormatDefault(DocumentHeaderBuffer."Report ID", KVSKBADocumentLineFormat."Line Type"::DocFooterLine),
            //     TempDocumentLineBuffer."Text Type"::"Long Text");
            // To ensure the text is printed ant the end of the document
            HISMasterDocReportMgt.AddHISFooterLine(MasterDoc, DocumentHeaderBuffer, KVSKBADocumentTextTranslation.HISPurchaseOrderAfterText);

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

        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            TempDocHeaderBuffer."Doc No. Caption", TempDocHdgBuffer.FormatBoldWhiteSmoke(),
            DocHeader."No.", TempDocHdgBuffer.FormatBoldWhiteSmoke(), '', '', '', '', '', '');

        if DocHeader."HISVendor Quote No." <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                Copystr(DocHeader.FieldCaption("HISVendor Quote No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
                DocHeader."HISVendor Quote No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."KVSPSAJob No." <> '' then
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

        //if DocHeader."Your Reference" <> '' then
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

#pragma warning disable AL0432
        if TempDocHeaderBuffer."Company Home Page" <> '' then
#pragma warning restore AL0432
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetHomePageCaption(), TempDocHdgBuffer.FormatDefault(),
#pragma warning disable AL0432
              TempDocHeaderBuffer."Company Home Page", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
#pragma warning restore AL0432

        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Intralogistics then begin
            Textbuffer1 := GetOrderNoAddition(DocHeader);
            if Textbuffer1 <> '' then
                Textbuffer1 := StrSubstNo(HISHeaderAddRefText1Lbl, DocHeader."No.", DocHeader."KVSPSAJob No.", '-', Textbuffer1)
            else
                Textbuffer1 := StrSubstNo(HISHeaderAddRefText1Lbl, DocHeader."No.", DocHeader."KVSPSAJob No.", '', '');
            Textbuffer2 := StrSubstNo(HISHeaderAddRefText2Lbl, DocHeader."HISCustomer Reference");
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingLine2,
              Textbuffer1, TempDocHdgBuffer.FormatBold(),
              Textbuffer2, TempDocHdgBuffer.FormatBold(), '', '', '', '', '', '');
        end;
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