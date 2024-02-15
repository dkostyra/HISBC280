codeunit 50202 "HISSAP Payroll Data Management"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     132          Created
    //                         218          Added new Functions
    //                         296          Handle "Record Origin"
    //                         534          Bugfix
    // 001 2022-03-31  stw     HOER46-15    SuppressCommit in GenJnlLine

    Permissions = TableData "Vendor Ledger Entry" = rimd;

    trigger OnRun()
    begin
    end;

    var
        C_CRKPeriodError: Label 'A Travel already exists within the period in TE-Account %1.';

    internal procedure FillPayrollDataBuffer(AccountNoPar: Code[20]; PartAccNoPar: Integer; ReversePar: Boolean)
    var
        PayrollExpBufferLoc: Record "SAP Payroll Data Exp. Buffer";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        TEPstdPartAccountLineLoc: Record "CRK Posted Part Account Line";
        TVSetupVol1TLoc: Record TempVisionSetupVol1TVX;
        LineNoLoc: Integer;
        PayrollExpBufferLoc2: Record "SAP Payroll Data Exp. Buffer";
    begin
        SAPInterfaceSetupLoc.Get;
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            exit;
        end;
        TVSetupVol1TLoc.Get('1');
        TEPstdPartAccountLineLoc.SetRange(TEPstdPartAccountLineLoc."Account No.", AccountNoPar);
        if not ReversePar then begin
            TEPstdPartAccountLineLoc.SetRange(TEPstdPartAccountLineLoc."Part Account No.", PartAccNoPar);
        end;
        if TEPstdPartAccountLineLoc.FINDSET(FALSE) then begin
            repeat
                PayrollExpBufferLoc.SetRange("Pay Type", TEPstdPartAccountLineLoc."Pay Type");
                PayrollExpBufferLoc.SetRange("Employee No.", TEPstdPartAccountLineLoc."Employee No.");
                PayrollExpBufferLoc.SetRange(Date, TEPstdPartAccountLineLoc.Date);
                if not PayrollExpBufferLoc.FindLast then begin
                    PayrollExpBufferLoc.Reset;
                    if PayrollExpBufferLoc.FindLast then begin
                        LineNoLoc := PayrollExpBufferLoc."Line No." + 1;
                    end else begin
                        LineNoLoc := 1;
                    end;
                    PayrollExpBufferLoc.Init;
                    PayrollExpBufferLoc."Line No." := LineNoLoc;
                    PayrollExpBufferLoc."Pay Type" := TEPstdPartAccountLineLoc."Pay Type";
                    PayrollExpBufferLoc.Date := TEPstdPartAccountLineLoc.Date;
                    PayrollExpBufferLoc."Employee No." := TEPstdPartAccountLineLoc."Employee No.";
                    PayrollExpBufferLoc.Value := TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                    PayrollExpBufferLoc."In Period" := TVSetupVol1TLoc."GE/Begin of Current Period";
                    PayrollExpBufferLoc."Record Origin" := PayrollExpBufferLoc."Record Origin"::"Travel Expenses";
                    PayrollExpBufferLoc.Insert(false);
                end else begin
                    PayrollExpBufferLoc2.Reset;
                    if PayrollExpBufferLoc2.FindLast then begin
                        LineNoLoc := PayrollExpBufferLoc2."Line No." + 1;
                    end else begin
                        LineNoLoc := 1;
                    end;
                    if ReversePar then begin
                        if TVSetupVol1TLoc."GE/Begin of Current Period" = PayrollExpBufferLoc."In Period" then begin
                            if PayrollExpBufferLoc.Cancelled then begin
                                PayrollExpBufferLoc.Value += TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                            end else begin
                                PayrollExpBufferLoc.Value -= TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                            end;
                        end else begin
                            PayrollExpBufferLoc.Init;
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
                    end else begin
                        if PayrollExpBufferLoc.Cancelled then begin
                            PayrollExpBufferLoc.Init;
                            PayrollExpBufferLoc."Line No." := LineNoLoc;
                            PayrollExpBufferLoc."Pay Type" := TEPstdPartAccountLineLoc."Pay Type";
                            PayrollExpBufferLoc.Date := TEPstdPartAccountLineLoc.Date;
                            PayrollExpBufferLoc."Employee No." := TEPstdPartAccountLineLoc."Employee No.";
                            PayrollExpBufferLoc.Value := TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                            PayrollExpBufferLoc."In Period" := TVSetupVol1TLoc."GE/Begin of Current Period";
                            PayrollExpBufferLoc."Record Origin" := PayrollExpBufferLoc."Record Origin"::"Travel Expenses";
                            PayrollExpBufferLoc.Insert(false);
                        end else begin
                            PayrollExpBufferLoc.Value += TEPstdPartAccountLineLoc."Total Payed Amount (LCY)";
                        end;
                    end;
                    PayrollExpBufferLoc."Record Origin" := PayrollExpBufferLoc."Record Origin"::"Travel Expenses";
                    PayrollExpBufferLoc.Modify(false);
                end;
            until TEPstdPartAccountLineLoc.Next = 0;
            FillAndPostGenJnlLine(AccountNoPar, ReversePar);
        end;
    end;

    internal procedure FillAndPostGenJnlLine(DocumentNoPar: Code[20]; ReversePar: Boolean)
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        VendorLedgerEntryLoc: Record "Vendor Ledger Entry";
        GenJournalLineLoc: Record "Gen. Journal Line";
        OPplusPmtSetupLoc: Record "OPP Payment Export Setup";
        C_PmtFrom: Label 'Payment from:';
        PaymentMethodLoc: Record "Payment Method";
        GenJournalBatchLoc: Record "Gen. Journal Batch";
        NoSeriesManagementLoc: Codeunit NoSeriesManagement;
        C_JnlTemplName: Label 'TE-Lines';
        LineNoLoc: Integer;
        C_RefundFrom: Label 'Refund from: ';
    begin
        OPplusPmtSetupLoc.Get;
        SAPInterfaceSetupLoc.Get;
        SAPInterfaceSetupLoc.TestField("Jnl. Tmp. Name f. bal. Vend.");
        SAPInterfaceSetupLoc.TestField("Jnl. Batch f. bal. Vend");
        GenJournalBatchLoc.Get(SAPInterfaceSetupLoc."Jnl. Tmp. Name f. bal. Vend.", SAPInterfaceSetupLoc."Jnl. Batch f. bal. Vend");
        GenJournalLineLoc.SetRange("Journal Batch Name", SAPInterfaceSetupLoc."Jnl. Batch f. bal. Vend");
        GenJournalLineLoc.SetRange("Journal Template Name", SAPInterfaceSetupLoc."Jnl. Tmp. Name f. bal. Vend.");
        if GenJournalLineLoc.FindLast then begin
            LineNoLoc := GenJournalLineLoc."Line No." + 10000;
        end else begin
            LineNoLoc := 10000;
        end;

        GenJournalLineLoc.Reset;
        VendorLedgerEntryLoc.SetRange("Document No.", DocumentNoPar);
        VendorLedgerEntryLoc.SetRange(Open, true);
        VendorLedgerEntryLoc.SetAutoCalcFields(Amount, "Amount (LCY)");
        if VendorLedgerEntryLoc.FindFirst then begin
            GenJournalLineLoc.Init;
            // START KVS001.stw
            GenJournalLineLoc.SetSuppressCommit := true;
            // STOP KVS001.stw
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
            GenJournalLineLoc.Validate("Applies-to Doc. No.", VendorLedgerEntryLoc."Document No.");
            GenJournalLineLoc."Due Date" := CalcDate(OPplusPmtSetupLoc."Pmt. Interval Due Date", WorkDate);
            GenJournalLineLoc."External Document No." := VendorLedgerEntryLoc."Document No.";
            GenJournalLineLoc.Validate("Currency Code", VendorLedgerEntryLoc."Currency Code");
            GenJournalLineLoc."Reason Code" := VendorLedgerEntryLoc."Reason Code";
            GenJournalLineLoc."System-Created Entry" := true;
            GenJournalLineLoc."Source Code" := VendorLedgerEntryLoc."Source Code";
            GenJournalLineLoc."Payment Method Code" := SAPInterfaceSetupLoc."SAP Payment Method Code";
            GenJournalLineLoc."Source Code" := SAPInterfaceSetupLoc."SAP Source Code";
            GenJournalLineLoc."Bal. Account Type" := GenJournalLineLoc."Bal. Account Type"::"G/L Account";
            GenJournalLineLoc.Validate("Bal. Account No.", GenJournalBatchLoc."Bal. Account No.");
            GenJournalLineLoc.Validate("Shortcut Dimension 1 Code", VendorLedgerEntryLoc."Global Dimension 1 Code");
            GenJournalLineLoc.Validate("Shortcut Dimension 2 Code", VendorLedgerEntryLoc."Global Dimension 2 Code");
            GenJournalLineLoc.Insert(true);
            // START KVS001.stw
            GenJournalLineLoc.SetSuppressCommit := false;
            // STOP KVS001.stw
            PostGenJnlLine(GenJournalLineLoc."Document No.");
        end;
    end;

    internal procedure PostGenJnlLine(DocumentNoPar: Code[20])
    var
        GenJournalLineLoc: Record "Gen. Journal Line";
        GenJournalLineLoc2: Record "Gen. Journal Line";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        GenJnlPostLineLoc: Codeunit "Gen. Jnl.-Post Line";
    begin
        SAPInterfaceSetupLoc.Get;
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            exit;
        end;
        SAPInterfaceSetupLoc.TestField("Jnl. Tmp. Name f. bal. Vend.");
        SAPInterfaceSetupLoc.TestField("Jnl. Batch f. bal. Vend");
        GenJournalLineLoc.Reset;
        GenJournalLineLoc.SetRange("Journal Batch Name", SAPInterfaceSetupLoc."Jnl. Batch f. bal. Vend");
        GenJournalLineLoc.SetRange("Journal Template Name", SAPInterfaceSetupLoc."Jnl. Tmp. Name f. bal. Vend.");
        GenJournalLineLoc.SetRange("Document No.", DocumentNoPar);
        if GenJournalLineLoc.FINDSET(FALSE) then begin
            if SAPInterfaceSetupLoc."Auto close Vend. Ledg. Entry" then begin
                repeat
                    Clear(GenJnlPostLineLoc);
                    GenJnlPostLineLoc.RunWithCheck(GenJournalLineLoc);
                    if GenJournalLineLoc2.Get(GenJournalLineLoc."Journal Template Name", GenJournalLineLoc."Journal Batch Name", GenJournalLineLoc."Line No.") then begin
                        GenJournalLineLoc2.Delete(false);
                    end;
                until GenJournalLineLoc.Next = 0;
            end;
        end;
    end;

    local procedure _Subscriber_()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5050255, 'OnAfterValidateEvent', 'Departure Date', false, false)]
    local procedure CheckStartPeriodOnCRKAccount(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        CRKAccountLoc: Record "CRK Part Account";
        CRKPostedPartAccountLoc: Record "CRK Posted Part Account";
    begin
        SAPInterfaceSetupLoc.Get;
        if not SAPInterfaceSetupLoc."SAP Interface active" or Rec.IsTemporary then begin
            exit;
        end;

        CRKAccountLoc.SetRange("Employee No.", Rec."Employee No.");
        CRKAccountLoc.SetFilter("Account No.", '<>%1', Rec."Account No.");
        if CRKAccountLoc.FINDSET(FALSE) then begin
            repeat
                if (CRKAccountLoc."Arrival Date" >= Rec."Departure Date") and
                   (CRKAccountLoc."Departure Date" <= Rec."Departure Date")
                then begin
                    Error(C_CRKPeriodError, CRKAccountLoc."Account No.");
                end;
            until CRKAccountLoc.Next = 0;
        end;
        CRKPostedPartAccountLoc.SetRange("Employee No.", Rec."Employee No.");
        CRKPostedPartAccountLoc.SetRange("Account State", CRKPostedPartAccountLoc."Account State"::Posted);
        CRKPostedPartAccountLoc.SetFilter("Account No.", '<>%1', CRKPostedPartAccountLoc."Account No.");
        if CRKPostedPartAccountLoc.FINDSET(FALSE) then begin
            repeat
                if (CRKPostedPartAccountLoc."Arrival Date" >= Rec."Departure Date") and
                   (CRKPostedPartAccountLoc."Departure Date" <= Rec."Departure Date")
                then begin
                    Error(C_CRKPeriodError, CRKPostedPartAccountLoc."Account No.");
                end;
            until CRKAccountLoc.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5050255, 'OnAfterValidateEvent', 'Arrival Date', false, false)]
    local procedure CheckEndPeriodOnCRKAccount(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        CRKAccountLoc: Record "CRK Part Account";
        CRKPostedPartAccountLoc: Record "CRK Posted Part Account";
    begin
        SAPInterfaceSetupLoc.Get;
        if not SAPInterfaceSetupLoc."SAP Interface active" or Rec.IsTemporary then begin
            exit;
        end;

        CRKAccountLoc.SetRange("Employee No.", Rec."Employee No.");
        CRKAccountLoc.SetFilter("Account No.", '<>%1', Rec."Account No.");
        if CRKAccountLoc.FINDSET(FALSE) then begin
            repeat
                if (CRKAccountLoc."Departure Date" <= Rec."Arrival Date") and
                   (CRKAccountLoc."Arrival Date" >= Rec."Arrival Date")
                then begin
                    Error(C_CRKPeriodError, CRKAccountLoc."Account No.");
                end;
            until CRKAccountLoc.Next = 0;
        end;
        CRKPostedPartAccountLoc.SetRange("Employee No.", Rec."Employee No.");
        CRKPostedPartAccountLoc.SetRange("Account State", CRKPostedPartAccountLoc."Account State"::Posted);
        CRKPostedPartAccountLoc.SetFilter("Account No.", '<>%1', CRKPostedPartAccountLoc."Account No.");
        if CRKPostedPartAccountLoc.FINDSET(FALSE) then begin
            repeat
                if (CRKPostedPartAccountLoc."Arrival Date" >= Rec."Departure Date") and
                   (CRKPostedPartAccountLoc."Departure Date" <= Rec."Departure Date")
                then begin
                    Error(C_CRKPeriodError, CRKPostedPartAccountLoc."Account No.");
                end;
            until CRKAccountLoc.Next = 0;
        end;
    end;
}

