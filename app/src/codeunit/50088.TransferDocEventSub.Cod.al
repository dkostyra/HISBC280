codeunit 50088 HISTransferDocEventSub
{
    [EventSubscriber(ObjectType::Report, Report::KVSPSACreateTransferDocFromPSP, KVSPSAOnAfterCopyPSAJobBudgetLineToTransferLine, '', false, false)]
    local procedure ValidateReceiptDateOnAfterCopyJobBudgetLine(var TransferLine: Record "Transfer Line"; var JobBudgetLine: Record "KVSPSA Job Budget Line")
    begin
        TransferLine.Validate("Receipt Date", JobBudgetLine."HISExpected Rcpt. Date");
    end;
}