codeunit 50060 "HISExt. Gen. Jnl.-Post Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-17  stw     272          post FA Posting Type Dimension


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 12, 'OnPostFixedAssetOnBeforeInsertGLEntry', '', false, false)]
    local procedure FillFAPostingTypeDimValueOnPostFixedAssetOnBeforeInsertGLEntry(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GenJournalLine: Record "Gen. Journal Line"; var GLEntry: Record "G/L Entry"; var IsHandled: Boolean; var TempFAGLPostBuf: Record "FA G/L Posting Buffer" temporary)
    begin
        if TempFAGLPostBuf."HISFA Posting Type Dim. Value" <> '' then begin
            GLEntry."HISFA Posting Type Dim. Value" := TempFAGLPostBuf."HISFA Posting Type Dim. Value";
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 12, 'OnAfterCalcPmtDiscPossible', '', false, false)]
    local procedure SetRemainingDiscPossibleOnPostGenJnlLine(GenJnlLine: Record "Gen. Journal Line"; var CVLedgEntryBuf: Record "CV Ledger Entry Buffer")
    begin
        // HIS087.dako++
        if GenJnlLine."HISRemaining Pmt. Disc. Possible" > 0 then
            CVLedgEntryBuf."Remaining Pmt. Disc. Possible" := GenJnlLine."HISRemaining Pmt. Disc. Possible" * (-1);
        if GenJnlLine."HISRemaining Pmt. Disc. Possible" < 0 then
            CVLedgEntryBuf."Remaining Pmt. Disc. Possible" := GenJnlLine."HISRemaining Pmt. Disc. Possible";
        // HIS087.dako--
    end;
}

