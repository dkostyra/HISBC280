// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-05-07  AnMa    200182120   Druck KTR und Teil-Akt. der Umlagerungszeile

codeunit 50090 HISTransferShipmentEventSub
{
    // MasterDoc Transfer Shipment Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;


    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBATransferShipment, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Transfer Shipment Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
        MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_PositionCaptionToken(), DocumentHeaderBuffer.GetPositionCaption());
        MasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID"), 0, 2));

        // Replace/Hide Captions
        case CompanyInformation.HISMasterDocLayoutVariant of
            CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                // Print Contact
                if DocumentHeader."HISShipping Contact" <> '' then
                    MasterDoc.AddCustomFieldValue('HISAdditionalAddressInfo', HISMasterDocReportMgt.FormatBoldRed(DocumentHeader."HISShipping Contact"));
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::"KVSKBATransferShipment", OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Transfer Shipment Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Line

    [EventSubscriber(ObjectType::Report, Report::KVSKBATransferShipment, OnBeforeAddDocumentLine, '', false, false)]
    local procedure KVSPSAOnBeforeAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Transfer Shipment Header"; var DocumentLine: Record "Transfer Shipment Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    // Start HIS Ticket#200182120
    var
        KVSPSAStep: Record KVSPSAStep;
        Dimension: Record Dimension;
        GLSetup: Record "General Ledger Setup";
        AddInfoTeilAkt: label 'Sub-activity: ', comment = 'Teil.-Akt.: ';
    // Stop HIS Ticket#200182120
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then begin
            AddDocumentLineText(DocumentHeaderBuffer, DocumentHeader, DocumentLine."Line No.", KVSKBATextPosition::"Previous Text", MasterDoc);
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocLine_PosNoToken(), DocumentLine."HISPosition No.");

            // Start HIS Ticket#200182120
            if HISMasterDocSingleInstMgt.GetTransferOrderPrintAddInfoDocLine() then begin
                GLSetup.Get();
                if Dimension.Get(GLSetup."Global Dimension 2 Code") then
                    HISMasterDocReportMgt.AddAddInfoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, Dimension.Name + ': ', DocumentLine."Shortcut Dimension 2 Code");
                if KVSPSAStep.get(DocumentLine."KVSPSAJob No.", DocumentLine."KVSPSAStep Code") then
                    HISMasterDocReportMgt.AddAddInfoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, AddInfoTeilAkt, KVSPSAStep.Description);
            end;
            // Stop HIS Ticket#200182120
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBATransferShipment, OnAfterAddDocumentLine, '', false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Transfer Shipment Header"; var DocumentLine: Record "Transfer Shipment Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        if HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID") then begin
            HISMasterDocReportMgt.AddItemNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."Item No.");
            HISMasterDocReportMgt.AddJobNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."KVSPSAJob No.");
        end;

        AddDocumentLineText(DocumentHeaderBuffer, DocumentHeader, DocumentLine."Line No.", KVSKBATextPosition::"After Text", MasterDoc);
    end;

    // Document Footer

    [EventSubscriber(ObjectType::Report, Report::KVSKBATransferShipment, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentHeader: Record "Transfer Shipment Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        AddDocumentText(DocumentHeaderBuffer, DocumentHeader, KVSKBATextPosition::"After Text", MasterDoc);

        // Add additional ShipmentInfos
        HISMasterDocReportMgt.AddAdditionalPalletAssignmentInfo(DocumentHeaderBuffer, MasterDoc, HISShipmPalletLineDocType::"Transfer Shipment", true, DocumentHeader."No.");

        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Transfer Shipment Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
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
            //DocHeader."No.", TempDocHdgBuffer.FormatBoldWhiteSmoke(), '', '', '', '', '', '');
            DocHeader."Transfer Order No.", TempDocHdgBuffer.FormatBoldWhiteSmoke(), '', '', '', '', '', '');

        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            TempDocHeaderBuffer.GetCustomerCaption(), TempDocHdgBuffer.FormatDefault(),
            //DocHeader."Sell-to Customer No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
            DocHeader."HISShip-to Customer No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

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

            // if DocHeader."HISYour order" <> '' then
            //     MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            //       CopyStr(DocHeader.FieldCaption("HISYour order"), 1, 100), TempDocHdgBuffer.FormatDefault(),
            //       DocHeader."HISYour order", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
        end;

        if DocHeader."KVSPSAYour Reference" <> '' then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                CopyStr(DocHeader.FieldCaption(DocHeader."KVSPSAYour Reference"), 1, 100), TempDocHdgBuffer.FormatDefault(),
                DocHeader."KVSPSAYour Reference", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Spacer
        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // // Add individual Job Info Fields
        // if HISMasterDocReportMgt.ShowJobIndividualInformation(CompanyInformation) then
        //     if HISMasterDocReportMgt.AddIndividualInformation(MasterDoc, TempDocHeaderBuffer, DocHeader."Job No.") then
        //         // Add Spacer, if individual fields are found
        //         MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
        //             '', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Retrieve Contact Person Info
        MasterDoc.GetSalesPurchasePersonInformation(KVSKBAPrintSalesperson::"Salesperson Code1", '', '', // DocHeader."HISPurchaser Code", '',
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

        AddDocumentText(TempDocHeaderBuffer, DocHeader, KVSKBATextPosition::"Previous Text", MasterDoc);
    end;


    local procedure AddDocumentText(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Transfer Shipment Header"; TextPosition: Enum KVSKBATextPosition; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        DocumentText: Record KVSKBAPostedSalesDocumentText;
        TempDocLineFormat: Record KVSKBADocumentLineFormat temporary;
        TextBuffer: Text;
        LineCounter: Integer;
    begin
        TextBuffer := '';
        LineCounter := 0;

        DocumentText.SetRange("Document Type", KVSKBAPostedSalesDocTextType::Shipment);
        DocumentText.SetRange("Document No.", DocHeader."No.");
        DocumentText.SetRange(Position, TextPosition);
        DocumentText.SetRange("Document Line No.", 0);
        DocumentText.SetRange("HISTransfer Shipment Print", true);
        //DocHeaderText.SetFilter("Order Type", '%1|%2', '', DocHeader.KVSKBASalesOrderType);
        if DocumentText.FindSet(false) then
            repeat
                LineCounter += 1;
                if TextPosition = TextPosition::"Previous Text" then
                    MasterDoc.CheckAndAddDocTextBuffer
                    (
                        TempDocHeaderBuffer, KVSKBADocumentLineType::DocHeaderLine,
                        TempDocLineFormat.GetLineFormatDefault(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::DocHeaderLine),
                        TextBuffer, DocumentText.Text, DocumentText.GetBlobText(), (LineCounter = DocumentText.Count()), (DocumentText.Separator <> DocumentText.Separator::Space), (DocumentText."Formatted Text".HasValue()))
                else
                    MasterDoc.CheckAndAddDocTextBuffer
                    (
                        TempDocHeaderBuffer, KVSKBADocumentLineType::DocFooterLine,
                        TempDocLineFormat.GetLineFormatDefault(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::DocFooterLine),
                        TextBuffer, DocumentText.Text, DocumentText.GetBlobText(), (LineCounter = DocumentText.Count()), (DocumentText.Separator <> DocumentText.Separator::Space), (DocumentText."Formatted Text".HasValue()));
            until DocumentText.Next() = 0;
    end;

    local procedure AddDocumentLineText(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Transfer Shipment Header"; LineNo: Integer; TextPosition: Enum KVSKBATextPosition; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        DocumentText: Record KVSKBAPostedSalesDocumentText;
        TempDocLineFormat: Record KVSKBADocumentLineFormat temporary;
        TextBuffer: Text;
        LineCounter: Integer;
    begin
        TextBuffer := '';
        LineCounter := 0;

        DocumentText.SetRange("Document Type", KVSKBAPostedSalesDocTextType::Shipment);
        DocumentText.SetRange("Document No.", DocHeader."No.");
        DocumentText.SetRange(Position, TextPosition);
        DocumentText.SetRange("Document Line No.", LineNo);
        DocumentText.SetRange("HISTransfer Shipment Print", true);
        //DocHeaderText.SetFilter("Order Type", '%1|%2', '', DocHeader.KVSKBASalesOrderType);
        if DocumentText.FindSet(false) then
            repeat
                LineCounter += 1;
                if TextPosition = TextPosition::"Previous Text" then
                    MasterDoc.CheckAndAddLineTextBuffer
                    (
                        TempDocHeaderBuffer, KVSKBADocumentTableType::MainTableQtyUOM, LineNo, KVSKBADocumentLineType::PosHeaderLine,
                        TempDocLineFormat.GetLineFormatDefault(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::PosHeaderLine),
                        TextBuffer, DocumentText.Text, DocumentText.GetBlobText(), (LineCounter = DocumentText.Count()), (DocumentText.Separator <> DocumentText.Separator::Space), (DocumentText."Formatted Text".HasValue()))
                else
                    MasterDoc.CheckAndAddLineTextBuffer
                    (
                        TempDocHeaderBuffer, KVSKBADocumentTableType::MainTableQtyUOM, LineNo, KVSKBADocumentLineType::PosFooterLine,
                        TempDocLineFormat.GetLineFormatDefault(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::PosFooterLine),
                        TextBuffer, DocumentText.Text, DocumentText.GetBlobText(), (LineCounter = DocumentText.Count()), (DocumentText.Separator <> DocumentText.Separator::Space), (DocumentText."Formatted Text".HasValue()));
            until DocumentText.Next() = 0;
    end;
}