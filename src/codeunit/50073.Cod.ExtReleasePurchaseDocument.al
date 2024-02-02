codeunit 50073 "Ext. Release Purchase Document"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS017  2019-11-04  DAKO    100044966   Check Permission for Document Release
    // 002 HIS060  2020-02-06  DAKO    100050268   Fill "aWF Amount"
    // 003 HIS087  2020-05-27  DAKO    100054960   New Function "CheckRemainPmtDiscount"
    // 004 HIS220  2021-03-04  DAKO    200044362   Check min. Order Value


    trigger OnRun()
    begin
    end;

    var
        HIS_txt_RemPmtDisc: Label 'The entered value %1 for "Remaining Pmt. Disc. possible" is higher than Payment Discount %2. ';
        C_KVS_NoPermissionsForReleaseErr: Label 'You have no permission to release this document.';

    [EventSubscriber(ObjectType::Codeunit, 415, 'OnCodeOnAfterCheck', '', false, false)]
    local procedure CheckCodeOnAfterCheck(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var LinesWereModified: Boolean)
    var
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
        HISManagementLoc: Codeunit "HIS Management";
        ExtPurchaseHeaderLoc: Codeunit "HISExt. Purchase Header";
    begin
        // HIS087.dako++
        CheckRemainPmtDiscount(PurchaseHeader);
        // HIS087.dako--
        // HIS218.DAKO++
        ExtPurchaseHeaderLoc.CheckPostingGroupsForInvoice(PurchaseHeader);
        // HIS218.DAKO--
        // HIS220.DAKO++
        if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Order then begin
            PurchasesPayablesSetupLoc.Get();
            if PurchasesPayablesSetupLoc."HISCheck Min. Order Value" = PurchasesPayablesSetupLoc."HISCheck Min. Order Value"::Release then
                HISManagementLoc.CheckMinOrderValue(PurchaseHeader);
        end;
        // HIS22.DAKO--
    end;

    [EventSubscriber(ObjectType::Codeunit, 415, 'OnCodeOnBeforeModifyHeader', '', false, false)]
    local procedure FillAwfAmountCodeOnBeforeModifyHeader(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    begin
        // HIS060.dako++
        PurchaseHeader.CalcFields(Amount);
        PurchaseHeader."HISaWF Amount" := PurchaseHeader.Amount;
        // HIS060.dako--
    end;

    [EventSubscriber(ObjectType::Codeunit, 415, 'OnBeforePerformManualCheckAndRelease', '', false, false)]
    local procedure CheckUserAllowanceBeforePerformManualCheckAndRelease(var PurchHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        UserSetupLoc: Record "User Setup";
    begin
        // Start HIS017.dko
        UserSetupLoc.Get(UserId);
        case PurchHeader."Document Type" of
            PurchHeader."Document Type"::Order:
                begin
                    if not UserSetupLoc."HISAllow Purch. Order Release" then
                        Error(C_KVS_NoPermissionsForReleaseErr);
                end;
            PurchHeader."Document Type"::Invoice, PurchHeader."Document Type"::"Credit Memo":
                begin
                    if not UserSetupLoc."HISAllow Purch. Invoice Release" then
                        Error(C_KVS_NoPermissionsForReleaseErr);
                end;
        end;//CASE
        // Stop HIS017.dko
    end;

    local procedure CheckRemainPmtDiscount(pPurchHeader: Record "Purchase Header")
    var
        OrigPmtDiscPossible: Decimal;
        Currency: Record Currency;
        AmountRoundingPrecision: Decimal;
    begin
        // HIS087.dako++
        if pPurchHeader.HISRemainingPmtDiscPossible = 0 then
            exit;
        if pPurchHeader."Currency Code" = '' then begin
            Currency.InitRoundingPrecision;
            AmountRoundingPrecision := Currency."Amount Rounding Precision";
        end else begin
            Currency.Get(pPurchHeader."Currency Code");
            AmountRoundingPrecision := Currency."Amount Rounding Precision";
        end;

        pPurchHeader.CalcFields("Amount Including VAT");
        OrigPmtDiscPossible :=
                Round(
                  pPurchHeader."Amount Including VAT" * pPurchHeader."Payment Discount %" / 100, AmountRoundingPrecision);
        if Abs(OrigPmtDiscPossible) < Abs(pPurchHeader.HISRemainingPmtDiscPossible) then
            Error(HIS_txt_RemPmtDisc, pPurchHeader.HISRemainingPmtDiscPossible, OrigPmtDiscPossible);
        // HIS087.dako--
    end;
}

