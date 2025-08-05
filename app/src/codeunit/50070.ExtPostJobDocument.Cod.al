codeunit 50070 "HISExt. Post Job Document"
{
    Permissions = tabledata "Post. Job Shipment Pallet Line" = ri;

    local procedure TransferJobShipmentPalletLines(var JobDocumentHeaderVar: Record "KVSPSAJob Document Header"; var PostedJobDocumentHeaderVar: Record KVSPSAPostedJobDocumentHeader; PerformAllPar: Boolean)
    var
        JobShipmentPalletLine: Record "HISJob Shipment Pallet Line";
        PostJobShipmentPalletLine: Record "Post. Job Shipment Pallet Line";
    begin
        // Transfer Job Shipment Pallet Line
        JobShipmentPalletLine.Reset();
        case JobDocumentHeaderVar."Document Type" of
            JobDocumentHeaderVar."Document Type"::"Internal Job Order":
                JobShipmentPalletLine.SetRange("Document Type", JobShipmentPalletLine."Document Type"::"Internal Job Order");
            JobDocumentHeaderVar."Document Type"::"Job Shipment":
                JobShipmentPalletLine.SetRange("Document Type", JobShipmentPalletLine."Document Type"::"Job Shipment");
        end;
        JobShipmentPalletLine.SetRange("Document No.", JobDocumentHeaderVar."No.");
        if not JobShipmentPalletLine.FindSet(false) then
            exit;

        repeat
            PostJobShipmentPalletLine.Init();
            PostJobShipmentPalletLine.TransferFields(JobShipmentPalletLine);
            PostJobShipmentPalletLine."Document No." := PostedJobDocumentHeaderVar."No.";
            PostJobShipmentPalletLine.Insert();
        until JobShipmentPalletLine.Next() = 0;

        if PerformAllPar then
            JobShipmentPalletLine.DeleteAll();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAPost Job Document", KVSPSAOnAfterInsertedPostedLines, '', false, false)]
    local procedure TransferJobShipmentPalletLinesAfterInsertedPostedLines(var JobDocumentHeader: Record "KVSPSAJob Document Header"; var PostedJobDocumentHeader: Record KVSPSAPostedJobDocumentHeader; PerformAll: Boolean)
    begin
        TransferJobShipmentPalletLines(JobDocumentHeader, PostedJobDocumentHeader, PerformAll);
    end;
}
