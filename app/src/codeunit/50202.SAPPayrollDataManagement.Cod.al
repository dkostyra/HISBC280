// TODO HIS Reisekosten Neues Modul Continia? - Schnittstelle eingehend, schließt offene Kreditorenposten
codeunit 50202 "HISSAP Payroll Data Management"
{
    Permissions = tabledata "Vendor Ledger Entry" = rimd;

    var
        C_CRKPeriodError: Label 'A Travel already exists within the period in TE-Account %1.';

    internal procedure FillAndPostGenJnlLine(DocumentNoPar: Code[20]; ReversePar: Boolean)
    var
        GenJournalBatchLoc: Record "Gen. Journal Batch";
        GenJournalLineLoc: Record "Gen. Journal Line";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        OPplusPmtSetupLoc: Record "OPP Payment Export Setup";
        VendorLedgerEntryLoc: Record "Vendor Ledger Entry";
        LineNoLoc: Integer;
        C_PmtFrom: Label 'Payment from:';
        C_RefundFrom: Label 'Refund from: ';
    begin
        OPplusPmtSetupLoc.Get();
        SAPInterfaceSetupLoc.Get();
        SAPInterfaceSetupLoc.TestField("Jnl. Tmp. Name f. bal. Vend.");
        SAPInterfaceSetupLoc.TestField("Jnl. Batch f. bal. Vend");
        GenJournalBatchLoc.Get(SAPInterfaceSetupLoc."Jnl. Tmp. Name f. bal. Vend.", SAPInterfaceSetupLoc."Jnl. Batch f. bal. Vend");
        GenJournalLineLoc.SetRange("Journal Batch Name", SAPInterfaceSetupLoc."Jnl. Batch f. bal. Vend");
        GenJournalLineLoc.SetRange("Journal Template Name", SAPInterfaceSetupLoc."Jnl. Tmp. Name f. bal. Vend.");
        if GenJournalLineLoc.FindLast() then
            LineNoLoc := GenJournalLineLoc."Line No." + 10000
        else
            LineNoLoc := 10000;

        GenJournalLineLoc.Reset();
        VendorLedgerEntryLoc.SetRange("Document No.", DocumentNoPar);
        VendorLedgerEntryLoc.SetRange(Open, true);
        VendorLedgerEntryLoc.SetAutoCalcFields("Remaining Amount");
        if VendorLedgerEntryLoc.FindFirst() then begin
            GenJournalLineLoc.Init();
            GenJournalLineLoc.SetSuppressCommit := true;
            GenJournalLineLoc."Journal Template Name" := SAPInterfaceSetupLoc."Jnl. Tmp. Name f. bal. Vend.";
            GenJournalLineLoc."Journal Batch Name" := SAPInterfaceSetupLoc."Jnl. Batch f. bal. Vend";
            GenJournalLineLoc."Line No." := LineNoLoc;
            GenJournalLineLoc."Posting Date" := VendorLedgerEntryLoc."Posting Date";
            GenJournalLineLoc."Document Date" := VendorLedgerEntryLoc."Document Date";
            GenJournalLineLoc."Account Type" := GenJournalLineLoc."Account Type"::Vendor;
            GenJournalLineLoc.Validate("Account No.", VendorLedgerEntryLoc."Vendor No.");
            GenJournalLineLoc."Document No." := VendorLedgerEntryLoc."Document No.";
            if ReversePar then begin
                GenJournalLineLoc.Validate("Document Type", GenJournalLineLoc."Document Type"::Refund);
                GenJournalLineLoc.Validate("Applies-to Doc. Type", GenJournalLineLoc."Applies-to Doc. Type"::"Credit Memo");
                GenJournalLineLoc.Description := C_RefundFrom + Format(VendorLedgerEntryLoc."Posting Date");
            end else begin
                GenJournalLineLoc.Validate("Document Type", GenJournalLineLoc."Document Type"::Payment);
                GenJournalLineLoc.Validate("Applies-to Doc. Type", GenJournalLineLoc."Applies-to Doc. Type"::Invoice);
                GenJournalLineLoc.Description := C_PmtFrom + Format(VendorLedgerEntryLoc."Posting Date");
            end;
            GenJournalLineLoc.Validate(Amount, -VendorLedgerEntryLoc."Remaining Amount");
            GenJournalLineLoc.Validate("Applies-to Doc. No.", VendorLedgerEntryLoc."Document No.");
            GenJournalLineLoc."Due Date" := CalcDate(OPplusPmtSetupLoc."Pmt. Interval Due Date", WorkDate());
            GenJournalLineLoc."External Document No." := VendorLedgerEntryLoc."Document No.";
            GenJournalLineLoc.Validate("Currency Code", VendorLedgerEntryLoc."Currency Code");
            GenJournalLineLoc."Reason Code" := VendorLedgerEntryLoc."Reason Code";
            GenJournalLineLoc."System-Created Entry" := true;
            GenJournalLineLoc."Source Code" := VendorLedgerEntryLoc."Source Code";
            GenJournalLineLoc."Payment Method Code" := SAPInterfaceSetupLoc."SAP Payment Method Code";
            GenJournalLineLoc."Source Code" := SAPInterfaceSetupLoc."SAP Source Code";
            GenJournalLineLoc."Bal. Account Type" := GenJournalLineLoc."Bal. Account Type"::"G/L Account";
            GenJournalLineLoc.Validate("Bal. Account No.", GenJournalBatchLoc."Bal. Account No.");
            GenJournalLineLoc.Validate("Dimension Set ID", VendorLedgerEntryLoc."Dimension Set ID");
            //GenJournalLineLoc.Validate("Shortcut Dimension 1 Code", VendorLedgerEntryLoc."Global Dimension 1 Code");
            //GenJournalLineLoc.Validate("Shortcut Dimension 2 Code", VendorLedgerEntryLoc."Global Dimension 2 Code");

            GenJournalLineLoc.Insert(true);
            GenJournalLineLoc.SetSuppressCommit := false;
            PostGenJnlLine(GenJournalLineLoc."Document No.");
        end;
    end;

    internal procedure FillPayrollDataBuffer(AccountNoPar: Code[20]; PartAccNoPar: Integer; ReversePar: Boolean)
    var
        TEPstdPartAccountLineLoc: Record "CRK Posted Part Account Line";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        PayrollExpBufferLoc: Record "SAP Payroll Data Exp. Buffer";
        PayrollExpBufferLoc2: Record "SAP Payroll Data Exp. Buffer";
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

    internal procedure FillPayrollDataBufferForCEM(ContiniaUserID: Code[50]; DocumentType: Option Mileage,Expense,"Per Diem"; DocumentDate: Date; No: Code[20]; Amount: Decimal)
    var
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        TVSetupVol1T: Record TempVisionSetupVol1TVX;
        ContiniaUserSetup: Record "CDC Continia User Setup";
        CEMPostingSetup: Record "CEM Posting Setup";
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

        InsertPayrollBuffer(TVSetupVol1T, ContiniaUserSetup, CEMPostingSetup, DocumentDate, Amount);
    end;

    internal procedure FillPayrollDataBufferForCEMPerDiem(ContiniaUserID: Code[50]; PerDiem: Record "CEM Per Diem")
    var
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        TVSetupVol1T: Record TempVisionSetupVol1TVX;
        ContiniaUserSetup: Record "CDC Continia User Setup";
        CEMPostingSetup: Record "CEM Posting Setup";
        PerDiemDetail: Record "CEM Per Diem Detail";
        PerDiemPostingGroup: Record "CEM Per Diem Posting Group v.2";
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
                    InsertPayrollBuffer(TVSetupVol1T, ContiniaUserSetup, CEMPostingSetup, PerDiemDetail.Date, PerDiemDetail."Accommodation Allowance Amount");
                end;
                if PerDiemDetail.Breakfast or PerDiemDetail.Lunch or PerDiemDetail.Dinner then begin
                    PerDiemPostingGroup.SetRange("Per Diem Group Code", PerDiem."Per Diem Group Code");
                    PerDiemPostingGroup.SetRange("Destination Country/Region", PerDiem."Destination Country/Region");
                    PerDiemPostingGroup.FindFirst();
                    CEMPostingSetup.Get(CEMPostingSetup.Type::"Per Diem", PerDiemPostingGroup."Meal Allowance Code");
                    InsertPayrollBuffer(TVSetupVol1T, ContiniaUserSetup, CEMPostingSetup, PerDiemDetail.Date, PerDiemDetail."Meal Allowance Amount");
                end;
            until PerDiemDetail.Next() = 0;
    end;

    local procedure InsertPayrollBuffer(TVSetupVol1T: Record TempVisionSetupVol1TVX; ContiniaUserSetup: Record "CDC Continia User Setup"; CEMPostingSetup: Record "CEM Posting Setup"; DocumentDate: Date; Amount: Decimal)
    var
        PayrollExpBuffer: Record "SAP Payroll Data Exp. Buffer";
        LineNo: Integer;
    begin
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

    internal procedure PostGenJnlLine(DocumentNoPar: Code[20])
    var
        GenJournalLineLoc: Record "Gen. Journal Line";
        GenJournalLineLoc2: Record "Gen. Journal Line";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        GenJnlPostLineLoc: Codeunit "Gen. Jnl.-Post Line";
    begin
        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" then
            exit;
        SAPInterfaceSetupLoc.TestField("Jnl. Tmp. Name f. bal. Vend.");
        SAPInterfaceSetupLoc.TestField("Jnl. Batch f. bal. Vend");
        GenJournalLineLoc.Reset();
        GenJournalLineLoc.SetRange("Journal Batch Name", SAPInterfaceSetupLoc."Jnl. Batch f. bal. Vend");
        GenJournalLineLoc.SetRange("Journal Template Name", SAPInterfaceSetupLoc."Jnl. Tmp. Name f. bal. Vend.");
        GenJournalLineLoc.SetRange("Document No.", DocumentNoPar);
        if GenJournalLineLoc.FindSet(false) then
            if SAPInterfaceSetupLoc."Auto close Vend. Ledg. Entry" then
                repeat
                    Clear(GenJnlPostLineLoc);
                    GenJnlPostLineLoc.RunWithCheck(GenJournalLineLoc);
                    if GenJournalLineLoc2.Get(GenJournalLineLoc."Journal Template Name", GenJournalLineLoc."Journal Batch Name", GenJournalLineLoc."Line No.") then
                        GenJournalLineLoc2.Delete(false);
                until GenJournalLineLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"CRK Part Account", OnAfterValidateEvent, "Arrival Date", false, false)]
    local procedure CheckEndPeriodOnCRKAccount(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    var
        CRKAccountLoc: Record "CRK Part Account";
        CRKPostedPartAccountLoc: Record "CRK Posted Part Account";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
    begin
        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" or Rec.IsTemporary then
            exit;

        CRKAccountLoc.SetRange("Employee No.", Rec."Employee No.");
        CRKAccountLoc.SetFilter("Account No.", '<>%1', Rec."Account No.");
        if CRKAccountLoc.FindSet(false) then
            repeat
                if (CRKAccountLoc."Departure Date" <= Rec."Arrival Date") and
                   (CRKAccountLoc."Arrival Date" >= Rec."Arrival Date")
                then
                    Error(C_CRKPeriodError, CRKAccountLoc."Account No.");
            until CRKAccountLoc.Next() = 0;
        CRKPostedPartAccountLoc.SetRange("Employee No.", Rec."Employee No.");
        CRKPostedPartAccountLoc.SetRange("Account State", CRKPostedPartAccountLoc."Account State"::Posted);
        CRKPostedPartAccountLoc.SetFilter("Account No.", '<>%1', CRKPostedPartAccountLoc."Account No.");
        if CRKPostedPartAccountLoc.FindSet(false) then
            repeat
                if (CRKPostedPartAccountLoc."Arrival Date" >= Rec."Departure Date") and
                   (CRKPostedPartAccountLoc."Departure Date" <= Rec."Departure Date")
                then
                    Error(C_CRKPeriodError, CRKPostedPartAccountLoc."Account No.");
            until CRKPostedPartAccountLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"CRK Part Account", OnAfterValidateEvent, "Departure Date", false, false)]
    local procedure CheckStartPeriodOnCRKAccount(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    var
        CRKAccountLoc: Record "CRK Part Account";
        CRKPostedPartAccountLoc: Record "CRK Posted Part Account";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
    begin
        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" or Rec.IsTemporary then
            exit;

        CRKAccountLoc.SetRange("Employee No.", Rec."Employee No.");
        CRKAccountLoc.SetFilter("Account No.", '<>%1', Rec."Account No.");
        if CRKAccountLoc.FindSet(false) then
            repeat
                if (CRKAccountLoc."Arrival Date" >= Rec."Departure Date") and
                   (CRKAccountLoc."Departure Date" <= Rec."Departure Date")
                then
                    Error(C_CRKPeriodError, CRKAccountLoc."Account No.");
            until CRKAccountLoc.Next() = 0;
        CRKPostedPartAccountLoc.SetRange("Employee No.", Rec."Employee No.");
        CRKPostedPartAccountLoc.SetRange("Account State", CRKPostedPartAccountLoc."Account State"::Posted);
        CRKPostedPartAccountLoc.SetFilter("Account No.", '<>%1', CRKPostedPartAccountLoc."Account No.");
        if CRKPostedPartAccountLoc.FindSet(false) then
            repeat
                if (CRKPostedPartAccountLoc."Arrival Date" >= Rec."Departure Date") and
                   (CRKPostedPartAccountLoc."Departure Date" <= Rec."Departure Date")
                then
                    Error(C_CRKPeriodError, CRKPostedPartAccountLoc."Account No.");
            until CRKPostedPartAccountLoc.Next() = 0;
    end;
}
