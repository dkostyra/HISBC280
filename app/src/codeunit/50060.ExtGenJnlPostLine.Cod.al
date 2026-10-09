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
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforeInitGenJnlLineAmountFieldsFromTotalPurchLine, '', false, false)]
    local procedure "Purch.-Post_OnBeforeInitGenJnlLineAmountFieldsFromTotalPurchLine"(var GenJnlLine: Record "Gen. Journal Line"; var PurchHeader: Record "Purchase Header"; var TotalPurchLine2: Record "Purchase Line"; var TotalPurchLineLCY2: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        if PurchHeader.HISRemainingPmtDiscPossible = 0 then
            exit;
        GenJnlLine."HISRemainingPmt Disc. Possible" := PurchHeader.HISRemainingPmtDiscPossible;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnBeforeVendLedgEntryInsert, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnBeforeVendLedgEntryInsert"(var VendorLedgerEntry: Record "Vendor Ledger Entry"; var GenJournalLine: Record "Gen. Journal Line"; GLRegister: Record "G/L Register")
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
        if CustomRemainingPmtDisc = 0 then
            exit;
        VendorLedgerEntry."Remaining Pmt. Disc. Possible" :=
            CustomRemainingPmtDisc;
    end;

    local procedure ApplyStandardSign(NewAmount: Decimal; StandardAmount: Decimal): Decimal
    begin
        if StandardAmount <= 0 then
            exit(-Abs(NewAmount));

        exit(Abs(NewAmount));
    end;
}
