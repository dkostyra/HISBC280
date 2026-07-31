// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-23  AnMa    200191274   Erfassung von Rechnungen mit Skonto: neues Event

codeunit 50060 HISExtGenJnlPostLine
{
    /*
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterCalcPmtDiscPossible, '', false, false)]
    local procedure SetRemainingDiscPossibleOnPostGenJnlLine(GenJnlLine: Record "Gen. Journal Line"; var CVLedgEntryBuf: Record "CV Ledger Entry Buffer")
    begin
        if GenJnlLine."HISRemainingPmt Disc. Possible" > 0 then
            CVLedgEntryBuf."Remaining Pmt. Disc. Possible" := GenJnlLine."HISRemainingPmt Disc. Possible" * (-1);
        if GenJnlLine."HISRemainingPmt Disc. Possible" < 0 then
            CVLedgEntryBuf."Remaining Pmt. Disc. Possible" := GenJnlLine."HISRemainingPmt Disc. Possible";
    end;
    */

    [EventSubscriber(ObjectType::Table, Database::"Vendor Ledger Entry", 'OnAfterCopyVendLedgerEntryFromGenJnlLine', '', false, false)]
    local procedure VendorLedgerEntryOnAfterCopyFromGenJnlLine(var VendorLedgerEntry: Record "Vendor Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    var
        CustomRemainingPmtDisc: Decimal;
    begin
        if GenJournalLine."Document Type" <> GenJournalLine."Document Type"::Invoice then
            exit;

        if GenJournalLine."Account Type" <> GenJournalLine."Account Type"::Vendor then
            exit;

        CustomRemainingPmtDisc :=
            ApplyStandardSign(
                GenJournalLine."HISRemainingPmt Disc. Possible",
                VendorLedgerEntry."Remaining Pmt. Disc. Possible");

        VendorLedgerEntry."Remaining Pmt. Disc. Possible" :=
            CustomRemainingPmtDisc;
    end;

    local procedure ApplyStandardSign(NewAmount: Decimal; StandardAmount: Decimal): Decimal
    begin
        if StandardAmount < 0 then
            exit(-Abs(NewAmount));

        exit(Abs(NewAmount));
    end;
}
