codeunit 50060 "HISExt. Gen. Jnl.-Post Line"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnPostFixedAssetOnBeforeInsertGLEntry', '', false, false)]
    local procedure FillFAPostingTypeDimValueOnPostFixedAssetOnBeforeInsertGLEntry(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GenJournalLine: Record "Gen. Journal Line"; var GLEntry: Record "G/L Entry"; var IsHandled: Boolean; var TempFAGLPostBuf: Record "FA G/L Posting Buffer" temporary)
    begin
        if TempFAGLPostBuf."HISFA Posting Type Dim. Value" <> '' then
            GLEntry."HISFA Posting Type Dim. Value" := TempFAGLPostBuf."HISFA Posting Type Dim. Value";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterCalcPmtDiscPossible', '', false, false)]
    local procedure SetRemainingDiscPossibleOnPostGenJnlLine(GenJnlLine: Record "Gen. Journal Line"; var CVLedgEntryBuf: Record "CV Ledger Entry Buffer")
    begin
        // HIS087.dako++
        if GenJnlLine."HISRemainingPmt Disc. Possible" > 0 then
            CVLedgEntryBuf."Remaining Pmt. Disc. Possible" := GenJnlLine."HISRemainingPmt Disc. Possible" * (-1);
        if GenJnlLine."HISRemainingPmt Disc. Possible" < 0 then
            CVLedgEntryBuf."Remaining Pmt. Disc. Possible" := GenJnlLine."HISRemainingPmt Disc. Possible";
        // HIS087.dako--
    end;
}
