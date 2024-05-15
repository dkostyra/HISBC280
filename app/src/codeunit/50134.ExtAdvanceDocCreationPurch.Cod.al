codeunit 50134 HISExtAdvanceDocCreationPurch
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSADVAdvanceDocCreationPurch, OnAfterTransferAdvPlanToDocumentLine, '', false, false)]
    local procedure TransferAddFieldsOnAfterTransferAdvancePlanToDocumentLine(var DocumentLine: Record "Purchase Line"; AdvPlanLine: Record "KVSADVAdvance Planning Entry")
    begin
        DocumentLine."HISGuarantee Statement No." := AdvPlanLine."HISGuarantee Statement No.";
    end;
}