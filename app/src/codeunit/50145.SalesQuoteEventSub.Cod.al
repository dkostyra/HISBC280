// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-05  AnMa    200171322   Print "non-binding", if "Quote Valid Until Date" is empty
// 2026-02-18  AnMa    200179919   Change Caption "VAT Registration No."
// 2026-04-02  AnMa    200183433   Anrede in Angebotsvortext über Platzhalter 
// 2026-04-16  AnMa    200184218   Caption "Kunde" nicht drucken, wenn Angebot nur an Kontakt -> kein Kunde

codeunit 50145 HISSalesQuoteEventSub
{
    // MasterDoc Sales Quote Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;

        QuoteValidUntilLbl: Label 'Quote Expires After', Comment = 'Angebot gültig bis';
        ListOfTotalsCaption: Label 'List of Totals', Comment = 'Titelzusammenstellung';
        NonBindingCaption: Label 'non-binding', Comment = 'freibleibend';

    // Document Header 
    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesQuote, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Sales Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        MasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID"), 0, 2));
        MasterDoc.AddCustomFieldValue('HISPrintListOfTotals', Format(HISMasterDocSingleInstMgt.GetPrintListOfTotals(), 0, 2));
        MasterDoc.AddCustomFieldValue('HISListOfTotalsCaption', ListOfTotalsCaption);
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesQuote, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Sales Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Lines
    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesQuote, OnBeforeAddDocumentLine, '', false, false)]
    local procedure OnBeforeAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Header"; var DocumentLine: Record "Sales Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        MasterDoc.AddCustomFieldValue('HISPrintTotalLine', Format(DocumentLine."HISList of Totals", 0, 2));
        MasterDoc.AddCustomFieldValue('HISHideBundleComponent', Format(HideBundleComponent(DocumentLine), 0, 2));
        if HISMasterDocSingleInstMgt.GetPrintListOfTotals() and (DocumentLine.Type in [DocumentLine.Type::KVSKBAEndSubtotalBundle]) then
            MasterDoc.AddCustomFieldValue('HISPositionNo', HISMasterDocReportMgt.GetSalesLinePositionNo(DocumentLine));

        case CompanyInformation.HISMasterDocLayoutVariant of
            CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                DocumentLineBuffer."Description 2" := '';
        end; //case
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesQuote, OnAfterAddDocumentLine, '', false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Header"; var DocumentLine: Record "Sales Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        if HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID") then
            if not HideBundleComponent(DocumentLine) then begin
                HISMasterDocReportMgt.AddItemNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."No.");
                HISMasterDocReportMgt.AddAlternativeLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine.KVSKBAAlternative);
                HISMasterDocReportMgt.AddDiscountLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."Line Discount %");
            end;
    end;

    // Document Footer
    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesQuote, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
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

        // Start HIS Ticket#200184218
        if (DocHeader."Bill-to Customer No." <> '') then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              TempDocHeaderBuffer.GetCustomerCaption(), TempDocHdgBuffer.FormatDefault(),
              DocHeader."Bill-to Customer No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
        // Stop HIS Ticket#200184218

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
        if HISMasterDocReportMgt.ShowJobIndividualInformation(CompanyInformation) then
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

        if DocHeader."Quote Valid Until Date" <> 0D then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              QuoteValidUntilLbl, TempDocHdgBuffer.FormatDefault(),
              Format(DocHeader."Quote Valid Until Date", 0, 1), TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '')
        // Start HIS Ticket#200171322 
        else
            case CompanyInformation.HISMasterDocLayoutVariant of
                CompanyInformation.HISMasterDocLayoutVariant::Intralogistics:
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        QuoteValidUntilLbl, TempDocHdgBuffer.FormatDefault(),
                        NonBindingCaption, TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '')
            end;
        // Stop HIS Ticket#200171322 

        // Start HIS Ticket#200183433
        AddDocumentText(TempDocHeaderBuffer, DocHeader, KVSKBATextPosition::"Previous Text", MasterDoc);
        // Stop HIS Ticket#200183433
    end;

    // Start HIS Ticket#200183433
    local procedure AddDocumentText(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Sales Header"; TextPosition: Enum KVSKBATextPosition; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        DocumentTextRec: Record KVSKBASalesDocumentText;
        TempDocLineFormat: Record KVSKBADocumentLineFormat temporary;
        TextBuffer: Text;
        LineCounter: Integer;
        DocumentText: Text;
        DocumentTextBlob: Text;
    begin
        TextBuffer := '';
        LineCounter := 0;

        DocumentTextRec.SetRange("Document Type", DocHeader."Document Type");
        DocumentTextRec.SetRange("Document No.", DocHeader."No.");
        DocumentTextRec.SetRange(Position, TextPosition);
        DocumentTextRec.SetRange("Document Line No.", 0);
        DocumentTextRec.SetRange("Quote Print", true);

        if DocumentTextRec.FindSet(false) then
            repeat
                LineCounter += 1;
                if TextPosition = TextPosition::"Previous Text" then begin
                    DocumentText := DocumentTextRec.Text.Replace('%Anrede%', GetFormalSalutation(DocHeader));
                    DocumentTextBlob := DocumentTextRec.GetBlobText().Replace('%Anrede%', GetFormalSalutation(DocHeader));
                    MasterDoc.CheckAndAddDocTextBuffer
                    (
                        TempDocHeaderBuffer, KVSKBADocumentLineType::DocHeaderLine,
                        TempDocLineFormat.GetLineFormatDefault(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::DocHeaderLine),
                        TextBuffer, DocumentText, DocumentTextBlob, (LineCounter = DocumentTextRec.Count()), (DocumentTextRec.Separator <> DocumentTextRec.Separator::Space), (DocumentTextRec."Formatted Text".HasValue()))
                end else
                    MasterDoc.CheckAndAddDocTextBuffer
                    (
                        TempDocHeaderBuffer, KVSKBADocumentLineType::DocFooterLine,
                        TempDocLineFormat.GetLineFormatDefault(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::DocFooterLine),
                        TextBuffer, DocumentTextRec.Text, DocumentTextRec.GetBlobText(), (LineCounter = DocumentTextRec.Count()), (DocumentTextRec.Separator <> DocumentTextRec.Separator::Space), (DocumentTextRec."Formatted Text".HasValue()));
            until DocumentTextRec.Next() = 0;
    end;
    // Stop HIS Ticket#200183433

    // Start HIS Ticket#200183433
    local procedure GetFormalSalutation(SalesHeader: Record "Sales Header"): Text
    var
        Contact: Record Contact;
        SalutationType: Enum "Salutation Formula Salutation Type";
        ContactNo: Code[20];
    begin
        if SalesHeader."Sell-to Contact No." <> '' then
            ContactNo := SalesHeader."Sell-to Contact No."
        else
            ContactNo := SalesHeader."Bill-to Contact No.";

        if ContactNo = '' then
            exit('');

        if not Contact.Get(ContactNo) then
            exit('');

        if Contact."Salutation Code" = '' then
            exit('');

        exit(Contact.GetSalutation(SalutationType::Formal, SalesHeader."Language Code"));
    end;
    // Stop HIS Ticket#200183433

    // Start HIS Ticket#200183433
    // Standard-Textfunktion skippen
    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesQuote, OnPreDataItemDocHeaderText, '', false, false)]
    local procedure KVSKBASalesQuote_OnPreDataItemDocHeaderText(var Sender: Report KVSKBASalesQuote; var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var isHandled: Boolean; var DocumentHeader: Record "Sales Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        isHandled := true;
    end;
    // Stop HIS Ticket#200183433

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