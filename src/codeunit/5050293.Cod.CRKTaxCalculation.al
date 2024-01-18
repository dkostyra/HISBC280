codeunit 5050293 "HISCRK Tax Calculation"
{
    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    [Scope('Internal')]
    procedure TaxCalculationForAccount(pAccountNo: Code[20]; var pAllowance: Decimal; var pTaxFlat: Decimal; var pTaxNormal: Decimal; var pTempDetailedTaxBuffer: Record "CRK Posting Buffer" temporary)
    var
        lPartAccountLine: Record "CRK Part Account Line";
        lPostedPartAccountLine: Record "CRK Posted Part Account Line";
        lTESetup: Record "CRK Setup";
        lBufferAmount: Decimal;
        lTravelOld: Code[20];
        lAmount2: Decimal;
        lDifference1: Decimal;
        lDifference2: Decimal;
        lTaxNormalCache: Decimal;
        lTaxFlatCache: Decimal;
        lPayType1: Code[20];
        lPayType2: Code[20];
        lDec1: Decimal;
        lDec2: Decimal;
        lIsPostedAccount: Boolean;
        lEntryNo: Integer;
        lIsCreditMemo: Boolean;
    begin
        pAllowance := 0;
        pTaxFlat := 0;
        pTaxNormal := 0;

        lTESetup.Get();
        lIsPostedAccount := AccountNoIsPostedAccount(pAccountNo);
        lIsCreditMemo := AccountNoIsCreditMemo(pAccountNo);
        if lIsPostedAccount then begin
            lPostedPartAccountLine.SetRange("Account No.", pAccountNo);
            if lPostedPartAccountLine.FindSet() then
                repeat
                    lPartAccountLine.TransferFields(lPostedPartAccountLine);
                    BuildUpBuffer(lPartAccountLine, lIsPostedAccount, lIsCreditMemo, pTempDetailedTaxBuffer, lEntryNo);
                until lPostedPartAccountLine.Next() = 0;
        end else begin
            lPartAccountLine.SetRange("Account No.", pAccountNo);
            if lPartAccountLine.FindSet() then
                repeat
                    BuildUpBuffer(lPartAccountLine, lIsPostedAccount, lIsCreditMemo, pTempDetailedTaxBuffer, lEntryNo);
                until lPartAccountLine.Next() = 0;
        end;

        if pTempDetailedTaxBuffer.FindSet() then
            repeat
                pAllowance += pTempDetailedTaxBuffer."Taxfree not Utilised";
                pTaxFlat += pTempDetailedTaxBuffer."Tax Flat";
                pTaxNormal += pTempDetailedTaxBuffer."Tax Regular";
            until pTempDetailedTaxBuffer.Next() = 0;

        //wozu wird dieser nächste Kram benötigt?
        //lTaxFlatCache := pTaxFlat;
        //lTaxNormalCache := pTaxNormal;
        //ReCalculation(pAccountNo,pTaxFlat,pTaxNormal,lDifference1,lDifference2,lPayType1,lPayType2,lDec1,lDec2);
        //pTaxFlat := lTaxFlatCache + lDifference1;
        //pTaxNormal := lTaxNormalCache + lDifference2;
    end;

    [Scope('Internal')]
    procedure ReCalculation(pAccountNo: Code[20]; var pTaxFlatRecalculation: Decimal; var pTaxNormalRecalculation: Decimal; var pTaxFlatDifference: Decimal; var pTaxNormalDifference: Decimal; var pPayType1: Code[20]; var pPayType2: Code[20]; var pTax: Decimal; var pPayamount: Decimal)
    var
        lAccount: Record "CRK Account";
        lPartAccountLine: Record "CRK Part Account Line";
        lPostedPartAccountLine: Record "CRK Posted Part Account Line";
        lVouchType: Record "CRK Voucher Type";
        lTaxFlat: Decimal;
    begin
        pTax := 0;
        pPayamount := 0;

        if lAccount.Get(pAccountNo) then begin
            lPartAccountLine.SetRange("Account No.", pAccountNo);
            if lPartAccountLine.FindSet() then
                repeat
                    if lVouchType.Get(lPartAccountLine."Voucher Type") then
                        if lVouchType."100% Rule" then begin
                            pTax += lPartAccountLine."Tax Free Amount (LCY)";
                            pPayamount += lPartAccountLine."Total Amount (LCY)";
                            if lVouchType."Pay Type Tax Regular" <> '' then
                                pPayType1 := lVouchType."Pay Type Tax Regular";
                            if lVouchType."Pay Type Tax Flat" <> '' then
                                pPayType2 := lVouchType."Pay Type Tax Flat";
                        end;
                until lPartAccountLine.Next() = 0;
        end else begin
            lPostedPartAccountLine.SetRange("Account No.", pAccountNo);
            if lPostedPartAccountLine.FindSet() then
                repeat
                    if lVouchType.Get(lPostedPartAccountLine."Voucher Type") then
                        if lVouchType."100% Rule" then begin
                            pTax += lPostedPartAccountLine."Tax Free Amount (LCY)";
                            pPayamount += lPostedPartAccountLine."Total Amount (LCY)";
                            if lVouchType."Pay Type Tax Regular" <> '' then
                                pPayType1 := lVouchType."Pay Type Tax Regular";
                            if lVouchType."Pay Type Tax Flat" <> '' then
                                pPayType2 := lVouchType."Pay Type Tax Flat";
                        end;
                until lPostedPartAccountLine.Next() = 0;
        end;

        if pPayamount >= pTax * 2 then
            lTaxFlat := pTax
        else
            lTaxFlat := pPayamount - pTax;
        if lTaxFlat > 0 then begin
            pTaxFlatDifference := lTaxFlat - pTaxFlatRecalculation;
            pTaxNormalDifference := pTaxFlatRecalculation - lTaxFlat;
            pTaxNormalRecalculation := pTaxNormalRecalculation - pTaxNormalDifference;
            if pTaxNormalRecalculation < 0 then begin
                pTaxNormalDifference := pTaxNormalDifference - pTaxNormalRecalculation;
                pTaxFlatDifference := pTaxFlatDifference + pTaxNormalRecalculation;
                pTaxNormalRecalculation := 0;
            end;
            pTaxFlatRecalculation := pTaxFlatRecalculation - pTaxNormalDifference;
        end;
    end;

    [Scope('Internal')]
    procedure FillTempTableWages(var Paymentamount: Decimal; var ProposedPayType: Code[20]; var Paytext: Text[50]; var PayEmployer: Code[20]; var JournalBatch: Code[20]; var "JobNo.": Code[20]; var Postdate: Date; var Temptablewages: Record "CRK Posting Buffer")
    var
        TESetup: Record "CRK Setup";
        Taxfree: Decimal;
    begin
        Temptablewages.FindLast;
        Temptablewages.Type := Temptablewages.Type::Payroll;
        Temptablewages.Account := PayEmployer;
        Temptablewages."Bal. Account Type" := Temptablewages."Bal. Account Type"::Payroll;
        Temptablewages."Bal. Account No." := ProposedPayType;
        Temptablewages."Global Dimension 1 Code" := '';
        Temptablewages."Global Dimension 2 Code" := '';
        Temptablewages."Job No." := '';
        Temptablewages."TE-Voucher Type" := '';
        Taxfree := Paymentamount;
        Temptablewages.SetRange(Account, Temptablewages.Account);
        Temptablewages.SetRange("Bal. Account Type", Temptablewages."Bal. Account Type");
        Temptablewages.SetRange("Bal. Account No.", Temptablewages."Bal. Account No.");
        Temptablewages.SetRange("Global Dimension 1 Code", Temptablewages."Global Dimension 1 Code");
        Temptablewages.SetRange("Global Dimension 2 Code", Temptablewages."Global Dimension 2 Code");
        Temptablewages.SetRange("Job No.", Temptablewages."Job No.");
        Temptablewages.SetRange("TE-Voucher Type", Temptablewages."TE-Voucher Type");
        Temptablewages.SetRange("Purchase Posting Type", Temptablewages."Purchase Posting Type");
        Temptablewages.SetRange("Business Posting Group", Temptablewages."Business Posting Group");
        Temptablewages.SetRange("Product Posting Group", Temptablewages."Product Posting Group");
        Temptablewages.SetRange("VAT Business Posting Group", Temptablewages."VAT Business Posting Group");
        Temptablewages.SetRange("VAT Product Posting Group", Temptablewages."VAT Product Posting Group");
        Temptablewages.SetRange("Reason Code", Temptablewages."Reason Code");
        Temptablewages.SetRange(Summary, Temptablewages.Summary);
        Temptablewages.SetRange("Dimension No.", Temptablewages."Dimension No.");
        Temptablewages.SetRange("Payed By", Temptablewages."Payed By");
        Temptablewages.SetRange("Tax Clearance", Temptablewages."Tax Clearance");

        if Temptablewages.FindFirst then
            Temptablewages."Total Amount" := Temptablewages."Total Amount" + Taxfree
        else begin
            Temptablewages."Entry No." := Temptablewages."Entry No." + 1;
            Temptablewages."Total Amount" := Taxfree;
            Temptablewages.Insert;
        end;
        Temptablewages.Modify;
    end;

    local procedure "-- local Functions"()
    begin
    end;

    local procedure AccountNoIsPostedAccount(pAccountNo: Code[20]) rIsPosted: Boolean
    var
        lAccount: Record "CRK Account";
        lPostedAccount: Record "CRK Posted Account";
    begin
        rIsPosted := false;
        if lAccount.Get(pAccountNo) then
            exit;
        rIsPosted := lPostedAccount.Get(pAccountNo);
    end;

    local procedure AccountNoIsCreditMemo(pAccountNo: Code[20]) rIsCreditMemo: Boolean
    var
        lAccount: Record "CRK Account";
        lPostedAccount: Record "CRK Posted Account";
    begin
        rIsCreditMemo := false;
        if lAccount.Get(pAccountNo) then
            exit(lAccount."Document Type" = lAccount."Document Type"::"Credit-Memo");
        lPostedAccount.Get(pAccountNo);
        rIsCreditMemo := lPostedAccount."Document-Type" = lPostedAccount."Document-Type"::"Credit Memo";
    end;

    local procedure BuildUpBuffer(pPartAccountLine: Record "CRK Part Account Line"; pIsPostedAccount: Boolean; pIsCreditMemo: Boolean; var pTempDetailedTaxBuffer: Record "CRK Posting Buffer" temporary; var pEntryNo: Integer)
    var
        lVouchType: Record "CRK Voucher Type";
        lTaxFree: Decimal;
        lTaxFlat: Decimal;
        lTaxRegular: Decimal;
    begin
        lTaxFree := 0;
        lTaxFlat := 0;
        lTaxRegular := 0;

        if lVouchType.Get(pPartAccountLine."Voucher Type") then begin
            if lVouchType."100% Rule" then
                Calc100PercentRule(lVouchType, pPartAccountLine, lTaxFree, lTaxFlat, lTaxRegular)
            else
                case lVouchType."Flat Tax Maximum" of
                    lVouchType."Flat Tax Maximum"::" ":
                        case lVouchType."Tax-Calculation" of
                            lVouchType."Tax-Calculation"::" ":
                                lTaxRegular := pPartAccountLine."Total Liable Tax (LCY)";
                            lVouchType."Tax-Calculation"::"Regular Tax":
                                lTaxRegular := pPartAccountLine."Total Liable Tax (LCY)";
                            lVouchType."Tax-Calculation"::"Flat Tax":
                                lTaxFlat := pPartAccountLine."Total Liable Tax (LCY)";
                        end;
                    lVouchType."Flat Tax Maximum"::Tagespauschale:
                        CalcDayFlatrate(pPartAccountLine, lTaxFlat, lTaxRegular);
                    lVouchType."Flat Tax Maximum"::"Aktuelle Pauschale":
                        CalcActualFlatrate(pPartAccountLine, lTaxFlat, lTaxRegular);
                end;

            FillTempBuffer(pPartAccountLine, lVouchType, lTaxFlat, lTaxRegular, pIsPostedAccount, pIsCreditMemo, pTempDetailedTaxBuffer, pEntryNo);
        end;
    end;

    local procedure Calc100PercentRule(pVouchType: Record "CRK Voucher Type"; pPartAccountLine: Record "CRK Part Account Line"; var pTaxFree: Decimal; var pTaxFlat: Decimal; var pTaxRegular: Decimal)
    begin
        if (pVouchType."Additional VT. Calculation" = pVouchType."Additional VT. Calculation"::Splitting) and (pPartAccountLine."Connected Line" <> 0) then begin
            pPartAccountLine."Total Paid Amount (LCY)" := Round(pPartAccountLine."Total Paid Amount (LCY)" * 100 / pVouchType.Key);
            pPartAccountLine."Total Liable Tax (LCY)" := pPartAccountLine."Total Paid Amount (LCY)" - pPartAccountLine."Total Taxfree Amount (LCY)";
        end;

        pTaxFree := pPartAccountLine."Total Paid Amount (LCY)" - pPartAccountLine."Total Liable Tax (LCY)";

        //wenn der Auszahlungsbetrag kleiner als der doppelte Steuerfreibetrag ist => alles Pauschal-Steuer
        //anderfalls Aufteilung in Pauschal- und Rest als Normal-Steuer
        if Abs(pPartAccountLine."Total Paid Amount (LCY)") < Abs(pPartAccountLine."Total Taxfree Amount (LCY)" * 2) then
            pTaxFlat := pPartAccountLine."Total Liable Tax (LCY)"
        else begin
            pTaxRegular := pPartAccountLine."Total Paid Amount (LCY)" - (pPartAccountLine."Total Taxfree Amount (LCY)" * 2);
            pTaxFlat := pPartAccountLine."Total Liable Tax (LCY)" - pTaxRegular;
        end
    end;

    local procedure CalcDayFlatrate(pPartAccountLine: Record "CRK Part Account Line"; var pTaxFlat: Decimal; var pTaxRegular: Decimal)
    var
        lTravel: Record "CRK Part Account";
        lRate: Record "CRK Rate";
        lDayamount1: Decimal;
        lDayamount2: Decimal;
    begin
        lTravel.Get(pPartAccountLine."Account No.", pPartAccountLine."Part Account No.");
        if pPartAccountLine.FindValidRate(lTravel."Voucher Type Lodging", lRate) then begin
            if lRate."Day Rate" <> 0 then
                lDayamount1 := lRate."Day Rate"
            else begin
                lDayamount1 := pPartAccountLine.FindSubsistance(25, lRate, pPartAccountLine) / 100 * lRate."Proposed Pay Amount";
                lDayamount2 := pPartAccountLine.Findsurcharge(25, lRate) / 100 * lRate."Proposed Pay Amount";
                lDayamount1 := lDayamount1 + lDayamount2;
            end;

            if (lDayamount1 > lRate."Maximum Day Rate") and (lRate."Maximum Day Rate" <> 0) then
                lDayamount1 := lRate."Maximum Day Rate";
            if lDayamount1 > pPartAccountLine."Total Liable Tax (LCY)" then
                pTaxFlat := pPartAccountLine."Total Liable Tax (LCY)"
            else begin
                pTaxFlat := lDayamount1;
                pTaxRegular := pPartAccountLine."Total Liable Tax (LCY)" - lDayamount1;
            end;
        end;
    end;

    local procedure CalcActualFlatrate(pPartAccountLine: Record "CRK Part Account Line"; var pTaxFlat: Decimal; var pTaxRegular: Decimal)
    var
        lTravel: Record "CRK Part Account";
        lTELine: Record "CRK Part Account Line";
        lDayamount1: Decimal;
        lDayamount2: Decimal;
    begin
        lTravel.Get(pPartAccountLine."Account No.", pPartAccountLine."Part Account No.");

        lTELine.SetRange("Account No.", pPartAccountLine."Account No.");
        lTELine.SetRange("Part Account No.", pPartAccountLine."Part Account No.");
        lTELine.SetRange("Voucher Type", lTravel."Voucher Type Lodging");
        lTELine.SetRange(Date, pPartAccountLine.Date);
        lTELine."Total Amount (LCY)" := 0;
        if lTELine.FindLast() then;
        if lTELine."Total Amount (LCY)" > pPartAccountLine."Total Liable Tax (LCY)" then
            pTaxFlat := pPartAccountLine."Total Liable Tax (LCY)"
        else begin
            pTaxFlat := lTELine."Total Amount (LCY)";
            pTaxRegular := pPartAccountLine."Total Liable Tax (LCY)" - lTELine."Total Amount (LCY)";
        end;
    end;

    local procedure FillTempBuffer(pPartAccountLine: Record "CRK Part Account Line"; pVouchType: Record "CRK Voucher Type"; pTaxFlat: Decimal; pTaxRegular: Decimal; pIsPostedAccount: Boolean; pIsCreditMemo: Boolean; var pTempBuffer: Record "CRK Posting Buffer" temporary; var pEntryNo: Integer)
    begin
        pTempBuffer."Ref Account No." := pPartAccountLine."Account No.";
        pTempBuffer."Ref Part Account No." := pPartAccountLine."Part Account No.";
        pTempBuffer."Ref Part Account Line No." := pPartAccountLine."Line No.";
        pTempBuffer."Ref Is Posted Account" := pIsPostedAccount;

        pTempBuffer.Type := pTempBuffer.Type::Payroll;
        pTempBuffer.Account := pPartAccountLine."Employee No.";
        pTempBuffer."Bal. Account Type" := pTempBuffer."Bal. Account Type"::Payroll;
        pTempBuffer."Global Dimension 1 Code" := '';
        pTempBuffer."Global Dimension 2 Code" := '';
        pTempBuffer."TE-Voucher Type" := pPartAccountLine."Voucher Type";
        pTempBuffer."Payed By" := pPartAccountLine."Paid By";
        pTempBuffer.Quantity := pPartAccountLine.Quantity;
        pTempBuffer."Job No." := '';

        pTempBuffer."Tax Clearance" := pTempBuffer."Tax Clearance"::TaxNotClearable;
        if not pVouchType."Tax Not Clearable" then
            if pVouchType."100% Rule" then
                pTempBuffer."Tax Clearance" := pTempBuffer."Tax Clearance"::Tax100
            else
                pTempBuffer."Tax Clearance" := pTempBuffer."Tax Clearance"::TaxRegular;

        pTempBuffer."Tax Flat" := pTaxFlat;
        pTempBuffer."Tax Regular" := pTaxRegular;
        pTempBuffer."Taxfree not Utilised" := 0;
        if pTempBuffer.Quantity < 0 then begin
            if pTempBuffer."Tax Flat" > 0 then begin
                pTempBuffer."Taxfree not Utilised" += pTempBuffer."Tax Flat" * -1;
                pTempBuffer."Tax Flat" := 0;
            end;
            if pTempBuffer."Tax Regular" > 0 then begin
                pTempBuffer."Taxfree not Utilised" += pTempBuffer."Tax Regular" * -1;
                pTempBuffer."Tax Regular" := 0;
            end;
        end;
        if pTempBuffer.Quantity > 0 then begin
            if pTempBuffer."Tax Flat" < 0 then begin
                pTempBuffer."Taxfree not Utilised" += pTempBuffer."Tax Flat" * -1;
                pTempBuffer."Tax Flat" := 0;
            end;
            if pTempBuffer."Tax Regular" < 0 then begin
                pTempBuffer."Taxfree not Utilised" += pTempBuffer."Tax Regular" * -1;
                pTempBuffer."Tax Regular" := 0;
            end;
        end;

        if pIsCreditMemo then begin
            pTempBuffer."Tax Flat" *= -1;
            pTempBuffer."Tax Regular" *= -1;
            pTempBuffer."Taxfree not Utilised" *= -1;
        end;

        pTempBuffer."Entry No." := pEntryNo;
        pTempBuffer.Insert();
        pEntryNo += 1;
    end;
}

