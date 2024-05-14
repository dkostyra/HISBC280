codeunit 50094 HISComLib
{
    procedure CreateNewJnlLineToJob(var comJnlLineVar: Record KVSKBACommissionJournalLine; jnlTemplNamePar: Code[10]; jnlBatchNamePar: Code[10]; jnlLineNoPar: Integer; JobPar: Record Job): Boolean;
    var
        Cust: Record Customer;
        JobLedgerEntry: Record "Job Ledger Entry";
        SalesInvHeader: Record "Sales Invoice Header";
        SalesInvLine: Record "Sales Invoice Line";
        costCalcMgtLoc: Codeunit "Cost Calculation Management";
    begin
        // HIS.DAKO++
        JobLedgerEntry.SetRange("Job No.", JobPar."No.");
        JobLedgerEntry.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Sale);
        JobLedgerEntry.SetFilter("Document No.", '<>%1', '');
        JobLedgerEntry.SetFilter("Line Amount (LCY)", '<%1', 0);
        if not JobLedgerEntry.FindLast() then
            exit(false)
        else
            if not SalesInvHeader.Get(JobLedgerEntry."Document No.") then
                exit(false);

        SalesInvLine.SetRange("Document No.", SalesInvHeader."No.");
        SalesInvLine.SetFilter(Quantity, '<>%1', 0);
        SalesInvLine.FindFirst();
        JobLedgerEntry.Reset();
        JobLedgerEntry.SetRange("Job No.", JobPar."No.");
        JobLedgerEntry.CalcSums("Total Price (LCY)", "Total Cost (LCY)");

        comJnlLineVar.Init();
        comJnlLineVar."Journal Template Name" := jnlTemplNamePar;
        comJnlLineVar."Journal Batch Name" := jnlBatchNamePar;
        comJnlLineVar."Line No." := jnlLineNoPar;

        comJnlLineVar."Document Type" := comJnlLineVar."Document Type"::"Invoice (Sales)";
        comJnlLineVar."Document No." := SalesInvLine."Document No.";
        comJnlLineVar."Document Line No." := SalesInvLine."Line No.";
        comJnlLineVar."Document Date" := JobLedgerEntry."Document Date";
        comJnlLineVar."HISJob No." := JobLedgerEntry."Job No.";

        comJnlLineVar."Currency Code" := JobLedgerEntry."Currency Code";
        comJnlLineVar."Currency Factor" := JobLedgerEntry."Currency Factor";
        if comJnlLineVar."Currency Factor" = 0 then
            comJnlLineVar."Currency Factor" := 1;

        case JobLedgerEntry.Type of
            JobLedgerEntry.Type::"G/L Account":
                comJnlLineVar.Type := comJnlLineVar.Type::"G/L Account";
            JobLedgerEntry.Type::Item:
                comJnlLineVar.Type := comJnlLineVar.Type::Item;
            JobLedgerEntry.Type::Resource:
                comJnlLineVar.Type := comJnlLineVar.Type::Resource;
        end;
        //CASE
        comJnlLineVar."No." := JobLedgerEntry."No.";
        comJnlLineVar."Customer No." := JobLedgerEntry.KVSPSACustomerNoVendorNo19;
        if Cust.Get(comJnlLineVar."Customer No.") then
            if Cust.KVSKBACustomerCommGrpCode <> '' then
                comJnlLineVar."Customer Commission Group" := Cust.KVSKBACustomerCommGrpCode;

        comJnlLineVar."Shortcut Dimension 2 Code" := JobPar."Global Dimension 2 Code";
        comJnlLineVar."Shortcut Dimension 1 Code" := JobPar."Global Dimension 1 Code";
        comJnlLineVar."Gen. Bus. Posting Group" := JobPar."KVSPSAGen. Bus. Posting Group";
        comJnlLineVar."Gen. Prod. Posting Group" := JobLedgerEntry."Gen. Prod. Posting Group";

        comJnlLineVar."Doc.-Line Amt. (LCY)" := -JobLedgerEntry."Total Price (LCY)";
        // ROUND(salesInvLinePar.Amount  / "Currency Factor");
        comJnlLineVar."Doc.-Line Cost (LCY)" := JobLedgerEntry."Total Cost (LCY)";
        comJnlLineVar."Doc.-Line Adj. Cost (LCY)" := JobLedgerEntry."Total Cost (LCY)";
        comJnlLineVar."Doc.-Line Profit (LCY)" := comJnlLineVar."Doc.-Line Amt. (LCY)" - comJnlLineVar."Doc.-Line Cost (LCY)";
        comJnlLineVar."Doc.-Line Adj. Profit (LCY)" := comJnlLineVar."Doc.-Line Amt. (LCY)" - comJnlLineVar."Doc.-Line Adj. Cost (LCY)";
        comJnlLineVar."HISJob Commission" := true;
        comJnlLineVar."HISJob No." := JobPar."No.";
        comJnlLineVar."HISJob Ledger Entry No." := JobLedgerEntry."Entry No.";
        exit(true);
    end;

    procedure FindJobCommissionRate(calculationForPar: option Salesperson,"2. Salesperson"; salesPersonCodePar: Code[20]; customerCodePar: Code[20]; custComGrpCodePar: Code[10]; prodComGrpCodePar: Code[10]; lineTypePar: Enum "Sales Line Type"; lineNoPar: Code[20]; commDatePar: Date; var toComRateTempVar: Record KVSKBAComRate temporary) counterRetValue: Integer;
    var
        FromKVSKBAComRate: Record KVSKBAComRate;
        LoopKVSKBACustomerCommType: Enum KVSKBACustomerCommType;
        LoopKVSKBAProductCommType: Enum KVSKBAProductCommType;
        LoopKVSKBASalesPersonCommType: Enum KVSKBASalesPersonCommType;
    begin
        toComRateTempVar.Reset();
        toComRateTempVar.DeleteAll();
        counterRetValue := 0;

        FromKVSKBAComRate.SetRange("Starting Date", 0D, commDatePar);
        FromKVSKBAComRate.SetFilter("Ending Date", '%1|>=%2', 0D, commDatePar);
        FromKVSKBAComRate.SetRange(Blocked, false);
        FromKVSKBAComRate.SetRange("HISJob Commission", true);

        foreach LoopKVSKBASalesPersonCommType in Enum::KVSKBASalesPersonCommType.Ordinals() do
            if ((LoopKVSKBASalesPersonCommType = Enum::KVSKBASalesPersonCommType::AllSalespersons)) or
               ((LoopKVSKBASalesPersonCommType = Enum::KVSKBASalesPersonCommType::Salesperson) and
                   (calculationForPar = calculationForPar::Salesperson) and
                 (salesPersonCodePar <> '')) or
               ((LoopKVSKBASalesPersonCommType = Enum::KVSKBASalesPersonCommType::SecondSalesperson) and
                   (calculationForPar = calculationForPar::"2. Salesperson") and
                 (salesPersonCodePar <> ''))
            then begin
                FromKVSKBAComRate.SetRange("Salesperson Comm.-Type", LoopKVSKBASalesPersonCommType);
                case LoopKVSKBASalesPersonCommType of
                    Enum::KVSKBASalesPersonCommType::AllSalespersons:

                        FromKVSKBAComRate.SetRange("Salesperson Code", '');
                    Enum::KVSKBASalesPersonCommType::Salesperson, Enum::KVSKBASalesPersonCommType::SecondSalesperson:

                        FromKVSKBAComRate.SetRange("Salesperson Code", salesPersonCodePar);
                end;

                foreach LoopKVSKBACustomerCommType in Enum::KVSKBACustomerCommType.Ordinals() do
                    if ((LoopKVSKBACustomerCommType = FromKVSKBAComRate."Customer Comm.-Type"::"All Customers")) or
                       ((LoopKVSKBACustomerCommType = FromKVSKBAComRate."Customer Comm.-Type"::"Group (Customer Comm.)") and
                         (custComGrpCodePar <> '')) or
                       ((LoopKVSKBACustomerCommType = FromKVSKBAComRate."Customer Comm.-Type"::Customer) and
                         (customerCodePar <> ''))
                    then begin
                        FromKVSKBAComRate.SetRange("Customer Comm.-Type", LoopKVSKBACustomerCommType);
                        case LoopKVSKBACustomerCommType of
                            FromKVSKBAComRate."Customer Comm.-Type"::"All Customers":

                                FromKVSKBAComRate.SetRange("Customer Code", '');
                            FromKVSKBAComRate."Customer Comm.-Type"::"Group (Customer Comm.)":

                                FromKVSKBAComRate.SetRange("Customer Code", custComGrpCodePar);
                            FromKVSKBAComRate."Customer Comm.-Type"::Customer:

                                FromKVSKBAComRate.SetRange("Customer Code", customerCodePar);
                        end;

                        foreach LoopKVSKBAProductCommType in Enum::KVSKBAProductCommType.Ordinals() do
                            if ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"All Products")) or
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"Group (Product Comm.)") and
                                 (prodComGrpCodePar <> '')) or
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"G/L Account") and
                                 (lineTypePar = lineTypePar::"G/L Account") and (lineNoPar <> '')) or
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::Item) and
                                 (lineTypePar = lineTypePar::Item) and (lineNoPar <> '')) or
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::Resource) and
                                 (lineTypePar = lineTypePar::Resource) and (lineNoPar <> '')) or
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"Fixed Asset") and
                                 (lineTypePar = lineTypePar::"Fixed Asset") and (lineNoPar <> '')) or
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"Charge (Item)") and
                                 (lineTypePar = lineTypePar::"Charge (Item)") and (lineNoPar <> ''))
                            then begin
                                FromKVSKBAComRate.SetRange("Product Comm.-Type", LoopKVSKBAProductCommType);
                                case LoopKVSKBAProductCommType of
                                    FromKVSKBAComRate."Product Comm.-Type"::"All Products":

                                        FromKVSKBAComRate.SetRange("Product Code", '');
                                    FromKVSKBAComRate."Product Comm.-Type"::"Group (Product Comm.)":

                                        FromKVSKBAComRate.SetRange("Product Code", prodComGrpCodePar);
                                    Enum::KVSKBAProductCommType::"G/L Account",
                                    Enum::KVSKBAProductCommType::Item,
                                    Enum::KVSKBAProductCommType::Resource,
                                    Enum::KVSKBAProductCommType::"Fixed Asset",
                                    Enum::KVSKBAProductCommType::"Charge (Item)":

                                        FromKVSKBAComRate.SetRange("Product Code", lineNoPar);
                                end;

                                if FromKVSKBAComRate.FindSet() then
                                    repeat
                                        toComRateTempVar := FromKVSKBAComRate;
                                        toComRateTempVar.Insert();
                                        counterRetValue := counterRetValue + 1;
                                    until FromKVSKBAComRate.Next() = 0;
                            end;
                        // FOR ProdComTypeLoc := ... DO BEGIN
                    end;
                // FOR DebComTypeLoc  := ... DO BEGIN
            end;
        // FOR SPComTypeLoc   := ... DO BEGIN            // WITH fromComRateLoc DO BEGIN
    end;

    local procedure TransferJobFieldsonCreateJnlLine(var pComJnlLine: Record KVSKBACommissionJournalLine; pComEntryPar: Record KVSKBACommissionEntry);
    begin
        pComJnlLine."HISJob Commission" := pComEntryPar."HISJob Commission";
        pComJnlLine."HISJob No." := pComEntryPar."HISJob No.";
        pComJnlLine."HISJob Ledger Entry No." := pComEntryPar."HISJob Ledger Entry No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAComLib, OnAfterCreateNewJnlLineToEntryCancel, '', false, false)]
    local procedure TransferHISAfterCreateNewJnlLineToEntryCancel(var CommissionJournalLine: Record KVSKBACommissionJournalLine; CommissionEntry: Record KVSKBACommissionEntry)
    begin
        TransferJobFieldsonCreateJnlLine(CommissionJournalLine, CommissionEntry);
    end;
}