codeunit 50154 HISReminderEventSub
{
    // MasterDoc Sales Quote Event Subscriber

    var
        CompanyInformation: Record "Company Information";
        ReminderLevel: Record "Reminder Level";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;


    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBAReminder, OnBeforeAddDocHeader, '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Issued Reminder Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
        // Use DocCaption from Setup
        MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocDateCaptionToken(), HISMasterDocReportMgt.GetDocDateCaption());

        if PrintJobNo() then
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocumentTypeCaptionToken(), HISMasterDocReportMgt.GetJobNoCaption());

        if not HISMasterDocSingleInstMgt.GetPrintReminderLevel() then
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_ReminderLevelCaptionToken(), '');

        if ReminderLevel.Get(DocumentHeader."Reminder Terms Code", DocumentHeader."Reminder Level") then
            if ReminderLevel."HISAlternative Headline" <> '' then begin
                DocumentHeaderBuffer."Doc Caption" := ReminderLevel."HISAlternative Headline";
                MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_Doc_CaptionToken(), ReminderLevel."HISAlternative Headline");
            end;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBAReminder, OnBeforeCreateDocumentHeading, '', false, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var Handled: Boolean; var DocumentHeader: Record "Issued Reminder Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Replace standart heading
        Handled := true;
        CreateDocumentHeadingHIS(DocumentHeaderBuffer, DocumentHeader, MasterDoc);
    end;

    // Document Lines

    [EventSubscriber(ObjectType::Report, Report::KVSKBAReminder, OnBeforeAddReminderLine, '', false, false)]
    local procedure OnBeforeAddReminderLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var isHandled: Boolean; var DocumentHeader: Record "Issued Reminder Header"; var DocumentLine: Record "Issued Reminder Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Hide Reminderlevel, if not enabled
        if not HISMasterDocSingleInstMgt.GetPrintReminderLevel() then
            MasterDoc.AddCustomFieldValue(DocumentHeaderBuffer.GetLayout_DocLine_ReminderLevelToken(), '');

        // Print JobNo instead of DocType, if enabled in layout variant
        if PrintJobNo() then
            MasterDoc.AddCustomFieldValue('HISJobNo', GetJobNo(DocumentLine))
        else
            MasterDoc.AddCustomFieldValue('HISJobNo', Format(DocumentLine."Document Type"));
    end;

    // Document Footer

    [EventSubscriber(ObjectType::Report, Report::KVSKBAReminder, OnDocFooterFinished, '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
    end;

    // Local functions

    local procedure CreateDocumentHeadingHIS(var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocHeader: Record "Issued Reminder Header"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        TempDocHdgBuffer: Record KVSKBADocumentHeadingBuffer temporary;
        SalesPurchPersonCode: Code[20];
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

        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
          HISMasterDocReportMgt.GetCustomer2Caption(), TempDocHdgBuffer.FormatDefault(),
          DocHeader."Customer No.", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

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


        // Retrieve Contact Person Info
        SalesPurchPersonCode := DocHeader."OPP Salesperson Code";
        //if SalesPurchPersonCode = '' then
        if ReminderLevel.Get(DocHeader."Reminder Terms Code", DocHeader."Reminder Level") then
            IF ReminderLevel."HISAlternative Salesperson" <> '' then
                SalesPurchPersonCode := ReminderLevel."HISAlternative Salesperson";
        MasterDoc.GetSalesPurchasePersonInformation(KVSKBAPrintSalesperson::"Salesperson Code1", SalesPurchPersonCode, '',
            DocHeader.KVSKBAAssignedUserID, SalesPurchPerson_NameLoc, SalesPurchPerson2_NameLoc,
            SalesPurchPerson2_PhoneNoLoc, SalesPurchPerson2_FaxNoLoc, SalesPurchPerson2_EmailLoc, HISMasterDocReportMgt.GetReportIDAsText(TempDocHeaderBuffer));

        if (SalesPurchPerson_NameLoc <> '') and (SalesPurchPerson2_NameLoc = '') then
            MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
              HISMasterDocReportMgt.GetContactPersonCaption(), TempDocHdgBuffer.FormatDefault(),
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

        // if DocHeader."Posting Date" <> 0D then
        //     MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
        //       CopyStr(DocHeader.FieldCaption("Posting Date"), 1, 100), TempDocHdgBuffer.FormatDefault(),
        //       Format(DocHeader."Posting Date", 0, 0), TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // if DocHeader."Due Date" <> 0D then
        //     MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
        //       CopyStr(DocHeader.FieldCaption("Due Date"), 1, 100), TempDocHdgBuffer.FormatDefault(),
        //       Format(DocHeader."Due Date", 0, 0), TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
    end;



    local procedure PrintJobNo(): Boolean
    begin
        // Check layout for printing job no.
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
        if CompanyInformation.HISMasterDocLayoutVariant in [
            HISMasterDocLayoutVariant::EnergySolutions,
            HISMasterDocLayoutVariant::KommunikationNetze,
            HISMasterDocLayoutVariant::IndustrialServices,
            HISMasterDocLayoutVariant::Intralogistics,
            HISMasterDocLayoutVariant::Logistik]
        then
            exit(true);

        exit(false);
    end;

    local procedure GetJobNo(DocumentLine: Record "Issued Reminder Line") JobNo: Text
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        JobNo := '';

        case DocumentLine."Document Type" of
            DocumentLine."Document Type"::Invoice:
                if SalesInvoiceHeader.Get(DocumentLine."Document No.") then
                    JobNo := SalesInvoiceHeader."KVSPSAJob No.";
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Reminder Header", OnAfterValidateEvent, "Customer No.", false, false)]
    local procedure OnAfterValidateCustomerNoEvent(var Rec: Record "Reminder Header"; var xRec: Record "Reminder Header"; CurrFieldNo: Integer)
    begin
        if ReminderLevel.Get(Rec."Reminder Terms Code", Rec."Reminder Level") then
            if ReminderLevel."HISAlternative Salesperson" <> '' then
                Rec."OPP Salesperson Code" := ReminderLevel."HISAlternative Salesperson";

    end;

    [EventSubscriber(ObjectType::Table, Database::"Reminder Header", OnAfterValidateEvent, "Reminder Level", false, false)]
    local procedure OnAfterValidateReminderEvent(var Rec: Record "Reminder Header"; var xRec: Record "Reminder Header"; CurrFieldNo: Integer)
    begin
        if ReminderLevel.Get(Rec."Reminder Terms Code", Rec."Reminder Level") then
            if ReminderLevel."HISAlternative Salesperson" <> '' then
                Rec."OPP Salesperson Code" := ReminderLevel."HISAlternative Salesperson";

    end;
}