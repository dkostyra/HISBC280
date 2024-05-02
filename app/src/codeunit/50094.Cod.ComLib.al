codeunit 50094 HISComLib
{
    PROCEDURE FindJobCommissionRate(calculationForPar: option "Salesperson","2. Salesperson"; salesPersonCodePar: Code[20]; customerCodePar: Code[20]; custComGrpCodePar: Code[10]; prodComGrpCodePar: Code[10]; lineTypePar: enum "Sales Line Type"; lineNoPar: Code[20]; commDatePar: Date; VAR toComRateTempVar: Record KVSKBAComRate TEMPORARY) counterRetValue: Integer;
    VAR
        FromKVSKBAComRate: Record KVSKBAComRate;
        LoopKVSKBASalesPersonCommType: Enum KVSKBASalesPersonCommType;
        LoopKVSKBACustomerCommType: Enum KVSKBACustomerCommType;
        LoopKVSKBAProductCommType: enum KVSKBAProductCommType;
    BEGIN
        toComRateTempVar.RESET;
        toComRateTempVar.DELETEALL;
        counterRetValue := 0;

        FromKVSKBAComRate.SETRANGE("Starting Date", 0D, commDatePar);
        FromKVSKBAComRate.SETFILTER("Ending Date", '%1|>=%2', 0D, commDatePar);
        FromKVSKBAComRate.SETRANGE(Blocked, FALSE);
        FromKVSKBAComRate.SETRANGE("HISJob Commission", TRUE);

        FOReach LoopKVSKBASalesPersonCommType in Enum::KVSKBASalesPersonCommType.ordinals() Do BEGIN
            IF ((LoopKVSKBASalesPersonCommType = Enum::KVSKBASalesPersonCommType::AllSalespersons)) OR
               ((LoopKVSKBASalesPersonCommType = Enum::KVSKBASalesPersonCommType::Salesperson) AND
                   (calculationForPar = calculationForPar::Salesperson) AND
                 (salesPersonCodePar <> '')) OR
               ((LoopKVSKBASalesPersonCommType = Enum::KVSKBASalesPersonCommType::SecondSalesperson) AND
                   (calculationForPar = calculationForPar::"2. Salesperson") AND
                 (salesPersonCodePar <> ''))
            THEN BEGIN
                FromKVSKBAComRate.SETRANGE("Salesperson Comm.-Type", LoopKVSKBASalesPersonCommType);
                CASE LoopKVSKBASalesPersonCommType OF
                    Enum::KVSKBASalesPersonCommType::AllSalespersons:
                        BEGIN
                            FromKVSKBAComRate.SETRANGE("Salesperson Code", '');
                        END;
                    Enum::KVSKBASalesPersonCommType::Salesperson, Enum::KVSKBASalesPersonCommType::SecondSalesperson:
                        BEGIN
                            FromKVSKBAComRate.SETRANGE("Salesperson Code", salesPersonCodePar);
                        END;
                END;

                FOReach LoopKVSKBACustomerCommType in Enum::KVSKBACustomerCommType.Ordinals() DO BEGIN
                    IF ((LoopKVSKBACustomerCommType = FromKVSKBAComRate."Customer Comm.-Type"::"All Customers")) OR
                       ((LoopKVSKBACustomerCommType = FromKVSKBAComRate."Customer Comm.-Type"::"Group (Customer Comm.)") AND
                         (custComGrpCodePar <> '')) OR
                       ((LoopKVSKBACustomerCommType = FromKVSKBAComRate."Customer Comm.-Type"::Customer) AND
                         (customerCodePar <> ''))
                    THEN BEGIN
                        FromKVSKBAComRate.SETRANGE("Customer Comm.-Type", LoopKVSKBACustomerCommType);
                        CASE LoopKVSKBACustomerCommType OF
                            FromKVSKBAComRate."Customer Comm.-Type"::"All Customers":
                                BEGIN
                                    FromKVSKBAComRate.SETRANGE("Customer Code", '');
                                END;
                            FromKVSKBAComRate."Customer Comm.-Type"::"Group (Customer Comm.)":
                                BEGIN
                                    FromKVSKBAComRate.SETRANGE("Customer Code", custComGrpCodePar);
                                END;
                            FromKVSKBAComRate."Customer Comm.-Type"::Customer:
                                BEGIN
                                    FromKVSKBAComRate.SETRANGE("Customer Code", customerCodePar);
                                END;
                        END;

                        FOReach LoopKVSKBAProductCommType in Enum::KVSKBAProductCommType.Ordinals() DO BEGIN
                            IF ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"All Products")) OR
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"Group (Product Comm.)") AND
                                 (prodComGrpCodePar <> '')) OR
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"G/L Account") AND
                                 (lineTypePar = lineTypePar::"G/L Account") AND (lineNoPar <> '')) OR
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::Item) AND
                                 (lineTypePar = lineTypePar::Item) AND (lineNoPar <> '')) OR
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::Resource) AND
                                 (lineTypePar = lineTypePar::Resource) AND (lineNoPar <> '')) OR
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"Fixed Asset") AND
                                 (lineTypePar = lineTypePar::"Fixed Asset") AND (lineNoPar <> '')) OR
                               ((LoopKVSKBAProductCommType = FromKVSKBAComRate."Product Comm.-Type"::"Charge (Item)") AND
                                 (lineTypePar = lineTypePar::"Charge (Item)") AND (lineNoPar <> ''))
                            THEN BEGIN
                                FromKVSKBAComRate.SETRANGE("Product Comm.-Type", LoopKVSKBAProductCommType);
                                CASE LoopKVSKBAProductCommType OF
                                    FromKVSKBAComRate."Product Comm.-Type"::"All Products":
                                        BEGIN
                                            FromKVSKBAComRate.SETRANGE("Product Code", '');
                                        END;
                                    FromKVSKBAComRate."Product Comm.-Type"::"Group (Product Comm.)":
                                        BEGIN
                                            FromKVSKBAComRate.SETRANGE("Product Code", prodComGrpCodePar);
                                        END;
                                    enum::KVSKBAProductCommType::"G/L Account",
                                    enum::KVSKBAProductCommType::Item,
                                    enum::KVSKBAProductCommType::Resource,
                                    enum::KVSKBAProductCommType::"Fixed Asset",
                                    enum::KVSKBAProductCommType::"Charge (Item)":
                                        BEGIN
                                            FromKVSKBAComRate.SETRANGE("Product Code", lineNoPar);
                                        END;
                                END;

                                IF FromKVSKBAComRate.FINDSET THEN BEGIN
                                    REPEAT
                                        toComRateTempVar := FromKVSKBAComRate;
                                        toComRateTempVar.INSERT;
                                        counterRetValue := counterRetValue + 1;
                                    UNTIL FromKVSKBAComRate.NEXT = 0;
                                END;

                            END;
                        END;
                        // FOR ProdComTypeLoc := ... DO BEGIN
                    END;
                END;
                // FOR DebComTypeLoc  := ... DO BEGIN
            END;
        END;             // FOR SPComTypeLoc   := ... DO BEGIN            // WITH fromComRateLoc DO BEGIN
    END;

    PROCEDURE CreateNewJnlLineToJob(VAR comJnlLineVar: Record 5048885; jnlTemplNamePar: Code[10]; jnlBatchNamePar: Code[10]; jnlLineNoPar: Integer; JobPar: Record 167): Boolean;
    VAR
        costCalcMgtLoc: Codeunit 5836;
        JobLedgerEntry: Record 169;
        SalesInvHeader: Record 112;
        SalesInvLine: Record 113;
        Cust: Record 18;
    BEGIN
        // HIS.DAKO++
        JobLedgerEntry.SETRANGE("Job No.", JobPar."No.");
        JobLedgerEntry.SETRANGE("Entry Type", JobLedgerEntry."Entry Type"::Sale);
        JobLedgerEntry.SETFILTER("Document No.", '<>%1', '');
        JobLedgerEntry.SETFILTER("Line Amount (LCY)", '<%1', 0);
        IF NOT JobLedgerEntry.FINDLAST THEN
            EXIT(FALSE)
        ELSE
            IF NOT SalesInvHeader.GET(JobLedgerEntry."Document No.") THEN
                EXIT(FALSE);

        SalesInvLine.SETRANGE("Document No.", SalesInvHeader."No.");
        SalesInvLine.SETFILTER(Quantity, '<>%1', 0);
        SalesInvLine.FINDFIRST;
        JobLedgerEntry.RESET;
        JobLedgerEntry.SETRANGE("Job No.", JobPar."No.");
        JobLedgerEntry.CALCSUMS("Total Price (LCY)", "Total Cost (LCY)");

        comJnlLineVar.INIT;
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
        IF comJnlLineVar."Currency Factor" = 0 THEN
            comJnlLineVar."Currency Factor" := 1;

        CASE JobLedgerEntry.Type OF
            JobLedgerEntry.Type::"G/L Account":
                comJnlLineVar.Type := comJnlLineVar.Type::"G/L Account";
            JobLedgerEntry.Type::Item:
                comJnlLineVar.Type := comJnlLineVar.Type::Item;
            JobLedgerEntry.Type::Resource:
                comJnlLineVar.Type := comJnlLineVar.Type::Resource;
        END;
        //CASE
        comJnlLineVar."No." := JobLedgerEntry."No.";
        comJnlLineVar."Customer No." := JobLedgerEntry."KVSPSACustomerNoVendorNo19";
        IF Cust.GET(comJnlLineVar."Customer No.") THEN
            IF Cust.KVSKBACustomerCommGrpCode <> '' THEN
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
        comJnlLineVar."HISJob Commission" := TRUE;
        comJnlLineVar."HISJob No." := JobPar."No.";
        comJnlLineVar."HISJob Ledger Entry No." := JobLedgerEntry."Entry No.";
        EXIT(TRUE);
    END;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAComLib, OnAfterCreateNewJnlLineToEntryCancel, '', false, false)]
    local procedure MyProcedure(var CommissionJournalLine: Record KVSKBACommissionJournalLine; CommissionEntry: Record KVSKBACommissionEntry)
    begin
        transferjobfieldsonCreateJnlLine(CommissionJournalLine, CommissionEntry);
    end;

    LOCAL PROCEDURE TransferJobFieldsonCreateJnlLine(VAR pComJnlLine: Record 5048885; pComEntryPar: Record 5048883);
    BEGIN
        pComJnlLine."HISJob Commission" := pComEntryPar."HIsJob Commission";
        pComJnlLine."HISJob No." := pComEntryPar."HISJob No.";
        pComJnlLine."HISJob Ledger Entry No." := pComEntryPar."HISJob Ledger Entry No.";
    END;
}