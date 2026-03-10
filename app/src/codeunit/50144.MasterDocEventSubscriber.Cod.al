codeunit 50144 HISMasterDocEventSubscriber
{
    // Global MasterDoc Event Subscriber

    var
        GlobalCompanyInformation: Record "Company Information";
        GlobalKVSKBADocumentTextTranslation: Record KVSKBADocumentTextTranslation;
        GlobalHISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        GlobalHISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;

    // MasterDoc Events

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMasterDoc, OnBeforeInsertTmpHeaderBufferInAddDocHeader, '', false, false)]
    local procedure OnBeforeModifyTmpHeaderBufferInUpdateDocHeader(var Sender: Codeunit KVSKBAMasterDoc; var DocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary)
    var
        HISCompanyLocation: Record "HISCompany Location";
    begin
        // Add additional footer fields
        GlobalHISMasterDocSingleInstMgt.GetCompanyInfo(GlobalCompanyInformation);
        GlobalKVSKBADocumentTextTranslation.GetLanguage(DocHeaderBuffer."Language Code");

        // per default use values from document text fields 
        Sender.AddCustomFieldValue('HISFooterText_Left5', GlobalKVSKBADocumentTextTranslation."HISFooter Text Left 5");
        Sender.AddCustomFieldValue('HISFooterText_Left6', GlobalKVSKBADocumentTextTranslation."HISFooter Text Left 6");
        Sender.AddCustomFieldValue('HISFooterText_Left7', GlobalKVSKBADocumentTextTranslation."HISFooter Text Left 7");
        Sender.AddCustomFieldValue('HISFooterText_Left8', '');
        Sender.AddCustomFieldValue('HISFooterText_Left9', '');
        Sender.AddCustomFieldValue('HISFooterText_Right5', GlobalKVSKBADocumentTextTranslation."HISFooter Text Right 5");
        Sender.AddCustomFieldValue('HISFooterText_Right6', GlobalKVSKBADocumentTextTranslation."HISFooter Text Right 6");
        Sender.AddCustomFieldValue('HISFooterText_Right7', GlobalKVSKBADocumentTextTranslation."HISFooter Text Right 7");
        Sender.AddCustomFieldValue('HISFooterText_Right8', '');
        Sender.AddCustomFieldValue('HISFooterText_Right9', '');

        case GlobalCompanyInformation.HISMasterDocLayoutVariant of
            GlobalCompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                if GlobalHISMasterDocReportMgt.CheckCompanyLocation(GlobalCompanyInformation, HISCompanyLocation, DocHeaderBuffer."Language Code") then begin
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_SenderWindowToken(), HISCompanyLocation."Letter Short Address");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Left1Token(), HISCompanyLocation."Footer Text Left 1");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Left2Token(), HISCompanyLocation."Footer Text Left 2");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Left3Token(), HISCompanyLocation."Footer Text Left 3");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Left4Token(), HISCompanyLocation."Footer Text Left 4");
                    Sender.AddCustomFieldValue('HISFooterText_Left5', HISCompanyLocation."Footer Text Left 5");
                    Sender.AddCustomFieldValue('HISFooterText_Left6', HISCompanyLocation."Footer Text Left 6");
                    Sender.AddCustomFieldValue('HISFooterText_Left7', HISCompanyLocation."Footer Text Left 7");
                    Sender.AddCustomFieldValue('HISFooterText_Left8', HISCompanyLocation."Footer Text Left 8");
                    Sender.AddCustomFieldValue('HISFooterText_Left9', HISCompanyLocation."Footer Text Left 9");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Center_Left1Token(), HISCompanyLocation."Footer Text Center-Left 1");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Center_Left2Token(), HISCompanyLocation."Footer Text Center-Left 2");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Center_Left3Token(), HISCompanyLocation."Footer Text Center-Left 3");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Center_Left4Token(), HISCompanyLocation."Footer Text Center-Left 4");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Center_Right1Token(), HISCompanyLocation."Footer Text Center-Right 1");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Center_Right2Token(), HISCompanyLocation."Footer Text Center-Right 2");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Center_Right3Token(), HISCompanyLocation."Footer Text Center-Right 3");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Center_Right4Token(), HISCompanyLocation."Footer Text Center-Right 4");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Right1Token(), HISCompanyLocation."Footer Text Right 1");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Right2Token(), HISCompanyLocation."Footer Text Right 2");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Right3Token(), HISCompanyLocation."Footer Text Right 3");
                    Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_FooterText_Right4Token(), HISCompanyLocation."Footer Text Right 4");
                    Sender.AddCustomFieldValue('HISFooterText_Right5', HISCompanyLocation."Footer Text Right 5");
                    Sender.AddCustomFieldValue('HISFooterText_Right6', HISCompanyLocation."Footer Text Right 6");
                    Sender.AddCustomFieldValue('HISFooterText_Right7', HISCompanyLocation."Footer Text Right 7");
                    Sender.AddCustomFieldValue('HISFooterText_Right8', HISCompanyLocation."Footer Text Right 8");
                    Sender.AddCustomFieldValue('HISFooterText_Right9', HISCompanyLocation."Footer Text Right 9");
                    if HISCompanyLocation."Footer Logo".HasValue() then begin
                        Sender.AddCustomFieldValue('HISFooter_PrintFooterLogo', '1');
                        DocHeaderBuffer."Picture 3" := HISCompanyLocation."Footer Logo";
                    end;
                end;
        end;

        // Hide Company Address/VAT Caption
        if GlobalCompanyInformation.HISHideCompanyAddress then
            Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_CompanyAddressToken(), '');
        if GlobalCompanyInformation.HISHideVATInfoInDocLines then
            Sender.AddCustomFieldValue(DocHeaderBuffer.GetLayout_VATPercentCaptionToken(), '');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMasterDoc, OnBeforeInsertStaticDataItem, '', false, false)]
    local procedure OnBeforeInsertStaticDataItem(var Sender: Codeunit KVSKBAMasterDoc; var DocDataItemBuffer: Record KVSKBADocumentDataItemBuffer temporary);
    var
        UserSetupLoc: Record "User Setup";
        HISCompanyLocation: Record "HISCompany Location";
    begin
        // Add additional static settings and Logo
        GlobalHISMasterDocSingleInstMgt.GetCompanyInfo(GlobalCompanyInformation);

        Sender.AddCustomFieldValue('HISLayoutVariant', Format(GlobalCompanyInformation.HISMasterDocLayoutVariant, 0, 2));
        Sender.AddCustomFieldValue('HISFooterVariant', Format(GlobalCompanyInformation.HISMasterDocFooterVariant, 0, 2));
        Sender.AddCustomFieldValue('HISMasterDocLogoPaddingLeft', Format(GlobalCompanyInformation.HISMasterDocLogoPaddingLeft) + 'mm');
        Sender.AddCustomFieldValue('HISPrintAddAddressesBeforeDocLine', Format(GlobalCompanyInformation.HISPrintAddAddrBeforeDocLine, 0, 2));

        case GlobalCompanyInformation.HISMasterDocLayoutVariant of
            GlobalCompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                begin
                    UserSetupLoc.Get(UserId);
                    if HISCompanyLocation.GET(UserSetupLoc."HISCompany Location Code") then
                        if HISCompanyLocation."Footer Logo".HasValue() then begin
                            DocDataItemBuffer."Picture 3" := HISCompanyLocation."Footer Logo";
                            Sender.AddCustomFieldValue('HISFooter_PrintFooterLogo', '1');
                        end;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMasterDoc, OnAfterGetSalesPurchasePersonInformation, '', false, false)]
    local procedure OnAfterGetSalesPurchasePersonInformation(PrintSalesPurchPerson: Enum KVSKBAPrintSalesPerson; SalesPurchPersonCode: Code[20]; SalesPurchPersonCode2: Code[20]; AssignedUserID: Code[50]; var SalesPurchPersonName: Text[50]; var SalesPurchPerson2Name: Text[50]; var PhoneNo: Text[30]; var FaxNo: Text[30]; var Email: Text[80]; ReportID: Integer)
    begin
        // Hide salesperson name if identically to clerk name 
        if SalesPurchPersonName = SalesPurchPerson2Name then
            SalesPurchPersonName := '';
    end;


    [EventSubscriber(ObjectType::Table, Database::KVSKBADocumentLineBuffer, OnAfterBuildFieldDataList, '', false, false)]
    local procedure OnAfterBuildFieldDataList(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer; var MasterDocGlobalData: Codeunit KVSKBAMasterDocGlobalData; var MasterDocFieldData: Codeunit KVSKBAMasterDocFieldData; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer)
    var
        CompanyInformation: Record "Company Information";
    begin
        // Hide VAT Info
        if DocumentLineBuffer."Line Type" in [KVSKBADocumentLineType::StandardLine, KVSKBADocumentLineType::AlternativeLine] then begin
            GlobalHISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
            if CompanyInformation.HISHideVATInfoInDocLines then
                MasterDocFieldData.AddValueText(DocumentHeaderBuffer.GetLayout_DocLine_VATToken(), '');
        end;
        // Add Indentation/Level to Bundle/Subtotal Footer
        if DocumentHeaderBuffer."Report ID" = Report::KVSKBASalesQuote then
            if DocumentLineBuffer."Line Type" in [KVSKBADocumentLineType::SubtotalHeader, KVSKBADocumentLineType::BundleHeader, KVSKBADocumentLineType::SubtotalBundleFooter] then
                MasterDocFieldData.AddValueText('HISIndentation', Format(DocumentLineBuffer.Indentation));
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSKBAMasterDocumentWizard, OnAfterFillTemptable, '', false, false)]
    local procedure OnAfterFillTemptable(var KVSKBAMasterDocumentWizard: Record KVSKBAMasterDocumentWizard)
    begin
        if not KVSKBAMasterDocumentWizard.Get(Report::"KVSPSAUnposted Job - Shipment") then begin
            KVSKBAMasterDocumentWizard."Report ID" := Report::"KVSPSAUnposted Job - Shipment";
            KVSKBAMasterDocumentWizard.Insert();
        end;
        if not KVSKBAMasterDocumentWizard.Get(Report::"KVSPSAPosted Job - Shipment") then begin
            KVSKBAMasterDocumentWizard."Report ID" := Report::"KVSPSAPosted Job - Shipment";
            KVSKBAMasterDocumentWizard.Insert();
        end;
        if not KVSKBAMasterDocumentWizard.Get(Report::KVSKBASalesProformaCrMemo) then begin
            KVSKBAMasterDocumentWizard."Report ID" := Report::KVSKBASalesProformaCrMemo;
            KVSKBAMasterDocumentWizard.Insert();
        end;
    end;

    // General Printing Events
    [EventSubscriber(ObjectType::Codeunit, Codeunit::ReportManagement, OnAfterSubstituteReport, '', false, false)]
    local procedure OnAfterSubstituteReport(ReportId: Integer)
    var
        DocumentDispSingleInstance: Codeunit KVSKBADocDispSingleInstance;
    begin
        // Reset MasterDoc Settings
        if ReportId in [Report::"KVSPSAUnposted Job - Shipment", Report::"KVSPSAPosted Job - Shipment"] then
            DocumentDispSingleInstance.SetRequestPageAlreadyOpen(false);
        GlobalHISMasterDocSingleInstMgt.SetRequestPageInitialized(false);
    end;

}