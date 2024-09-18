codeunit 50148 HISSalesInvoiceEventSub
{
    // MasterDoc Sales Quote Event Subscriber

    var
        KVSKBADocumentLineFormat: Record KVSKBADocumentLineFormat;
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;

    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, 'OnBeforeAddDocHeader', '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Sales Invoice Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesInvoice, 'OnDocFooterFinished', '', false, false)]
    local procedure OnDocFooterFinished(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Add Certificate Picture, if defined 
        HISMasterDocReportMgt.AddCertificatePicture(DocumentHeaderBuffer, MasterDoc)
    end;
}