codeunit 50085 HISAdvanceManagement
{
    var
        GlobalSaveDSalesHeader: Record "Sales Header";
        SaveLastEntryNo, AdvInvoicesCounter : Integer;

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

    internal procedure CreateSalesInvoice(KVSADVAdvanceChain: Record KVSADVAdvanceChain; CallingKVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry"; var AdvInvoiceNo: Code[20]; var AdvInvCounter: Integer);
    var
        CustomerReference: Record "HISCustomer Reference";
        Job: Record Job;
        KVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
        JobPSPLine: Record KVSPSAJobPSPLine;
        SalesOrderHeader: Record "Sales Header";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        HISManagement: Codeunit "HIS Management";
        BillToCustNo: Code[20];
        NextLineNo: Integer;
    begin
        SalesHeader.Init();  //New SalesHeader, blank it for testing if it has been created

        KVSADVAdvancePlanningEntry := CallingKVSADVAdvancePlanningEntry;
        //KVSADVAdvancePlanningEntry.TestField("Refer to Sales", FALSE);
        KVSADVAdvancePlanningEntry.TestField("Advance Invoice No.", '');
        KVSADVAdvancePlanningEntry.TestField("HISG/L Account No.");

        if KVSADVAdvanceChain."Source Table ID" = Database::"Sales Header" then
            SalesOrderHeader.GetBySystemId(KVSADVAdvanceChain."Source Record SystemID")
        else
            Job.GetBySystemId(KVSADVAdvanceChain."Source Record SystemID");

        BillToCustNo := CallingKVSADVAdvancePlanningEntry."Source Account No.";
        if KVSADVAdvancePlanningEntry."HISCustomer Reference No." <> '' then begin
            CustomerReference.SetRange("Customer Reference No.", KVSADVAdvancePlanningEntry."HISCustomer Reference No.");
            CustomerReference.SetRange("Job No.", KVSADVAdvancePlanningEntry."Job No.");
            CustomerReference.FindFirst;
            BillToCustNo := CustomerReference."Customer No.";
        end;
        if (GlobalSaveDSalesHeader."No." <> '') and // salesHeader has been inserted
           (GlobalSaveDSalesHeader."Bill-to Customer No." = BillToCustNo) and
           (GlobalSaveDSalesHeader.SystemId = KVSADVAdvanceChain."Source Record SystemID")
        then begin
            //use the same SalesHeader
            SalesHeader := GlobalSaveDSalesHeader;
            NextLineNo := SaveLastEntryNo;
        end else begin
            SalesHeader.INIT;
            SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
            SalesHeader.KVSADVAdvance := false;
            SalesHeader."KVSADVAdvance Document Type" := SalesHeader."KVSADVAdvance Document Type"::" ";
            SalesHeader."No." := '';
            SalesHeader.Insert(true);
            if KVSADVAdvancePlanningEntry."Date of Invoice" <> 0D then
                SalesHeader."Posting Date" := KVSADVAdvancePlanningEntry."Date of Invoice";
            if SalesHeader."Posting Date" = 0D then
                SalesHeader."Posting Date" := WorkDate();
            SalesHeader.Validate("Posting Date");

            if KVSADVAdvanceChain."Source Table ID" = Database::"Job" then begin
                //SalesHeader.SetCurrentFieldNo(SalesHeader.FIELDNO("Job No."));
                SalesHeader.Validate("KVSPSAJob No.", Job."No.");
            end;
            SalesHeader."KVSPSAEfficiency Period" := FORMAT(KVSADVAdvancePlanningEntry."Date of Invoice");
            if KVSADVAdvancePlanningEntry."HISCustomer Reference No." = '' then begin
                if KVSADVAdvanceChain."Source Table ID" = Database::"Job" then begin
                    SalesHeader.Validate("Sell-to Customer No.", Job."Sell-to Customer No.");
                    if (Job."Bill-to Customer No." <> SalesHeader."Bill-to Customer No.") then begin
                        SalesHeader.SetHideValidationDialog(true);
                        SalesHeader.Validate("Bill-to Customer No.", Job."Bill-to Customer No.");
                    end;
                end else begin
                    SalesHeader.Validate("Sell-to Customer No.", SalesOrderHeader."Sell-to Customer No.");
                    if (SalesOrderHeader."Bill-to Customer No." <> SalesHeader."Bill-to Customer No.") then begin
                        SalesHeader.SetHideValidationDialog(true);
                        SalesHeader.Validate("Bill-to Customer No.", SalesOrderHeader."Bill-to Customer No.");
                    end;
                end;
            end else begin
                CustomerReference.SetRange("Customer Reference No.", KVSADVAdvancePlanningEntry."HISCustomer Reference No.");
                CustomerReference.SetRange("Job No.", KVSADVAdvancePlanningEntry."Job No.");
                CustomerReference.FindFirst;
                SalesHeader.Validate("Sell-to Customer No.", CustomerReference."Customer No.");
                SalesHeader."Your Reference" := CustomerReference."Customer Reference No.";
            end;
            // TODO Validate nicht möglich, da Debitornr. in ADV in Verkaufskopf und Anzahlungsstrang gleich sein muss
            //SalesHeader.Validate("KVSADVAdvance Chain No.", KVSADVAdvanceChain."Entry No.");
            SalesHeader."KVSADVPost ClosingInvoice" := SalesHeader."KVSADVPost ClosingInvoice"::"No CI";

            if SalesHeader."Payment Terms Code" <> KVSADVAdvancePlanningEntry."Payment Terms Code" then
                SalesHeader.Validate("Payment Terms Code", KVSADVAdvancePlanningEntry."Payment Terms Code");
            if KVSADVAdvanceChain."Prices Including VAT" <> SalesHeader."Prices Including VAT" then
                SalesHeader."Prices Including VAT" := KVSADVAdvanceChain."Prices Including VAT";
            SalesHeader.Modify(true);
            NextLineNo := 10000;
            AdvInvoicesCounter := AdvInvoicesCounter + 1;
            GlobalSaveDSalesHeader := SalesHeader;
        end;
        HISManagement.CopyLinkfromAdvToSalesInvoice(CallingKVSADVAdvancePlanningEntry, SalesHeader);
        SalesLine.INIT;
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        SalesLine."Line No." := NextLineNo;
        NextLineNo := NextLineNo + 10000;
        SalesLine.INSERT(true);
        SaveLastEntryNo := NextLineNo;

        SalesLine.Validate(Type, SalesLine.Type::"G/L Account");   // this is incl. finding SalesLineLoc."No."
        SalesLine.Validate("No.", KVSADVAdvancePlanningEntry."HISG/L Account No.");
        SalesLine.Description := CopyStr(KVSADVAdvancePlanningEntry.Description, 1, MAXSTRLEN(SalesLine.Description));
        SalesLine."Description 2" := CopyStr(KVSADVAdvancePlanningEntry."Description 2", 1, MAXSTRLEN(SalesLine."Description 2"));

        if (KVSADVAdvanceChain."Source Table ID" = Database::"Job") and
           (KVSADVAdvancePlanningEntry."Planing Type" = KVSADVAdvancePlanningEntry."Planing Type"::"Closing Invoice") then begin
            JobPSPLine.SetRange("Job No.", Job."No.");
            JobPSPLine.SetRange(Type, JobPSPLine.Type::"Work Package");
            JobPSPLine.SetRange("No.", KVSADVAdvancePlanningEntry."KVSPSAADVWork Package Code");
            JobPSPLine.SetRange(Active, true);
            if JobPSPLine.FindFirst() then
                SalesLine.Validate("Unit Price", JobPSPLine."Total Price (LCY)");
        end else
            SalesLine.Validate("Unit Price", KVSADVAdvancePlanningEntry."Adv.Amount");
        SalesLine.Validate(Quantity, 1);
        SalesLine.Validate("KVSADVAdvance Chain No.", KVSADVAdvanceChain."Entry No.");
        SalesLine."KVSADVEntry No. Planning Entry" := KVSADVAdvancePlanningEntry."Entry No.";
        SalesLine."Job No." := KVSADVAdvancePlanningEntry."Job No.";
        SalesLine."KVSPSAPhase Code" := KVSADVAdvancePlanningEntry."KVSPSAADVPhase Code";
        SalesLine."KVSPSATask Code" := KVSADVAdvancePlanningEntry."KVSPSAADVTask Code";
        SalesLine."KVSPSAStep Code" := KVSADVAdvancePlanningEntry."KVSPSAADVStep Code";
        SalesLine.Validate("KVSPSAWork Package Code", KVSADVAdvancePlanningEntry."KVSPSAADVWork Package Code");
        SalesLine."HISCustomer Reference" := KVSADVAdvancePlanningEntry."HISCustomer Reference No.";
        SalesLine.Modify(true);
        AdvInvCounter := AdvInvoicesCounter;
        if AdvInvoicesCounter = 1 then
            AdvInvoiceNo := SalesHeader."No.";
    end;
}