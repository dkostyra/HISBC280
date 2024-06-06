codeunit 50060 HISExtGenJnlPostLine
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterCalcPmtDiscPossible, '', false, false)]
    local procedure SetRemainingDiscPossibleOnPostGenJnlLine(GenJnlLine: Record "Gen. Journal Line"; var CVLedgEntryBuf: Record "CV Ledger Entry Buffer")
    begin
        if GenJnlLine."HISRemainingPmt Disc. Possible" > 0 then
            CVLedgEntryBuf."Remaining Pmt. Disc. Possible" := GenJnlLine."HISRemainingPmt Disc. Possible" * (-1);
        if GenJnlLine."HISRemainingPmt Disc. Possible" < 0 then
            CVLedgEntryBuf."Remaining Pmt. Disc. Possible" := GenJnlLine."HISRemainingPmt Disc. Possible";
    end;
}
