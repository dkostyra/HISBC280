codeunit 50073 "Ext. Release Purchase Document"
{
    var
        C_KVS_NoPermissionsForReleaseErr: Label 'You have no permission to release this document.';
        HIS_txt_RemPmtDisc: Label 'The entered value %1 for "Remaining Pmt. Disc. possible" is higher than Payment Discount %2. ';

    local procedure CheckRemainPmtDiscount(pPurchHeader: Record "Purchase Header")
    var
        Currency: Record Currency;
        AmountRoundingPrecision: Decimal;
        OrigPmtDiscPossible: Decimal;
    begin
        // HIS087.dako++
        if pPurchHeader.HISRemainingPmtDiscPossible = 0 then
            exit;
        if pPurchHeader."Currency Code" = '' then begin
            Currency.InitRoundingPrecision();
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnCodeOnAfterCheck, '', false, false)]
    local procedure CheckCodeOnAfterCheck(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var LinesWereModified: Boolean)
    var
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
        ExtPurchaseHeaderLoc: Codeunit "HISExt. Purchase Header";
        HISManagementLoc: Codeunit "HIS Management";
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnBeforePerformManualCheckAndRelease, '', false, false)]
    local procedure CheckUserAllowanceBeforePerformManualCheckAndRelease(var PurchHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        UserSetupLoc: Record "User Setup";
    begin
        // Start HIS017.dko
        UserSetupLoc.Get(UserId);
        case PurchHeader."Document Type" of
            PurchHeader."Document Type"::Order:

                if not UserSetupLoc."HISAllow Purch. Order Release" then
                    Error(C_KVS_NoPermissionsForReleaseErr);
            PurchHeader."Document Type"::Invoice, PurchHeader."Document Type"::"Credit Memo":

                if not UserSetupLoc.HISAllowPurchInvoiceRelease then
                    Error(C_KVS_NoPermissionsForReleaseErr);
        end;//CASE
        // Stop HIS017.dko
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnCodeOnBeforeModifyHeader, '', false, false)]
    local procedure FillAwfAmountCodeOnBeforeModifyHeader(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    begin
        // HIS060.dako++
        PurchaseHeader.CalcFields(Amount);
        PurchaseHeader."HISaWF Amount" := PurchaseHeader.Amount;
        // HIS060.dako--
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSKBAMandatoryFieldsLib", OnBeforeCheckMandatoryFields, '', false, false)]
    local procedure SkipCheckOnBeforeCheckMandatoryFields(RecRef: RecordRef; DocType: Enum KVSKBAIntegerAsEnum; DocNo: Code[20]; var Handled: Boolean; var ReturnValue: Boolean)
    var
        PurchaseHeader: Record "Purchase Header";
        EnumAssignmentManagement: Codeunit KVSKBAEnumAssignmentManagement;
    begin
        if RecRef.Number in [Database::"Purchase Header", Database::"Purchase Line"] then begin
            PurchaseHeader.SetLoadFields(HISFinishEntry);
            if PurchaseHeader.Get(EnumAssignmentManagement.GetPurchaseDocumentTypefromIntegerAsEnum(DocType), DocNo) then
                if PurchaseHeader.HISFinishEntry then begin
                    Handled := true;
                    ReturnValue := true;
                end;
        end;
    end;

}
