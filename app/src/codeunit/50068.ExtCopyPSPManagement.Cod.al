
// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-05-28  AnMa    200187122   Kreditorenartikelnummern aus Projekt werden nicht auf Einkaufsbestellung gedruckt
codeunit 50068 HISExtCopyPSPManagement
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSACopy PSP Management", KVSPSAOnAfterCopyPSPLineFieldsOnPSPCopy, '', false, false)]
    local procedure CopyMyFieldsAfterCopyPSPLineFieldsOnPSPCopy(var FromJobPSPLine: Record KVSPSAJobPSPLine; var ToJobPSPLine: Record KVSPSAJobPSPLine)
    var
        FromJobLoc: Record Job;
        ToJobLoc: Record Job;
        WorkPackageLoc: Record "KVSPSAWork Package";
    begin
        FromJobPSPLine.TestField("Job No.");
        ToJobPSPLine.TestField("Job No.");

        if FromJobPSPLine."Job No." <> ToJobPSPLine."Job No." then begin
            ToJobPSPLine.HISFCOverheadLevel1LCY := 0;
            ToJobPSPLine.HISFCOverheadLevel2LCY := 0;
            ToJobPSPLine.HISFCAdministrationOhLCY := 0;
            ToJobPSPLine.HISFCSalesOverheadLCY := 0;
            ToJobPSPLine.HISFCRiskOverheadLCY := 0;
            ToJobPSPLine.HISFCInterestOverheadLCY := 0;
            ToJobPSPLine.HISFCTotalCostWithOhL1LCY := 0;
            ToJobPSPLine.HISFCTotalCostWithOhL2LCY := 0;
            ToJobPSPLine.HISQuantityFC := 0;
            ToJobPSPLine.HISTotalCostLCYFC := 0;
            ToJobPSPLine.HISTotalPriceLCYFC := 0;
        end;

        FromJobLoc.Get(FromJobPSPLine."Job No.");
        ToJobLoc.Get(ToJobPSPLine."Job No.");

        if ToJobLoc."HISOutline Agreement No." <> FromJobLoc."HISOutline Agreement No." then
            if ToJobPSPLine.HISOutlineAgreementPerformance then
                ToJobPSPLine."HISOutline Agreement No." := ToJobLoc."HISOutline Agreement No."
            else
                ToJobPSPLine."HISOutline Agreement No." := '';

        if (ToJobPSPLine.Type = ToJobPSPLine.Type::"Work Package") and
           (ToJobPSPLine."No." <> '')
        then begin
            WorkPackageLoc.Get(ToJobPSPLine."No.");
            ToJobPSPLine.HISAddendum := WorkPackageLoc.HISAddendum;
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSPSACreatePurchaseDocFromPSP, KVSPSAOnAfterCopyPSAJobBudgetLineToPurchLine, '', false, false)]
    local procedure KVSPSACreatePurchaseDocFromPSP_KVSPSAOnAfterCopyPSAJobBudgetLineToPurchLine(var PurchaseLine: Record "Purchase Line"; var JobBudgetLine: Record "KVSPSA Job Budget Line"; GlobalCreateJobPurchParameters: Record KVSPSACreateJobPurchParameters temporary)
    var
        PurchHeader: Record "Purchase Header";
    begin
        if not PurchHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.") then
            exit;
        PurchaseLine."HISCustomer Reference" := JobBudgetLine."HISCustomer Reference";
        if PurchHeader."HISCustomer Reference" = '' then begin
            PurchHeader."HISCustomer Reference" := JobBudgetLine."HISCustomer Reference";
            PurchHeader.Modify();
        end;
        // Start HIS Ticket#200187122
        // PurchaseLine."Vendor Item No." := JobBudgetLine."HISVendor Item No.";
        // Stop HIS Ticket#200187122

        // Start HIS Ticket#200189875 
        if JobBudgetLine."HISRequested Receipt Date" <> 0D then
            PurchaseLine.Validate("Requested Receipt Date", JobBudgetLine."HISRequested Receipt Date")
        else
            // Stop HIS Ticket#200189875 
            PurchaseLine.Validate("Requested Receipt Date", JobBudgetLine."Starting Date");

        if JobBudgetLine."HISExpected Rcpt. Date" <> 0D then
            PurchaseLine.Validate("Expected Receipt Date", JobBudgetLine."HISExpected Rcpt. Date");

        PurchaseLine."HISCauser of Demand" := JobBudgetLine."HISCauser of Demand";
        if JobBudgetLine.HISShipmentMethodCode <> '' then begin
            PurchHeader.Validate("Shipment Method Code", JobBudgetLine.HISShipmentMethodCode);
            PurchHeader.Modify();
        end;
        // Start HIS Ticket#200187122
        if JobBudgetLine."HISVendor Item No." <> '' then
            PurchaseLine."Vendor Item No." := JobBudgetLine."HISVendor Item No.";
        PurchaseLine.Modify(false);
        // Stop HIS Ticket#200187122
    end;
}
