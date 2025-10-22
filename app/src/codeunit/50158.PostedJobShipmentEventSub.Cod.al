codeunit 50158 HISPostedJobShipmentEventSub
{
    // MasterDoc Posted Job Shipment Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        JobsSetup: Record "Jobs Setup";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;


    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::"KVSPSAPosted Job - Shipment", KVSPSAOnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var TempKVSKBADocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var PostedJobDocumentHeader: Record "KVSPSAPostedJobDocumentHeader"; var KVSKBAMasterDoc: Codeunit "KVSKBAMasterDoc")
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
        KVSKBAMasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(TempKVSKBADocumentHeaderBuffer."Report ID"), 0, 2));

        // Replace/Hide Captions
        case CompanyInformation.HISMasterDocLayoutVariant of
            CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                begin
                    KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_QuantityCaptionToken(), HISMasterDocReportMgt.GetQuantityDeliveredCaption());
                    KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_Shipment_OrderQuantityCaptionToken(), '');
                    KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_Shipment_ShippedQuantityCaptionToken(), '');
                    if PostedJobDocumentHeader."HISShipping Contact" <> '' then
                        KVSKBAMasterDoc.AddCustomFieldValue('HISAdditionalAddressInfo', HISMasterDocReportMgt.FormatBoldRed(PostedJobDocumentHeader."HISShipping Contact"));
                end;
        end;

        case HISMasterDocSingleInstMgt.GetJobShipmentPrintingType() of
            HISJobShipmentPrintingType::PrintWithPrices:
                begin
                    GeneralLedgerSetup.Get();
                    KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_Doc_CaptionToken(), HISMasterDocReportMgt.GetInternalShipmentCaption());
                    KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_Shipment_ShippedQuantityCaptionToken(), StrSubstNo(HISMasterDocReportMgt.GetUnitCostInCurrencyCaption(), GeneralLedgerSetup.GetCurrencyCode('')));
                    KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_Shipment_OutstandingQuantityCaptionToken(), StrSubstNo(HISMasterDocReportMgt.GetTotalCostInCurrencyCaption(), GeneralLedgerSetup.GetCurrencyCode('')));
                    KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_VAT_TotalTextToken(), StrSubstNo(HISMasterDocReportMgt.GetTotalInCurrencyCaption(), GeneralLedgerSetup.GetCurrencyCode('')));
                    TempKVSKBADocumentHeaderBuffer."Print VAT Totals" := true;
                end;
            HISJobShipmentPrintingType::PrintPackingNote:
                KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_Doc_CaptionToken(), HISMasterDocReportMgt.GetPackingNoteCaption());
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::"KVSPSAPosted Job - Shipment", KVSPSAOnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var IsHandled: Boolean; var PostedJobDocumentHeader: Record "KVSPSAPostedJobDocumentHeader"; var KVSKBAMasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        IsHandled := true;
        CreateDocumentHeadingHIS(TempKVSKBADocumentHeaderBuffer, PostedJobDocumentHeader, KVSKBAMasterDoc);
    end;

    // Document Line

    [EventSubscriber(ObjectType::Report, Report::"KVSPSAPosted Job - Shipment", KVSPSAOnBeforeAddDocumentLine, '', false, false)]
    local procedure KVSPSAOnBeforeAddDocumentLine(var TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var TempKVSKBADocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var PostedJobDocumentHeader: Record KVSPSAPostedJobDocumentHeader; var PostedJobDocumentLine: Record "KVSPSAPosted Job Document Line"; var KVSKBAMasterDoc: Codeunit KVSKBAMasterDoc)
    var
        OverheadFactor: Decimal;
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        // Replace/Hide Values
        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then begin
            KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_DocLine_QuantityToken(), Format(PostedJobDocumentLine.Quantity));
            KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_DocLine_QuantityOrigToken(), '');
            KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_DocLine_QuantityShippedToken(), '');
            KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_DocLine_QuantityOutstandingToken(), '');
        end;

        case HISMasterDocSingleInstMgt.GetJobShipmentPrintingType() of
            HISJobShipmentPrintingType::PrintWithPrices:
                begin
                    HISMasterDocSingleInstMgt.GetJobsSetup(JobsSetup);
                    OverheadFactor := 1;
                    if JobsSetup."HISOverhead Surcharge %" <> 0 then
                        OverheadFactor := 1 + (JobsSetup."HISOverhead Surcharge %" / 100);
                    KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_DocLine_QuantityShippedToken(), HISMasterDocReportMgt.FormatAmount(PostedJobDocumentLine."Unit Cost (LCY)" * OverheadFactor, ''));
                    KVSKBAMasterDoc.AddCustomFieldValue(TempKVSKBADocumentHeaderBuffer.GetLayout_DocLine_QuantityOutstandingToken(), HISMasterDocReportMgt.FormatAmount(PostedJobDocumentLine."Total Cost (LCY)" * OverheadFactor, ''));
                    TempKVSKBADocumentHeaderBuffer."Total LCY" += PostedJobDocumentLine."Total Cost (LCY)" * OverheadFactor;
                end;
        end;
    end;


    // Document Footer

    [EventSubscriber(ObjectType::Report, Report::"KVSPSAPosted Job - Shipment", KVSPSAOnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var TempKVSKBADocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var PostedJobDocumentHeader: Record "KVSPSAPostedJobDocumentHeader"; var KVSKBAMasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        // Add additional ShipmentInfos
        //HISMasterDocReportMgt.AddAdditionalBaseShipmentInfo(TempKVSKBADocumentHeaderBuffer, KVSKBAMasterDoc, PostedJobDocumentHeader."Shipping Agent Code", PostedJobDocumentHeader."HISShipping Contact");
        HISMasterDocReportMgt.AddAdditionalPalletAssignmentInfo(TempKVSKBADocumentHeaderBuffer, KVSKBAMasterDoc, HISShipmPalletLineDocType::"Job Shipment", true, PostedJobDocumentHeader."No.");

        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(TempKVSKBADocumentHeaderBuffer, KVSKBAMasterDoc)
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "KVSPSAPostedJobDocumentHeader"; var MasterDoc: Codeunit KVSKBAMasterDoc)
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

        if DocHeader."Job No." <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                Copystr(DocHeader.FieldCaption("Job No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
                DocHeader."Job No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        case HISMasterDocSingleInstMgt.GetJobShipmentPrintingType() of
            HISJobShipmentPrintingType::PrintPackingNote:
                begin
                    DocHeader.CalcFields("Job Description");
                    if DocHeader."Job Description" <> '' then
                        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                          CopyStr(DocHeader.FieldCaption("Job Description"), 1, 100), TempDocHdgBuffer.FormatDefault(),
                          DocHeader."Job Description", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                end;
        end;

        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            TempDocHeaderBuffer.GetCustomerCaption(), TempDocHdgBuffer.FormatDefault(),
            DocHeader."Sell-to Customer No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then begin
            if DocHeader."Shipping Agent Code" <> '' then
                if ShippingAgent.Get(DocHeader."Shipping Agent Code") then
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                      CopyStr(ShippingAgent.TableCaption(), 1, 100), TempDocHdgBuffer.FormatDefault(),
                      ShippingAgent.Name, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

            if DocHeader."Shipment Date" <> 0D then
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                  CopyStr(DocHeader.FieldCaption("Shipment Date"), 1, 100), TempDocHdgBuffer.FormatDefault(),
                  Format(DocHeader."Shipment Date"), TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

            if DocHeader."HISYour order" <> '' then
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                  CopyStr(DocHeader.FieldCaption("HISYour order"), 1, 100), TempDocHdgBuffer.FormatDefault(),
                  DocHeader."HISYour order", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
        end;

        if DocHeader."Your Reference" <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                CopyStr(DocHeader.FieldCaption(DocHeader."Your Reference"), 1, 100), TempDocHdgBuffer.FormatDefault(),
                DocHeader."Your Reference", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // if DocHeader."VAT Registration No." <> '' then
        //     MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
        //       CopyStr(DocHeader.FieldCaption(DocHeader."VAT Registration No."), 1, 100), TempDocHdgBuffer.FormatDefault(),
        //       DocHeader."VAT Registration No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Spacer
        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Add individual Job Info Fields
        if HISMasterDocReportMgt.ShowJobIndividualInformation(CompanyInformation) then
            if HISMasterDocReportMgt.AddIndividualInformation(MasterDoc, TempDocHeaderBuffer, DocHeader."Job No.") then
                // Add Spacer, if individual fields are found
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                    '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Retrieve Contact Person Info
        MasterDoc.GetSalesPurchasePersonInformation(KVSKBAPrintSalesperson::"Salesperson Code1", DocHeader."HISPurchaser Code", '',
                                     '', SalesPurchPerson_NameLoc, SalesPurchPerson2_NameLoc,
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

        if CompanyInformation.HISMasterDocLayoutVariant <> CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
            if TempDocHeaderBuffer.HISGetHomePage() <> '' then
                MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                    TempDocHeaderBuffer.GetHomePageCaption(), TempDocHdgBuffer.FormatDefault(),
                    TempDocHeaderBuffer.HISGetHomePage(),
                    TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
    end;
}