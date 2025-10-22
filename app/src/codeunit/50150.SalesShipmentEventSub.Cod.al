codeunit 50150 HISSalesShipmentEventSub
{
    // MasterDoc Sales Shipment Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;

        SalesShipmentCaptionLbl: Label 'Shipment', Comment = 'Lieferschein';

    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesShipment, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Sales Shipment Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
        MasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID"), 0, 2));
        DocumentHeaderBuffer."Doc Caption" := SalesShipmentCaptionLbl;

        // Replace/Hide Captions
        case CompanyInformation.HISMasterDocLayoutVariant of
            CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                begin
                    MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_Shipment_OrderQuantityCaptionToken(), '');
                    MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_Shipment_ShippedQuantityCaptionToken(), '');
                    MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_Shipment_OutstandingQuantityCaptionToken(), '');
                    // Print Contact
                    if DocumentHeader."HISShipping Contact" <> '' then
                        MasterDoc.AddCustomFieldValue('HISAdditionalAddressInfo', HISMasterDocReportMgt.FormatBoldRed(DocumentHeader."HISShipping Contact"));
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesShipment, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Sales Shipment Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Line

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesShipment, OnBeforeAddDocumentLine, '', false, false)]
    local procedure KVSPSAOnBeforeAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Shipment Header"; var DocumentLine: Record "Sales Shipment Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        // Replace/Hide Values
        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then begin
            //MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocLine_QuantityToken(), Format(DocumentLine.Quantity));
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocLine_QuantityOrigToken(), '');
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocLine_QuantityShippedToken(), '');
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocLine_QuantityOutstandingToken(), '');
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesShipment, OnAfterAddDocumentLine, '', false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Shipment Header"; var DocumentLine: Record "Sales Shipment Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        if HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID") then
            HISMasterDocReportMgt.AddItemNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."No.");
    end;

    // Document Footer

    [EventSubscriber(ObjectType::Report, Report::"KVSKBASalesShipment", OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Sales Shipment Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        // Add additional ShipmentInfos
        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then begin
            //HISMasterDocReportMgt.AddAdditionalBaseShipmentInfo(DocumentHeaderBuffer, MasterDoc, DocumentHeader."Shipping Agent Code", DocumentHeader."HISShipping Contact");
            //HISMasterDocReportMgt.AddAdditionalBaseShipmentInfo(DocumentHeaderBuffer, MasterDoc, '', DocumentHeader."HISShipping Contact");
            ;
            HISMasterDocReportMgt.AddAdditionalPalletAssignmentInfo(DocumentHeaderBuffer, MasterDoc, HISShipmPalletLineDocType::"Sales Shipment", true, DocumentHeader."No.");
        end;

        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Sales Shipment Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        TempDocHdgBuffer: Record KVSKBADocumentHeadingBuffer temporary;
        ShippingAgent: Record "Shipping Agent";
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
                Copystr(DocHeader.FieldCaption("KVSPSAJob No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
                DocHeader."KVSPSAJob No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
          TempDocHeaderBuffer.GetCustomerCaption(), TempDocHdgBuffer.FormatDefault(),
          DocHeader."Bill-to Customer No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
            if DocHeader."Shipping Agent Code" <> '' then
                if ShippingAgent.Get(DocHeader."Shipping Agent Code") then
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                      CopyStr(ShippingAgent.TableCaption(), 1, 100), TempDocHdgBuffer.FormatDefault(),
                      ShippingAgent.Name, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."External Document No." <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetYourOrderCaption(), TempDocHdgBuffer.FormatDefault(),
              DocHeader."External Document No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if DocHeader."Your Reference" <> '' then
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