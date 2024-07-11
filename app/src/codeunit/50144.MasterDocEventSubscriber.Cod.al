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
    begin
        // Add additional footer fields
        GlobalKVSKBADocumentTextTranslation.GetLanguage(DocHeaderBuffer."Language Code");

        Sender.AddCustomFieldValue('HISFooterText_Center1', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 1");
        Sender.AddCustomFieldValue('HISFooterText_Center2', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 2");
        Sender.AddCustomFieldValue('HISFooterText_Center3', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 3");
        Sender.AddCustomFieldValue('HISFooterText_Center4', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 4");
        Sender.AddCustomFieldValue('HISFooterText_Center5', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 5");
        Sender.AddCustomFieldValue('HISFooterText_Center6', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 6");
        Sender.AddCustomFieldValue('HISFooterText_Center7', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 7");
        Sender.AddCustomFieldValue('HISFooterText_Left5', GlobalKVSKBADocumentTextTranslation."HISFooter Text Left 5");
        Sender.AddCustomFieldValue('HISFooterText_Left6', GlobalKVSKBADocumentTextTranslation."HISFooter Text Left 6");
        Sender.AddCustomFieldValue('HISFooterText_Left7', GlobalKVSKBADocumentTextTranslation."HISFooter Text Left 7");
        Sender.AddCustomFieldValue('HISFooterText_Right5', GlobalKVSKBADocumentTextTranslation."HISFooter Text Right 5");
        Sender.AddCustomFieldValue('HISFooterText_Right6', GlobalKVSKBADocumentTextTranslation."HISFooter Text Right 6");
        Sender.AddCustomFieldValue('HISFooterText_Right7', GlobalKVSKBADocumentTextTranslation."HISFooter Text Right 7");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMasterDoc, OnBeforeInsertStaticDataItem, '', false, false)]
    local procedure OnBeforeInsertStaticDataItem(var Sender: Codeunit KVSKBAMasterDoc; var DocDataItemBuffer: Record KVSKBADocumentDataItemBuffer temporary);
    begin
        // Add additional static settings
        GlobalHISMasterDocSingleInstMgt.GetCompanyInfo(GlobalCompanyInformation);

        Sender.AddCustomFieldValue('HISLayoutVariant', Format(GlobalCompanyInformation.HISMasterDocLayoutVariant, 0, 2));
        Sender.AddCustomFieldValue('HISFooterVariant', Format(GlobalCompanyInformation.HISMasterDocFooterVariant, 0, 2));
        Sender.AddCustomFieldValue('HISMasterDocLogoPaddingLeft', Format(GlobalCompanyInformation.HISMasterDocLogoPaddingLeft) + 'mm');
    end;

}