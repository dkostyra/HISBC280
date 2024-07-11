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
        // Add Footer fields
        GlobalHISMasterDocSingleInstMgt.GetCompanyInfo(GlobalCompanyInformation);
        GlobalKVSKBADocumentTextTranslation.GetLanguage(DocHeaderBuffer."Language Code");

        Sender.AddCustomFieldValue('HISLayoutVariant', Format(GlobalCompanyInformation.HISMasterDocLayoutVariant, 0, 2));
        Sender.AddCustomFieldValue('HISFooterVariant', Format(GlobalCompanyInformation.HISMasterDocFooterVariant, 0, 2));
        Sender.AddCustomFieldValue('HISMasterDocLogoPaddingLeft', Format(GlobalCompanyInformation.HISMasterDocLogoPaddingLeft) + 'mm');

        Sender.AddCustomFieldValue('HISFooterTextCenter1', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 1");
        Sender.AddCustomFieldValue('HISFooterTextCenter2', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 2");
        Sender.AddCustomFieldValue('HISFooterTextCenter3', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 3");
        Sender.AddCustomFieldValue('HISFooterTextCenter4', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 4");
        Sender.AddCustomFieldValue('HISFooterTextCenter5', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 5");
        Sender.AddCustomFieldValue('HISFooterTextCenter6', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 6");
        Sender.AddCustomFieldValue('HISFooterTextCenter7', GlobalKVSKBADocumentTextTranslation."HISFooter Text Center 7");
        Sender.AddCustomFieldValue('HISFooterTextLeft5', GlobalKVSKBADocumentTextTranslation."HISFooter Text Left 5");
        Sender.AddCustomFieldValue('HISFooterTextLeft6', GlobalKVSKBADocumentTextTranslation."HISFooter Text Left 6");
        Sender.AddCustomFieldValue('HISFooterTextLeft7', GlobalKVSKBADocumentTextTranslation."HISFooter Text Left 7");
        Sender.AddCustomFieldValue('HISFooterTextRight5', GlobalKVSKBADocumentTextTranslation."HISFooter Text Right 5");
        Sender.AddCustomFieldValue('HISFooterTextRight6', GlobalKVSKBADocumentTextTranslation."HISFooter Text Right 6");
        Sender.AddCustomFieldValue('HISFooterTextRight7', GlobalKVSKBADocumentTextTranslation."HISFooter Text Right 7");
    end;
}