codeunit 50145 HISSalesQuoteEventSub
{
    // MasterDoc Sales Quote Event Subscriber

    var
        KVSKBADocumentLineFormat: Record KVSKBADocumentLineFormat;
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;

    // Document Header 

    [EventSubscriber(ObjectType::Report, Report::KVSKBASalesQuote, 'OnBeforeAddDocHeader', '', false, false)]
    local procedure OnBeforeAddDocHeader(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Sales Header"; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Update/Init document info
        HISMasterDocSingleInstMgt.InitDocumentInfo();
    end;
}