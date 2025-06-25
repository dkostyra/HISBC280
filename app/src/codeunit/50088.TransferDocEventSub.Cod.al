codeunit 50088 HISTransferDocEventSub
{
    [EventSubscriber(ObjectType::Report, Report::KVSPSACreateTransferDocFromPSP, KVSPSAOnAfterCopyPSAJobBudgetLineToTransferLine, '', false, false)]
    local procedure ValidateReceiptDateOnAfterCopyJobBudgetLine(var TransferLine: Record "Transfer Line"; var JobBudgetLine: Record "KVSPSA Job Budget Line")
    var
        TransferHeader: Record "Transfer Header";
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
    begin
        if not TransferHeader.Get(TransferLine."Document No.") then
            exit;

        if not SingleInstanceMgt.GetTransferHeaderExists() then begin
            TransferHeader."Receipt Date" := JobBudgetLine."HISExpected Rcpt. Date";
            SingleInstanceMgt.SetTransferHeaderExists(true);
        end;
        TransferLine.Validate("Receipt Date", JobBudgetLine."HISExpected Rcpt. Date");
        TransferLine."HISShip-to Customer No." := JobBudgetLine."HISShip-to Customer No.";
        TransferLine."HISShip-to Address Code" := JobBudgetLine."HISShip-to Customer Address";
        TransferLine."HISKVSPSATo-Do No." := JobBudgetLine."To-Do No.";
    end;
}