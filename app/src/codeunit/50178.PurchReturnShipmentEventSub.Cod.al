codeunit 50178 HISPurchReturnShipmentEventSub
{
    // MasterDoc Purchase Return Order Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;



    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchReturnShipment, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Return Shipment Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    var
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        MasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID"), 0, 2));
        MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_ShipRetDateCaptionToken(), DocumentHeaderBuffer.GetExpectedDateCaption());
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBAPurchReturnShipment, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Return Shipment Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Return Shipment Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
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

        // if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
        //     OrderNo := FindPurchaseOrderNo(DocHeader);

        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            TempDocHeaderBuffer."Doc No. Caption", TempDocHdgBuffer.FormatBoldWhiteSmoke(),
            DocHeader."No.", TempDocHdgBuffer.FormatBoldWhiteSmoke(), '', '', '', '', '', '');

        // if DocHeader."HISVendor Quote No." <> '' then
        //     MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
        //         Copystr(DocHeader.FieldCaption("HISVendor Quote No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
        //         DocHeader."HISVendor Quote No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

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
            KVSKBAPrintSalesPerson::"Salesperson Code1", DocHeader."Purchaser Code", '', DocHeader.KVSKBAAssignedUserID,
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
}