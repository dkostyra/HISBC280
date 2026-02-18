// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-18  AnMa    200179919   Change Caption "VAT Registration No."

codeunit 50149 HISSalesCreditMemoEventSub
{
    // MasterDoc Sales Credit Memo Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;


    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesCreditMemo, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Sales Cr.Memo Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
        MasterDoc.AddCustomFieldValue('HISPrintSingleLine', Format(HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID"), 0, 2));

        if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Intralogistics then
            DocumentHeaderBuffer."Doc Caption" := HISMasterDocReportMgt.GetCreditMemoCaption();

        // Use alternative doc caption, if provided
        if HISMasterDocSingleInstMgt.GetAlternativeDocCaption() <> '' then
            //            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_Doc_CaptionToken(), HISMasterDocSingleInstMgt.GetAlternativeDocCaption());
            DocumentHeaderBuffer."Doc Caption" := HISMasterDocSingleInstMgt.GetAlternativeDocCaption();
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesCreditMemo, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Sales Cr.Memo Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Lines

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesCreditMemo, OnBeforeAddDocumentLine, '', false, false)]
    local procedure OnBeforeAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Cr.Memo Header"; var DocumentLine: Record "Sales Cr.Memo Line" temporary; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);

        case CompanyInformation.HISMasterDocLayoutVariant of
            CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                DocumentLineBuffer."Description 2" := '';
        end; //case
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesCreditMemo, OnAfterAddDocumentLine, '', false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Sales Cr.Memo Header"; var DocumentLine: Record "Sales Cr.Memo Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        if HISMasterDocReportMgt.GetPrintSingleLine(DocumentHeaderBuffer."Report ID") then begin
            HISMasterDocReportMgt.AddItemNoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."No.");
            HISMasterDocReportMgt.AddDiscountLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, DocumentLine."Line Discount %");
        end;
    end;

    // Document Footer

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesCreditMemo, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        i: Integer;
        NoOfBlocks: Integer;
    begin
        // Add Text from HIS Textcode to invoice
        SalesReceivablesSetup.GetRecordOnce();
        if SalesReceivablesSetup.HISTextCodeforSalesCrMemo <> '' then begin
            NoOfBlocks := HISMasterDocReportMgt.FindExtTextBlocks(DocumentHeaderBuffer, SalesReceivablesSetup.HISTextCodeforSalesCrMemo);
            i := 1;
            while (i <= NoOfBlocks) do begin
                HISMasterDocReportMgt.AddHISFooterLine(MasterDoc, DocumentHeaderBuffer, HISMasterDocReportMgt.GetExtTextBlockLine(i));
                i += 1;
            end;
        end;
        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAKFWSalesCreditMemoCust, KVSPSAOnBeforeAddEfficiencyPeriodText, '', false, false)]
    local procedure KVSPSAOnBeforeAddEfficiencyPeriodText(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentHeader: Record "Sales Cr.Memo Header"; var MasterDoc: Codeunit KVSKBAMasterDoc; var IsHandled: Boolean)
    begin
        // Prevent Printing EfficiencyDate in Footer
        IsHandled := true;
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Sales Cr.Memo Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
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

        //HISMasterDocReportMgt.AddEfficiencyDateText(MasterDoc, TempDocHeaderBuffer, DocHeader."Language Code", DocHeader."KVSPSAEfficiency Period");
    end;

}