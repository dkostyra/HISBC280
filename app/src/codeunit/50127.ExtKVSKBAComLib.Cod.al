codeunit 50127 "HISKVSKBAComLib"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAComLib, OnAfterCreateNewJnlLineToEntryCancel, '', false, false)]
    local procedure TransferJobFieldsOnAfterCreateNewJnlLineToEntryCancel(var CommissionJournalLine: Record KVSKBACommissionJournalLine; CommissionEntry: Record KVSKBACommissionEntry)
    begin
        TransferJobFieldsonCreateJnlLine(CommissionJournalLine, CommissionEntry);
    end;

    local procedure TransferJobFieldsonCreateJnlLine(var CommissionJournalLine: Record KVSKBACommissionJournalLine; CommissionEntry: Record KVSKBACommissionEntry);
    begin
        CommissionJournalLine."HISJob Commission" := CommissionEntry."HISJob Commission";
        CommissionJournalLine."HISJob No." := CommissionEntry."HISJob No.";
        CommissionJournalLine."HISJob Ledger Entry No." := CommissionEntry."HISJob Ledger Entry No.";
    end;

    // CalculationFor: "Salesperson","2. Salesperson"
    // LineType: " ,G/L Account,Item,Resource,Fixed Asset,Charge (Item)"
    procedure FindJobCommissionRate(CalculationFor: Option; SalesPersonCode: Code[20]; CustomerCode: Code[20]; CustComGrpCode: Code[10]; ProdComGrpCode: Code[10]; LineType: Option; LineNo: Code[20]; CommDate: Date; var ToComRateTemp: Record KVSKBAComRate temporary) CounterRetValue: Integer;
    var
        FromComRate: Record KVSKBAComRate;
        SPComType: Integer;
        DebComType: Integer;
        ProdComType: Integer;
    begin
        // Find all Commission Rates that match the Base of the Parameters of the Function
        // The founded Commission Rates will to give back by the temporary Parameter ToComRateTempVar
        // The Return Value of the function is the Count of founded Commission Rates

        ToComRateTemp.Reset();
        ToComRateTemp.DeleteAll();
        CounterRetValue := 0;

        FromComRate.SetRange("Starting Date", 0D, CommDate);
        FromComRate.SetFilter("Ending Date", '%1|>=%2', 0D, CommDate);
        FromComRate.SetRange(Blocked, false);
        FromComRate.SetRange("HISJob Commission", true);

        for SPComType := FromComRate."Salesperson Comm.-Type"::AllSalespersons.AsInteger() to FromComRate."Salesperson Comm.-Type"::SecondSalesperson.AsInteger() do begin
            if (SPComType = FromComRate."Salesperson Comm.-Type"::AllSalespersons.AsInteger()) or
               ((SPComType = FromComRate."Salesperson Comm.-Type"::Salesperson.AsInteger()) and (CalculationFor = 0) and (SalesPersonCode <> '')) or
               ((SPComType = FromComRate."Salesperson Comm.-Type"::SecondSalesperson.AsInteger()) and (CalculationFor = 1) and (SalesPersonCode <> ''))
            then begin
                FromComRate.SetRange("Salesperson Comm.-Type", SPComType);
                case SPComType of
                    FromComRate."Salesperson Comm.-Type"::"AllSalespersons".AsInteger():
                        FromComRate.SetRange("Salesperson Code", '');
                    FromComRate."Salesperson Comm.-Type"::Salesperson.AsInteger() .. FromComRate."Salesperson Comm.-Type"::SecondSalesperson.AsInteger():
                        FromComRate.SetRange("Salesperson Code", SalesPersonCode);
                end;

                for DebComType := FromComRate."Customer Comm.-Type"::"All Customers".AsInteger() to FromComRate."Customer Comm.-Type"::Customer.AsInteger() do begin
                    if ((DebComType = FromComRate."Customer Comm.-Type"::"All Customers".AsInteger())) or
                       ((DebComType = FromComRate."Customer Comm.-Type"::"Group (Customer Comm.)".AsInteger()) and
                         (CustComGrpCode <> '')) or
                       ((DebComType = FromComRate."Customer Comm.-Type"::Customer.AsInteger()) and
                         (CustomerCode <> ''))
                    then begin
                        FromComRate.SetRange("Customer Comm.-Type", DebComType);
                        case DebComType of
                            FromComRate."Customer Comm.-Type"::"All Customers".AsInteger():
                                FromComRate.SetRange("Customer Code", '');
                            FromComRate."Customer Comm.-Type"::"Group (Customer Comm.)".AsInteger():
                                FromComRate.SetRange("Customer Code", CustComGrpCode);
                            FromComRate."Customer Comm.-Type"::Customer.AsInteger():
                                FromComRate.SetRange("Customer Code", CustomerCode);
                        end;

                        for ProdComType := FromComRate."Product Comm.-Type"::"All Products".AsInteger() to FromComRate."Product Comm.-Type"::"Charge (Item)".AsInteger() do begin
                            if ((ProdComType = FromComRate."Product Comm.-Type"::"All Products".AsInteger())) or
                               ((ProdComType = FromComRate."Product Comm.-Type"::"Group (Product Comm.)".AsInteger()) and
                                 (ProdComGrpCode <> '')) or
                               ((ProdComType = FromComRate."Product Comm.-Type"::"G/L Account".AsInteger()) and
                                 (LineType = 1) and (LineNo <> '')) or
                               ((ProdComType = FromComRate."Product Comm.-Type"::Item.AsInteger()) and
                                 (LineType = 2) and (LineNo <> '')) or
                               ((ProdComType = FromComRate."Product Comm.-Type"::Resource.AsInteger()) and
                                 (LineType = 3) and (LineNo <> '')) or
                               ((ProdComType = FromComRate."Product Comm.-Type"::"Fixed Asset".AsInteger()) and
                                 (LineType = 4) and (LineNo <> '')) or
                               ((ProdComType = FromComRate."Product Comm.-Type"::"Charge (Item)".AsInteger()) and
                                 (LineType = 5) and (LineNo <> ''))
                            then begin
                                FromComRate.SetRange("Product Comm.-Type", ProdComType);
                                case ProdComType of
                                    FromComRate."Product Comm.-Type"::"All Products".AsInteger():
                                        begin
                                            FromComRate.SetRange("Product Code", '');
                                        end;
                                    FromComRate."Product Comm.-Type"::"Group (Product Comm.)".AsInteger():
                                        begin
                                            FromComRate.SetRange("Product Code", ProdComGrpCode);
                                        end;
                                    FromComRate."Product Comm.-Type"::"G/L Account".AsInteger() .. FromComRate."Product Comm.-Type"::"Charge (Item)".AsInteger():
                                        begin
                                            FromComRate.SetRange("Product Code", LineNo);
                                        end;
                                end;

                                if FromComRate.FindSet(false) then
                                    repeat
                                        ToComRateTemp := FromComRate;
                                        ToComRateTemp.Insert();
                                        CounterRetValue := CounterRetValue + 1;
                                    until FromComRate.Next() = 0;
                            end;
                        end;     // For ProdComTypeLoc := ... do begin
                    end;
                end;         // For DebComTypeLoc  := ... do begin
            end;
        end;             // For SPComTypeLoc   := ... do begin
    end;

    procedure CancelJobComEntries(var KVSKBACommissionEntry: Record KVSKBACommissionEntry);
    var
        comJnlLineLoc: Record 5048885;
        ComJnlPostLine: Codeunit KVSKBAComJnlPostLine;
        HISSelectEntriesQst: Label 'Do you want to cancel the marked entries?', Comment = 'Möchten Sie die markierten Posten stornieren?';
        HISSelectedEntriesCanceledMsg: Label 'The marked entries were canceled.', Comment = 'Die markierten Posten wurden storniert.';
    begin
        if not Confirm(HISSelectEntriesQst, false) then
            exit;

        if KVSKBACommissionEntry.FindSet(false) then begin
            repeat
            // TODO NEW KBA not internal
            //CreateNewJnlLineToEntryCancel(
            //comJnlLineLoc, comEntryVar,
            //  '', '', 0);
            //ComJnlPostLine.RunWithCheck(comJnlLineLoc);
            until KVSKBACommissionEntry.Next() = 0;
        end;

        Message(HISSelectedEntriesCanceledMsg);
    end;

    procedure CreateNewJnlLineToJob(var ComJnlLine: Record KVSKBACommissionJournalLine; JnlTemplName: Code[10]; JnlBatchName: Code[10]; JnlLineNo: Integer; Job: Record Job): Boolean
    var
        CostCalculationManagement: Codeunit "Cost Calculation Management";
        JobLedgerEntry: Record "Job Ledger Entry";
        SalesInvHeader: Record "Sales Invoice Header";
        SalesInvLine: Record "Sales Invoice Line";
        Cust: Record Customer;
    begin
        JobLedgerEntry.SetRange("Job No.", Job."No.");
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
        SalesInvLine.FindFirst;
        JobLedgerEntry.Reset();
        JobLedgerEntry.SetRange("Job No.", Job."No.");
        JobLedgerEntry.CalcSums("Total Price (LCY)", "Total Cost (LCY)");

        ComJnlLine.INIT;
        ComJnlLine."Journal Template Name" := JnlTemplName;
        ComJnlLine."Journal Batch Name" := JnlBatchName;
        ComJnlLine."Line No." := JnlLineNo;

        ComJnlLine."Document Type" := ComJnlLine."Document Type"::"Invoice (Sales)";
        ComJnlLine."Document No." := SalesInvLine."Document No.";
        ComJnlLine."Document Line No." := SalesInvLine."Line No.";
        ComJnlLine."Document Date" := JobLedgerEntry."Document Date";
        ComJnlLine."HISJob No." := JobLedgerEntry."Job No.";

        ComJnlLine."Currency Code" := JobLedgerEntry."Currency Code";
        ComJnlLine."Currency Factor" := JobLedgerEntry."Currency Factor";
        if ComJnlLine."Currency Factor" = 0 then
            ComJnlLine."Currency Factor" := 1;

        case JobLedgerEntry.Type of
            JobLedgerEntry.Type::"G/L Account":
                ComJnlLine.Type := ComJnlLine.Type::"G/L Account";
            JobLedgerEntry.Type::Item:
                ComJnlLine.Type := ComJnlLine.Type::Item;
            JobLedgerEntry.Type::Resource:
                ComJnlLine.Type := ComJnlLine.Type::Resource;
        end; //case
        ComJnlLine."No." := JobLedgerEntry."No.";
        ComJnlLine."Customer No." := JobLedgerEntry.KVSPSACustomerNoVendorNo19;
        if Cust.Get(ComJnlLine."Customer No.") then
            if Cust.KVSKBACustomerCommGrpCode <> '' then
                ComJnlLine."Customer Commission Group" := Cust.KVSKBACustomerCommGrpCode;

        ComJnlLine."Shortcut Dimension 2 Code" := Job."Global Dimension 2 Code";
        ComJnlLine."Shortcut Dimension 1 Code" := Job."Global Dimension 1 Code";
        ComJnlLine."Gen. Bus. Posting Group" := Job."KVSPSAGen. Bus. Posting Group";
        ComJnlLine."Gen. Prod. Posting Group" := JobLedgerEntry."Gen. Prod. Posting Group";
        ComJnlLine."Doc.-Line Amt. (LCY)" := -JobLedgerEntry."Total Price (LCY)"; // ROUND(salesInvLinePar.Amount  / "Currency Factor");
        ComJnlLine."Doc.-Line Cost (LCY)" := JobLedgerEntry."Total Cost (LCY)";
        ComJnlLine."Doc.-Line Adj. Cost (LCY)" := JobLedgerEntry."Total Cost (LCY)";
        ComJnlLine."Doc.-Line Profit (LCY)" := ComJnlLine."Doc.-Line Amt. (LCY)" - ComJnlLine."Doc.-Line Cost (LCY)";
        ComJnlLine."Doc.-Line Adj. Profit (LCY)" := ComJnlLine."Doc.-Line Amt. (LCY)" - ComJnlLine."Doc.-Line Adj. Cost (LCY)";
        ComJnlLine."HISJob Commission" := true;
        ComJnlLine."HISJob No." := Job."No.";
        ComJnlLine."HISJob Ledger Entry No." := JobLedgerEntry."Entry No.";
        exit(true);
    end;

    procedure CreateNewJnlLineToJobSales(var ComJnlLine: Record KVSKBACommissionJournalLine; JnlTemplName: Code[10]; JnlBatchName: Code[10]; JnlLineNo: Integer; Job: Record Job; JobLedgerEntry: Record "Job Ledger Entry");
    var
        CostCalculationManagement: Codeunit "Cost Calculation Management";
    begin
        ComJnlLine.Init();
        ComJnlLine."Journal Template Name" := JnlTemplName;
        ComJnlLine."Journal Batch Name" := JnlBatchName;
        ComJnlLine."Line No." := JnlLineNo;

        ComJnlLine."Document Type" := ComJnlLine."Document Type"::"Invoice (Sales)";
        ComJnlLine."Document No." := JobLedgerEntry."Document No.";
        ComJnlLine."Document Date" := JobLedgerEntry."Document Date";

        ComJnlLine."Currency Code" := JobLedgerEntry."Currency Code";
        ComJnlLine."Currency Factor" := JobLedgerEntry."Currency Factor";
        if ComJnlLine."Currency Factor" = 0 then
            ComJnlLine."Currency Factor" := 1;

        case JobLedgerEntry.Type of
            JobLedgerEntry.Type::"G/L Account":
                ComJnlLine.Type := ComJnlLine.Type::"G/L Account";
            JobLedgerEntry.Type::Item:
                ComJnlLine.Type := ComJnlLine.Type::Item;
            JobLedgerEntry.Type::Resource:
                ComJnlLine.Type := ComJnlLine.Type::Resource;
        end; //case
        ComJnlLine."No." := JobLedgerEntry."No.";
        ComJnlLine."Customer No." := JobLedgerEntry.KVSPSACustomerNoVendorNo19;

        ComJnlLine."Shortcut Dimension 2 Code" := Job."Global Dimension 2 Code";
        ComJnlLine."Shortcut Dimension 1 Code" := Job."Global Dimension 1 Code";
        ComJnlLine."Gen. Bus. Posting Group" := JobLedgerEntry."Gen. Bus. Posting Group";
        ComJnlLine."Gen. Prod. Posting Group" := JobLedgerEntry."Gen. Prod. Posting Group";

        ComJnlLine."Doc.-Line Amt. (LCY)" := JobLedgerEntry."Line Amount (LCY)"; // ROUND(salesInvLinePar.Amount  / "Currency Factor");
        ComJnlLine."Doc.-Line Cost (LCY)" := JobLedgerEntry.Quantity * JobLedgerEntry."Unit Cost (LCY)";
        ComJnlLine."Doc.-Line Adj. Cost (LCY)" := JobLedgerEntry.Quantity * JobLedgerEntry."Unit Cost (LCY)";
        ComJnlLine."Doc.-Line Profit (LCY)" := ComJnlLine."Doc.-Line Amt. (LCY)" - ComJnlLine."Doc.-Line Cost (LCY)";
        ComJnlLine."Doc.-Line Adj. Profit (LCY)" := ComJnlLine."Doc.-Line Amt. (LCY)" - ComJnlLine."Doc.-Line Adj. Cost (LCY)";
        ComJnlLine."HISJob Commission" := true;
        ComJnlLine."HISJob No." := JobLedgerEntry."Job No.";
        ComJnlLine."HISJob Ledger Entry No." := JobLedgerEntry."Entry No.";
    end;

    procedure CreateNewJnlLineToJobUsage(var ComJnlLine: Record KVSKBACommissionJournalLine; JnlTemplName: Code[10]; JnlBatchName: Code[10]; JnlLineNo: Integer; Job: Record Job; JobLedgerEntry: Record "Job Ledger Entry");
    var
        costCalcMgtLoc: Codeunit 5836;
    begin
        ComJnlLine.INIT;
        ComJnlLine."Journal Template Name" := JnlTemplName;
        ComJnlLine."Journal Batch Name" := JnlBatchName;
        ComJnlLine."Line No." := JnlLineNo;

        ComJnlLine."Document Type" := ComJnlLine."Document Type"::"Credit Memo (Sales)";
        ComJnlLine."Document No." := JobLedgerEntry."Document No.";
        ComJnlLine."Document Date" := JobLedgerEntry."Document Date";

        ComJnlLine."Currency Code" := JobLedgerEntry."Currency Code";
        ComJnlLine."Currency Factor" := JobLedgerEntry."Currency Factor";
        if ComJnlLine."Currency Factor" = 0 then
            ComJnlLine."Currency Factor" := 1;

        case JobLedgerEntry.Type of
            JobLedgerEntry.Type::"G/L Account":
                ComJnlLine.Type := ComJnlLine.Type::"G/L Account";
            JobLedgerEntry.Type::Item:
                ComJnlLine.Type := ComJnlLine.Type::Item;
            JobLedgerEntry.Type::Resource:
                ComJnlLine.Type := ComJnlLine.Type::Resource;
        end; //case

        ComJnlLine."No." := JobLedgerEntry."No.";
        ComJnlLine."Customer No." := JobLedgerEntry.KVSPSACustomerNoVendorNo19;

        ComJnlLine."Shortcut Dimension 2 Code" := Job."Global Dimension 2 Code";
        ComJnlLine."Shortcut Dimension 1 Code" := Job."Global Dimension 1 Code";
        ComJnlLine."Gen. Bus. Posting Group" := JobLedgerEntry."Gen. Bus. Posting Group";
        ComJnlLine."Gen. Prod. Posting Group" := JobLedgerEntry."Gen. Prod. Posting Group";

        ComJnlLine."Doc.-Line Amt. (LCY)" := -ROUND(JobLedgerEntry."Total Cost (LCY)");
        ComJnlLine."Doc.-Line Cost (LCY)" := -JobLedgerEntry.Quantity * JobLedgerEntry."Unit Cost (LCY)";
        ComJnlLine."Doc.-Line Adj. Cost (LCY)" := -JobLedgerEntry.Quantity * JobLedgerEntry."Unit Cost (LCY)";
        ComJnlLine."Doc.-Line Profit (LCY)" := ComJnlLine."Doc.-Line Amt. (LCY)" - ComJnlLine."Doc.-Line Cost (LCY)";
        ComJnlLine."Doc.-Line Adj. Profit (LCY)" := ComJnlLine."Doc.-Line Amt. (LCY)" - ComJnlLine."Doc.-Line Adj. Cost (LCY)";

        ComJnlLine."HISJob Commission" := true;
        ComJnlLine."HISJob No." := JobLedgerEntry."Job No.";
        ComJnlLine."HISJob Ledger Entry No." := JobLedgerEntry."Entry No.";
    end;
}
