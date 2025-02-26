codeunit 50072 HISExtKVSPSAJobTransferLine
{

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobTransferLine, KVSPSAOnAfterFoundActivePsplineInCopyFieldsFromJnlLineToLedgEntry, '', false, false)]
    local procedure TransferOutlineAgreementNo(var JobLedgerEntry: Record "Job Ledger Entry"; var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobLedgerEntry."HISOutline Agreement No." := JobPSPLine."HISOutline Agreement No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobTransferLine, KVSPSAOnAfterCopyFieldsFromZDELineToJobJnlLine, '', false, false)]
    local procedure TransferGenProdPostGrpFromWorkPackageToJournalLine(var JobJournalLine: Record "Job Journal Line")
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        IF not WorkPackage.GET(JobJournalLine."KVSPSAWork Package Code") Then
            exit;

        IF WorkPackage."HISGen. Prod. Posting Group" <> '' THEN
            JobJournalLine."Gen. Prod. Posting Group" := WorkPackage."HISGen. Prod. Posting Group";
    end;


    [EventSubscriber(ObjectType::Report, Report::"KVSPSACreateTransferDocFromPSP", KVSPSAOnAfterCopyPSAJobBudgetLineToTransferLine, '', false, false)]
    local procedure SetShipToAddressFromBudgetLineInTransferHeader(TransferLine: Record "Transfer Line"; JobBudgetLine: Record "KVSPSA Job Budget Line")
    var
        TransferHeader: Record "Transfer Header";
        ErrDifferentAddress: Label 'It is not allowed to select Budget Lines with different Ship-to Address';
    begin
        if not TransferHeader.Get(TransferLine."Document No.") then
            exit;
        if JobBudgetLine."HISShip-to Customer No." = '' then
            exit;

        If TransferHeader."HISShip-to Customer No." <> '' then
            if TransferHeader."HISShip-to Customer No." <> JobBudgetLine."HISShip-to Customer No." then
                Error(ErrDifferentAddress);

        if TransferHeader."HISShip-to Customer Address" <> '' then
            if TransferHeader."HISShip-to Customer Address" <> JobBudgetLine."HISShip-to Customer Address" then
                Error(ErrDifferentAddress);

        TransferHeader.Validate("HISShip-to Customer No.", JobBudgetLine."HISShip-to Customer No.");
        if JobBudgetLine."HISShip-to Customer Address" <> '' then
            TransferHeader.VALIDATE("HISShip-to Customer Address", JobBudgetLine."HISShip-to Customer Address");
        TransferHeader.Modify();
    end;


}
