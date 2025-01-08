codeunit 50116 "HISExt. Job Document Header"
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Document Header", KVSPSAOnBeforePrintDocument, '', false, false)]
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

    [EventSubscriber(ObjectType::Report, Report::KVSPSACreateJobShipmentFromPSP, KVSPSAOnSetFilterOnBeforeTempGlobalJobDocumentHeaderFindFirst, '', false, false)]
    local procedure "SetShipToFilterOnJobShipmentHeader"(var JobDocumentHeader: Record "KVSPSAJob Document Header"; JobBudgetLine: Record "KVSPSA Job Budget Line")
    begin
        IF JobBudgetLine."HISShip-to Customer No." <> '' then
            JobDocumentHeader.SetRange("HISShip-to Customer No.", JobBudgetLine."HISShip-to Customer No.");
        If JobBudgetLine."HISShip-to Customer Address" <> '' then
            JobDocumentHeader.SetRange("HISShip-to Customer Address", JobBudgetLine."HISShip-to Customer Address");
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSPSACreateJobShipmentFromPSP, KVSPSAOnBeforeModifyGlobalJobDocumentHeaderOnCreateJobDocumentHeader, '', false, false)]
    local procedure "HandleShippingAddressfromBudgetLine"(var JobDocumentHeader: Record "KVSPSAJob Document Header"; JobBudgetLine: Record "KVSPSA Job Budget Line")

    begin
        if (JobBudgetLine."HISShip-to Customer No." <> '') then
            JobDocumentHeader.Validate("HISShip-to Customer No.", JobBudgetLine."HISShip-to Customer No.");
        if JobBudgetLine."HISShip-to Customer Address" <> '' then
            JobDocumentHeader.Validate("HISShip-to Customer Address", JobBudgetLine."HISShip-to Customer Address");
    end;


}
