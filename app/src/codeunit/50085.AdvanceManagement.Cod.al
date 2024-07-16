codeunit 50085 HISAdvanceManagement
{
    var
        GlobalSaveDSalesHeader: Record "Sales Header";

    internal procedure CheckPlanEntryNo(SalesHeader: Record "Sales Header"): Boolean;
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("KVSADVEntry No. Planning Entry", 0);
        SalesLine.SetFilter(Type, '<>%1', Enum::"Sales Line Type"::" ");
        SalesLine.SetFilter("No.", '<>%1', '');
        exit(SalesLine.IsEmpty());
    end;

    internal procedure CreateSalesInvoice(CallingKVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry"; var advInvoiceNoVar: Code[20]; var advInvCounterVar: Integer);
    var
        rCustRef: Record "HISCustomer Reference";
        jobLoc: Record Job;
        KVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
        JobPSPLine: Record KVSPSAJobPSPLine;
        orderHeadLoc: Record "Sales Header";
        salesHeaderLoc: Record "Sales Header";
        salesLineLoc: Record "Sales Line";
        HISMgt: Codeunit "HIS Management";
        MyGLAcc: Code[20];
        tmpBillToCust: Code[20];
        H: Integer;
        I: Integer;
        M: Integer;
        NextLineNoLoc: Integer;
        S: Integer;
    begin
        /* // TODO JB Anzahlung
    salesHeaderLoc.INIT;  //New SalesHeader, blank it for testing if it has been created

    KVSADVAdvancePlanningEntry.GET(CallingKVSADVAdvancePlanningEntry."Entry No.");
    KVSADVAdvancePlanningEntry.CALCFIELDS("Refer to Sales");
    KVSADVAdvancePlanningEntry.TESTFIELD("Refer to Sales", FALSE);
    KVSADVAdvancePlanningEntry.TESTFIELD("Advance Invoice No.", '');
    IF KVSADVAdvancePlanningEntry."Planing Type" IN [KVSADVAdvancePlanningEntry."Planing Type"::"Closing Invoice", KVSADVAdvancePlanningEntry."Planing Type"::"Sales Invoice"] THEN
        KVSADVAdvancePlanningEntry.TESTFIELD("G/L Account No.");

    IF CallingKVSADVAdvancePlanningEntry."Source Type" = CallingKVSADVAdvancePlanningEntry."Source Type"::Sales THEN BEGIN
        orderHeadLoc.GET(orderHeadLoc."Document Type"::Order, CallingKVSADVAdvancePlanningEntry."Source No.");
    END ELSE BEGIN
        jobLoc.GET(CallingKVSADVAdvancePlanningEntry."Source No.");
    END;
    tmpBillToCust := CallingKVSADVAdvancePlanningEntry."Source Account No.";
    IF KVSADVAdvancePlanningEntry."HISCustomer Reference No." <> '' THEN BEGIN
        rCustRef.SETRANGE("Customer Reference No.", KVSADVAdvancePlanningEntry."HISCustomer Reference No.");
        rCustRef.SETRANGE("Job No.", KVSADVAdvancePlanningEntry."Job No.");
        rCustRef.FINDFIRST;
        tmpBillToCust := rCustRef."Customer No.";
    END;
    IF (GlobalSaveDSalesHeader."No." <> '') AND // salesHeader has been inserted
                                         //(SaveSalesHeader."Bill-to Customer No." = advPlanLinePar."Source Account No.") AND
       (GlobalSaveDSalesHeader."Bill-to Customer No." = tmpBillToCust) AND           // dako++
       (GlobalSaveDSalesHeader."Adv. Source No." = CallingKVSADVAdvancePlanningEntry."Source No.")
    THEN BEGIN
        //use the same SalesHeader
        salesHeaderLoc := GlobalSaveDSalesHeader;
        NextLineNoLoc := SaveLastEntryNo;
    END ELSE BEGIN
        salesHeaderLoc.INIT;
        salesHeaderLoc."Document Type" := salesHeaderLoc."Document Type"::Invoice;
        salesHeaderLoc.Advance := FALSE;
        salesHeaderLoc."Advance Document Type" := salesHeaderLoc."Advance Document Type"::" ";
        salesHeaderLoc."No." := '';
        salesHeaderLoc.INSERT(TRUE);
        IF KVSADVAdvancePlanningEntry."Date of Invoice" <> 0D THEN
            salesHeaderLoc."Posting Date" := KVSADVAdvancePlanningEntry."Date of Invoice";
        IF salesHeaderLoc."Posting Date" = 0D THEN
            salesHeaderLoc."Posting Date" := WORKDATE;
        salesHeaderLoc.VALIDATE("Posting Date");

        IF KVSADVAdvancePlanningEntry."Source Type" = KVSADVAdvancePlanningEntry."Source Type"::Job THEN BEGIN
            salesHeaderLoc.SetCurrentFieldNo(salesHeaderLoc.FIELDNO("Job No."));  // DAKO++
            salesHeaderLoc.VALIDATE("Job No.", KVSADVAdvancePlanningEntry."Source No.");
        END;
        //salesHeaderLoc.VALIDATE("Document Date",salesHeaderLoc."Posting Date");  //dako++
        salesHeaderLoc."Efficiency Period" := FORMAT(KVSADVAdvancePlanningEntry."Date of Invoice");  //HIS387.DAKO++
        IF KVSADVAdvancePlanningEntry."Customer Reference No." = '' THEN BEGIN
            IF CallingKVSADVAdvancePlanningEntry."Source Type" = CallingKVSADVAdvancePlanningEntry."Source Type"::Job THEN BEGIN
                salesHeaderLoc.VALIDATE("Sell-to Customer No.", jobLoc."Sell-to Customer No.");
                IF (jobLoc."Bill-to Customer No." <> salesHeaderLoc."Bill-to Customer No.") THEN BEGIN
                    salesHeaderLoc.SetHideValidationDialog(TRUE);
                    salesHeaderLoc.VALIDATE("Bill-to Customer No.", jobLoc."Bill-to Customer No.");
                END;
                salesHeaderLoc.VALIDATE("Adv. Source Type", salesHeaderLoc."Adv. Source Type"::Job);
                salesHeaderLoc.VALIDATE("Adv. Source No.", CallingKVSADVAdvancePlanningEntry."Source No.");
            END ELSE BEGIN
                salesHeaderLoc.VALIDATE("Sell-to Customer No.", orderHeadLoc."Sell-to Customer No.");
                IF (orderHeadLoc."Bill-to Customer No." <> salesHeaderLoc."Bill-to Customer No.") THEN BEGIN
                    salesHeaderLoc.SetHideValidationDialog(TRUE);
                    salesHeaderLoc.VALIDATE("Bill-to Customer No.", orderHeadLoc."Bill-to Customer No.");
                END;
                salesHeaderLoc.VALIDATE("Adv. Source Type", salesHeaderLoc."Adv. Source Type"::Sales);
                salesHeaderLoc.VALIDATE("Adv. Source No.", CallingKVSADVAdvancePlanningEntry."Source No.");
            END;
        END ELSE BEGIN
            rCustRef.SETRANGE("Customer Reference No.", KVSADVAdvancePlanningEntry."Customer Reference No.");
            rCustRef.SETRANGE("Job No.", KVSADVAdvancePlanningEntry."Job No.");
            rCustRef.FINDFIRST;
            salesHeaderLoc.VALIDATE("Sell-to Customer No.", rCustRef."Customer No.");
            salesHeaderLoc."Your Reference" := rCustRef."Customer Reference No.";
            salesHeaderLoc.VALIDATE("Adv. Source Type", salesHeaderLoc."Adv. Source Type"::Sales);
            salesHeaderLoc.VALIDATE("Adv. Source No.", CallingKVSADVAdvancePlanningEntry."Source No.");
        END;
        IF KVSADVAdvancePlanningEntry."Planing Type" = KVSADVAdvancePlanningEntry."Planing Type"::"Sales Invoice" THEN
            salesHeaderLoc."Post ClosingInvoice" := salesHeaderLoc."Post ClosingInvoice"::"Keine SR";

        IF salesHeaderLoc."Payment Terms Code" <> KVSADVAdvancePlanningEntry."Payment Terms Code" THEN
            salesHeaderLoc.VALIDATE("Payment Terms Code", KVSADVAdvancePlanningEntry."Payment Terms Code");
        IF KVSADVAdvancePlanningEntry."Prices Including VAT" <> salesHeaderLoc."Prices Including VAT" THEN
            salesHeaderLoc."Prices Including VAT" := KVSADVAdvancePlanningEntry."Prices Including VAT";
        salesHeaderLoc.MODIFY(TRUE);
        NextLineNoLoc := 10000;
        AdvInvoicesCounter := AdvInvoicesCounter + 1;
        GlobalSaveDSalesHeader := salesHeaderLoc;
    END;
    HISMgt.CopyLinkfromAdvToSalesInvoice(CallingKVSADVAdvancePlanningEntry, salesHeaderLoc);
    salesLineLoc.INIT;
    salesLineLoc."Document Type" := salesHeaderLoc."Document Type";
    salesLineLoc."Document No." := salesHeaderLoc."No.";
    salesLineLoc."Line No." := NextLineNoLoc;
    NextLineNoLoc := NextLineNoLoc + 10000;
    salesLineLoc.INSERT(TRUE);
    SaveLastEntryNo := NextLineNoLoc;

    salesLineLoc.VALIDATE(Type, salesLineLoc.Type::"G/L Account");   // this is incl. finding SalesLineLoc."No."
    IF KVSADVAdvancePlanningEntry."G/L Account No." <> '' THEN
        salesLineLoc.VALIDATE("No.", KVSADVAdvancePlanningEntry."G/L Account No.")
    ELSE BEGIN
        salesLineLoc.GetAdvGLAcc(MyGLAcc, salesHeaderLoc."Customer Posting Group");
        salesLineLoc.VALIDATE("No.", MyGLAcc);
    END;
    salesLineLoc.Description := COPYSTR(KVSADVAdvancePlanningEntry.Description, 1, MAXSTRLEN(salesLineLoc.Description));
    salesLineLoc."Description 2" := COPYSTR(KVSADVAdvancePlanningEntry."Description 2", 1, MAXSTRLEN(salesLineLoc."Description 2"));

    IF (KVSADVAdvancePlanningEntry."Source Type" = CallingKVSADVAdvancePlanningEntry."Source Type"::Job) AND
       (KVSADVAdvancePlanningEntry."Planing Type" = KVSADVAdvancePlanningEntry."Planing Type"::"Closing Invoice") THEN BEGIN
        JobPSPLine.SETRANGE("Job No.", jobLoc."No.");
        JobPSPLine.SETRANGE(Type, JobPSPLine.Type::"Work Package");
        JobPSPLine.SETRANGE("No.", KVSADVAdvancePlanningEntry."Source Work Package Code");
        JobPSPLine.SETRANGE(Active, TRUE);
        IF JobPSPLine.FINDFIRST THEN BEGIN
            salesLineLoc.VALIDATE("Unit Price", JobPSPLine."Total Price (LCY)");
        END;
    END ELSE
        salesLineLoc.VALIDATE("Unit Price", KVSADVAdvancePlanningEntry."Adv. Amount");
    salesLineLoc.VALIDATE(Quantity, 1);
    salesLineLoc."Adv. Source Type" := KVSADVAdvancePlanningEntry."Source Type";
    salesLineLoc."Adv. Source No." := KVSADVAdvancePlanningEntry."Source No.";

    salesLineLoc."Entry No. Planning Entry" := KVSADVAdvancePlanningEntry."Entry No.";
    salesLineLoc."Job No." := KVSADVAdvancePlanningEntry."Job No.";
    salesLineLoc."Phase Code" := KVSADVAdvancePlanningEntry."Phase Code";
    salesLineLoc."Task Code" := KVSADVAdvancePlanningEntry."Task Code";
    salesLineLoc."Step Code" := KVSADVAdvancePlanningEntry."Step Code";
    salesLineLoc.VALIDATE("Work Package Code", KVSADVAdvancePlanningEntry."Work Package Code");
    salesLineLoc."Customer Reference" := KVSADVAdvancePlanningEntry."Customer Reference No.";
    salesLineLoc.MODIFY(TRUE);
    advInvCounterVar := AdvInvoicesCounter;
    IF AdvInvoicesCounter = 1 THEN
        advInvoiceNoVar := salesHeaderLoc."No.";
    */ // END TODO
    end;
}