// TODO HIS Reisekosten Neues Modul Continia? - Schnittstelle eingehend, schließt offene Kreditorenposten
codeunit 50202 "HISSAP Payroll Data Management"
{
    Permissions = tabledata "Vendor Ledger Entry" = rimd;

    internal procedure FillAndPostGenJnlLine(DocumentNoPar: Code[20]; ReversePar: Boolean)
    var
        GenJournalBatch: Record "Gen. Journal Batch";
        GenJournalLine: Record "Gen. Journal Line";
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        OPplusPmtSetup: Record "OPP Payment Export Setup";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        LineNo: Integer;
        C_PmtFrom: Label 'Payment from:';
        C_RefundFrom: Label 'Refund from: ';
    begin
        OPplusPmtSetup.Get();
        SAPInterfaceSetup.Get();
        SAPInterfaceSetup.TestField("Jnl. Tmp. Name f. bal. Vend.");
        SAPInterfaceSetup.TestField("Jnl. Batch f. bal. Vend");
        GenJournalBatch.Get(SAPInterfaceSetup."Jnl. Tmp. Name f. bal. Vend.", SAPInterfaceSetup."Jnl. Batch f. bal. Vend");
        GenJournalLine.SetRange("Journal Batch Name", SAPInterfaceSetup."Jnl. Batch f. bal. Vend");
        GenJournalLine.SetRange("Journal Template Name", SAPInterfaceSetup."Jnl. Tmp. Name f. bal. Vend.");
        if GenJournalLine.FindLast() then
            LineNo := GenJournalLine."Line No." + 10000
        else
            LineNo := 10000;

        GenJournalLine.Reset();
        VendorLedgerEntry.SetRange("Document No.", DocumentNoPar);
        VendorLedgerEntry.SetRange(Open, true);
        VendorLedgerEntry.SetAutoCalcFields("Remaining Amount");
        if VendorLedgerEntry.FindFirst() then begin
            GenJournalLine.Init();
            GenJournalLine.SetSuppressCommit := true;
            GenJournalLine."Journal Template Name" := SAPInterfaceSetup."Jnl. Tmp. Name f. bal. Vend.";
            GenJournalLine."Journal Batch Name" := SAPInterfaceSetup."Jnl. Batch f. bal. Vend";
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Posting Date" := VendorLedgerEntry."Posting Date";
            GenJournalLine."Document Date" := VendorLedgerEntry."Document Date";
            GenJournalLine."Account Type" := GenJournalLine."Account Type"::Vendor;
            GenJournalLine.Validate("Account No.", VendorLedgerEntry."Vendor No.");
            GenJournalLine."Document No." := VendorLedgerEntry."Document No.";
            if ReversePar then begin
                GenJournalLine.Validate("Document Type", GenJournalLine."Document Type"::Refund);
                GenJournalLine.Description := C_RefundFrom + Format(VendorLedgerEntry."Posting Date");
            end else begin
                GenJournalLine.Validate("Document Type", GenJournalLine."Document Type"::Payment);
                GenJournalLine.Description := C_PmtFrom + Format(VendorLedgerEntry."Posting Date");
            end;
            GenJournalLine.Validate("Applies-to Doc. Type", VendorLedgerEntry."Document Type");
            GenJournalLine.Validate(Amount, -VendorLedgerEntry."Remaining Amount");
            GenJournalLine.Validate("Applies-to Doc. No.", VendorLedgerEntry."Document No.");
            GenJournalLine."Due Date" := CalcDate(OPplusPmtSetup."Pmt. Interval Due Date", WorkDate());
            GenJournalLine."External Document No." := VendorLedgerEntry."Document No.";
            GenJournalLine.Validate("Currency Code", VendorLedgerEntry."Currency Code");
            GenJournalLine."Reason Code" := VendorLedgerEntry."Reason Code";
            GenJournalLine."System-Created Entry" := true;
            GenJournalLine."Source Code" := VendorLedgerEntry."Source Code";
            GenJournalLine."Payment Method Code" := SAPInterfaceSetup."SAP Payment Method Code";
            GenJournalLine."Source Code" := SAPInterfaceSetup."SAP Source Code";
            GenJournalLine."Bal. Account Type" := GenJournalLine."Bal. Account Type"::"G/L Account";
            GenJournalLine.Validate("Bal. Account No.", GenJournalBatch."Bal. Account No.");
            GenJournalLine.Validate("Dimension Set ID", VendorLedgerEntry."Dimension Set ID");
            //GenJournalLine.Validate("Shortcut Dimension 1 Code", VendorLedgerEntryLoc."Global Dimension 1 Code");
            //GenJournalLine.Validate("Shortcut Dimension 2 Code", VendorLedgerEntryLoc."Global Dimension 2 Code");

            GenJournalLine.Insert(true);
            GenJournalLine.SetSuppressCommit := false;
            PostGenJnlLine(GenJournalLine."Document No.");
        end;
    end;

    internal procedure FillPayrollDataBuffer(AccountNoPar: Code[20]; PartAccNoPar: Integer; ReversePar: Boolean)
    var
        TEPstdPartAccountLineLoc: Record "CRK Posted Part Account Line";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        PayrollExpBufferLoc: Record HISSAPPayrollDataExpBuffer;
        PayrollExpBufferLoc2: Record HISSAPPayrollDataExpBuffer;
        TVSetupVol1TLoc: Record TempVisionSetupVol1TVX;
        LineNoLoc: Integer;
    begin
        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" then
            exit;
        TVSetupVol1TLoc.Get('1');
        TEPstdPartAccountLineLoc.SetRange(TEPstdPartAccountLineLoc."Account No.", AccountNoPar);
        if not ReversePar then
            TEPstdPartAccountLineLoc.SetRange(TEPstdPartAccountLineLoc."Part Account No.", PartAccNoPar);
        if TEPstdPartAccountLineLoc.FindSet(false) then begin
            repeat
                PayrollExpBufferLoc.SetRange("Pay Type", TEPstdPartAccountLineLoc."Pay Type");
                PayrollExpBufferLoc.SetRange("Employee No.", TEPstdPartAccountLineLoc."Employee No.");
                PayrollExpBufferLoc.SetRange(Date, TEPstdPartAccountLineLoc.Date);
                if not PayrollExpBufferLoc.FindLast() then begin
                    PayrollExpBufferLoc.Reset();
                    if PayrollExpBufferLoc.FindLast() then
                        LineNoLoc := PayrollExpBufferLoc."Line No." + 1
                    else
                        LineNoLoc := 1;
                    PayrollExpBufferLoc.Init();
                    PayrollExpBufferLoc."Line No." := LineNoLoc;
                    PayrollExpBufferLoc."Pay Type" := TEPstdPartAccountLineLoc."Pay Type";
                    PayrollExpBufferLoc.Date := TEPstdPartAccountLineLoc.Date;
                    PayrollExpBufferLoc."Employee No." := TEPstdPartAccountLineLoc."Employee No.";
                    PayrollExpBufferLoc.Value := TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                    PayrollExpBufferLoc."In Period" := TVSetupVol1TLoc."GE/Begin of Current Period";
                    PayrollExpBufferLoc."Record Origin" := PayrollExpBufferLoc."Record Origin"::"Travel Expenses";
                    PayrollExpBufferLoc.Insert(false);
                end else begin
                    PayrollExpBufferLoc2.Reset();
                    if PayrollExpBufferLoc2.FindLast() then
                        LineNoLoc := PayrollExpBufferLoc2."Line No." + 1
                    else
                        LineNoLoc := 1;
                    if ReversePar then begin
                        if TVSetupVol1TLoc."GE/Begin of Current Period" = PayrollExpBufferLoc."In Period" then begin
                            if PayrollExpBufferLoc.Cancelled then
                                PayrollExpBufferLoc.Value += TEPstdPartAccountLineLoc."Total Payed Amount (LCY)"
                            else
                                PayrollExpBufferLoc.Value -= TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                        end else begin
                            PayrollExpBufferLoc.Init();
                            PayrollExpBufferLoc."Line No." := LineNoLoc;
                            PayrollExpBufferLoc."Pay Type" := TEPstdPartAccountLineLoc."Pay Type";
                            PayrollExpBufferLoc.Date := TEPstdPartAccountLineLoc.Date;
                            PayrollExpBufferLoc."Employee No." := TEPstdPartAccountLineLoc."Employee No.";
                            PayrollExpBufferLoc.Value := TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                            PayrollExpBufferLoc."In Period" := TVSetupVol1TLoc."GE/Begin of Current Period";
                            PayrollExpBufferLoc.Cancelled := true;
                            PayrollExpBufferLoc."Cancel Date" := Today;
                            PayrollExpBufferLoc."Cancel Time" := Time;
                            PayrollExpBufferLoc."Record Origin" := PayrollExpBufferLoc."Record Origin"::"Travel Expenses";
                            PayrollExpBufferLoc.Insert(false);
                        end;
                    end else
                        if PayrollExpBufferLoc.Cancelled then begin
                            PayrollExpBufferLoc.Init();
                            PayrollExpBufferLoc."Line No." := LineNoLoc;
                            PayrollExpBufferLoc."Pay Type" := TEPstdPartAccountLineLoc."Pay Type";
                            PayrollExpBufferLoc.Date := TEPstdPartAccountLineLoc.Date;
                            PayrollExpBufferLoc."Employee No." := TEPstdPartAccountLineLoc."Employee No.";
                            PayrollExpBufferLoc.Value := TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                            PayrollExpBufferLoc."In Period" := TVSetupVol1TLoc."GE/Begin of Current Period";
                            PayrollExpBufferLoc."Record Origin" := PayrollExpBufferLoc."Record Origin"::"Travel Expenses";
                            PayrollExpBufferLoc.Insert(false);
                        end else
                            PayrollExpBufferLoc.Value += TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                    PayrollExpBufferLoc."Record Origin" := PayrollExpBufferLoc."Record Origin"::"Travel Expenses";
                    PayrollExpBufferLoc.Modify(false);
                end;
            until TEPstdPartAccountLineLoc.Next() = 0;
            FillAndPostGenJnlLine(AccountNoPar, ReversePar);
        end;
    end;

    internal procedure FillPayrollDataBufferForCEM(ContiniaUserID: Code[50]; DocumentType: Option Mileage,Expense,"Per Diem"; DocumentDate: Date; No: Code[20]; Amount: Decimal; DocumentNo: Code[20])
    var
        ContiniaUserSetup: Record "CDC Continia User Setup";
        CEMPostingSetup: Record "CEM Posting Setup";
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        TVSetupVol1T: Record TempVisionSetupVol1TVX;
    begin
        ContiniaUserSetup.Get(ContiniaUserID);
        SAPInterfaceSetup.Get();
        if not SAPInterfaceSetup."SAP Interface active" then
            exit;
        TVSetupVol1T.Get('1');
        case DocumentType of
            DocumentType::Expense:
                CEMPostingSetup.Get(CEMPostingSetup.Type::Expense, No);
            DocumentType::Mileage:
                CEMPostingSetup.Get(CEMPostingSetup.Type::Mileage, No);
        end;

        InsertPayrollBuffer(TVSetupVol1T, ContiniaUserSetup, CEMPostingSetup, DocumentDate, Amount, false);
        FillAndPostGenJnlLine(DocumentNo, false);
    end;

    internal procedure FillPayrollDataBufferForCEMPerDiem(ContiniaUserID: Code[50]; PerDiem: Record "CEM Per Diem")
    var
        ContiniaUserSetup: Record "CDC Continia User Setup";
        PerDiemDetail: Record "CEM Per Diem Detail";
        PerDiemPostingGroup: Record "CEM Per Diem Posting Group v.2";
        CEMPostingSetup: Record "CEM Posting Setup";
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        TVSetupVol1T: Record TempVisionSetupVol1TVX;
    begin
        ContiniaUserSetup.Get(ContiniaUserID);
        SAPInterfaceSetup.Get();
        if not SAPInterfaceSetup."SAP Interface active" then
            exit;
        TVSetupVol1T.Get('1');

        PerDiemDetail.SetRange("Per Diem Entry No.", PerDiem."Entry No.");
        if PerDiemDetail.FindSet() then
            repeat
                if PerDiemDetail."Accommodation Allowance" then begin
                    PerDiemPostingGroup.SetRange("Per Diem Group Code", PerDiem."Per Diem Group Code");
                    PerDiemPostingGroup.SetRange("Destination Country/Region", PerDiem."Destination Country/Region");
                    PerDiemPostingGroup.FindFirst();
                    CEMPostingSetup.Get(CEMPostingSetup.Type::"Per Diem", PerDiemPostingGroup."Accommodation Allowance Code");
                    InsertPayrollBuffer(TVSetupVol1T, ContiniaUserSetup, CEMPostingSetup, PerDiemDetail.Date, PerDiemDetail."Accommodation Allowance Amount" - PerDiemDetail."Taxable Acc. Allowance Amount", false);
                    InsertPayrollBuffer(TVSetupVol1T, ContiniaUserSetup, CEMPostingSetup, PerDiemDetail.Date, PerDiemDetail."Taxable Acc. Allowance Amount", true);
                end;
                if PerDiemDetail.Breakfast or PerDiemDetail.Lunch or PerDiemDetail.Dinner then begin
                    PerDiemPostingGroup.SetRange("Per Diem Group Code", PerDiem."Per Diem Group Code");
                    PerDiemPostingGroup.SetRange("Destination Country/Region", PerDiem."Destination Country/Region");
                    PerDiemPostingGroup.FindFirst();
                    CEMPostingSetup.Get(CEMPostingSetup.Type::"Per Diem", PerDiemPostingGroup."Meal Allowance Code");
                    InsertPayrollBuffer(TVSetupVol1T, ContiniaUserSetup, CEMPostingSetup, PerDiemDetail.Date, PerDiemDetail."Meal Allowance Amount" - PerDiemDetail."Taxable Meal Allowance Amount", false);
                    InsertPayrollBuffer(TVSetupVol1T, ContiniaUserSetup, CEMPostingSetup, PerDiemDetail.Date, PerDiemDetail."Taxable Meal Allowance Amount", true);
                end;
            until PerDiemDetail.Next() = 0;
        FillAndPostGenJnlLine(PerDiem."Created Doc. ID", false);
    end;

    internal procedure PostGenJnlLine(DocumentNoPar: Code[20])
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJournalLine2: Record "Gen. Journal Line";
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
    begin
        SAPInterfaceSetup.Get();
        if not SAPInterfaceSetup."SAP Interface active" then
            exit;
        SAPInterfaceSetup.TestField("Jnl. Tmp. Name f. bal. Vend.");
        SAPInterfaceSetup.TestField("Jnl. Batch f. bal. Vend");
        GenJournalLine.Reset();
        GenJournalLine.SetRange("Journal Batch Name", SAPInterfaceSetup."Jnl. Batch f. bal. Vend");
        GenJournalLine.SetRange("Journal Template Name", SAPInterfaceSetup."Jnl. Tmp. Name f. bal. Vend.");
        GenJournalLine.SetRange("Document No.", DocumentNoPar);
        if GenJournalLine.FindSet(false) then
            if SAPInterfaceSetup."Auto close Vend. Ledg. Entry" then
                repeat
                    Clear(GenJnlPostLine);
                    GenJnlPostLine.RunWithCheck(GenJournalLine);
                    if GenJournalLine2.Get(GenJournalLine."Journal Template Name", GenJournalLine."Journal Batch Name", GenJournalLine."Line No.") then
                        GenJournalLine2.Delete(false);
                until GenJournalLine.Next() = 0;
    end;

    local procedure InsertPayrollBuffer(TVSetupVol1T: Record TempVisionSetupVol1TVX; ContiniaUserSetup: Record "CDC Continia User Setup"; CEMPostingSetup: Record "CEM Posting Setup"; DocumentDate: Date; Amount: Decimal; Taxable: Boolean)
    var
        PayrollExpBuffer: Record HISSAPPayrollDataExpBuffer;
        LineNo: Integer;
    begin
        if Taxable then
            PayrollExpBuffer.SetRange("Pay Type", CEMPostingSetup."HISPay Type taxable")
        else
            PayrollExpBuffer.SetRange("Pay Type", CEMPostingSetup."HISPay Type");
        PayrollExpBuffer.SetRange("Employee No.", ContiniaUserSetup."HISEmployee (Salary)");
        PayrollExpBuffer.SetRange(Date, DocumentDate);
        if not PayrollExpBuffer.FindLast() then begin
            PayrollExpBuffer.Reset();
            if PayrollExpBuffer.FindLast() then
                LineNo := PayrollExpBuffer."Line No." + 1
            else
                LineNo := 1;
            PayrollExpBuffer.Init();
            PayrollExpBuffer."Line No." := LineNo;
            if Taxable then
                PayrollExpBuffer."Pay Type" := CEMPostingSetup."HISPay Type taxable"
            else
                PayrollExpBuffer."Pay Type" := CEMPostingSetup."HISPay Type";
            PayrollExpBuffer.Date := DocumentDate;
            PayrollExpBuffer."Employee No." := ContiniaUserSetup."HISEmployee (Salary)";
            PayrollExpBuffer.Value := Amount;
            PayrollExpBuffer."In Period" := TVSetupVol1T."GE/Begin of Current Period";
            PayrollExpBuffer."Record Origin" := PayrollExpBuffer."Record Origin"::"Travel Expenses";
            PayrollExpBuffer.Insert(false);
        end else begin
            PayrollExpBuffer.Value += Amount;
            PayrollExpBuffer."Record Origin" := PayrollExpBuffer."Record Origin"::"Travel Expenses";
            PayrollExpBuffer.Modify(false);
        end;
    end;
}
