codeunit 50070 "HISExt. Post Job Document"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     932          Transfer pallet lines to posted document

    Permissions = TableData "Post. Job Shipment Pallet Line" = ri;

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 5025921, KVSPSAOnAfterInsertedPostedLines, '', false, false)]
    local procedure TransferJobShipmentPalletLinesAfterInsertedPostedLines(var JobDocumentHeader: Record "KVSPSAJob Document Header"; var PostedJobDocumentHeader: Record KVSPSAPostedJobDocumentHeader; PerformAll: Boolean)
    begin
        TransferJobShipmentPalletLines(JobDocumentHeader, PostedJobDocumentHeader, PerformAll);
    end;

    local procedure TransferJobShipmentPalletLines(var JobDocumentHeaderVar: Record "KVSPSAJob Document Header"; var PostedJobDocumentHeaderVar: Record KVSPSAPostedJobDocumentHeader; PerformAllPar: Boolean)
    var
        JobShipmentPalletLine: Record "HISJob Shipment Pallet Line";
        PostJobShipmentPalletLine: Record "Post. Job Shipment Pallet Line";
    begin
        // Transfer Job Shipment Pallet Line
        JobShipmentPalletLine.Reset;
        JobShipmentPalletLine.SetRange("Document Type", JobDocumentHeaderVar."Document Type");
        JobShipmentPalletLine.SetRange("Document No.", JobDocumentHeaderVar."No.");
        if not JobShipmentPalletLine.FindSet then begin
            exit;
        end;

        repeat
            PostJobShipmentPalletLine.Init;
            PostJobShipmentPalletLine.TransferFields(JobShipmentPalletLine);
            PostJobShipmentPalletLine."Document No." := PostedJobDocumentHeaderVar."No.";
            PostJobShipmentPalletLine.Insert(false);
        until JobShipmentPalletLine.Next = 0;

        if PerformAllPar then begin
            JobShipmentPalletLine.DeleteAll;
        end;
    end;
}

