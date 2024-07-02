codeunit 50116 "HISExt. Job Document Header"
{
    // TODO New PSA
    // [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Document Header", OnBeforePrint, '', false, false)]
    local procedure UpdateUnitCostAndWeightBeforePrint(var JobDocumentHeader: Record "KVSPSAJob Document Header")
    begin
        JobDocumentHeader.UpdateUnitCostAndWeight(true);
    end;

    [EventSubscriber(ObjectType::Page, Page::"KVSPSAJob Shipment", OnBeforeActionEvent, Print, false, false)]
    local procedure UpdateUnitCostAndWeightBeforeRelease(var Rec: Record "KVSPSAJob Document Header")
    begin
        Rec.TestField(Status, Enum::KVSPSAJobDocumentStatus::Open);
        Rec.UpdateUnitCostAndWeight(true);
    end;
}
