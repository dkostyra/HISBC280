codeunit 50055 "HISNew Audit Management"
{

    trigger OnRun()
    begin
    end;

    var
        txtAuditExpired: Label 'Reference Date for Audit Sequence too old.';
        txtNoStdAuditType: Label 'No Standard Audit Type found for Type %1.';
        txtAuditDescription: Label 'Audit %1 for %2 %3 %4';
        AutoProcessing: Boolean;

    internal procedure CreateTempAudit(var rAudit: Record "HISAudit Header" temporary; AuditTypeCode: Code[20])
    var
        rAuditType: Record "HISAudit Type";
        rAuditSeq: Record "HISAudit Sequence Setup";
        bSeqFound: Boolean;
    begin
        rAudit.DeleteAll;
        // 1. Audit Typen abfragen

        rAuditType.Reset;
        if AuditTypeCode <> '' then
            rAuditType.SetRange(Code, AuditTypeCode);
        if rAuditType.FindSet then
            repeat
                bSeqFound := false;
                rAuditSeq.Reset;
                rAuditSeq.SetCurrentKey("Starting Date");
                rAuditSeq.SetRange("Audit Type", rAuditType.Type);
                rAuditSeq.SetRange("Audit Type Code", rAuditType.Code);
                rAuditSeq.SetRange("Audit Reference", '');
                if not rAuditType."Job Audit" then begin
                    rAuditSeq.SetFilter("Starting Date", '<=%1|%2', WorkDate, 0D);
                    rAuditSeq.SetFilter("Ending Date", '>=%1|%2', WorkDate, 0D);
                end;
                if rAuditSeq.FindLast then begin
                    // Create for all References
                    CreateTempAuditForAuditType(rAudit, rAuditType, rAuditSeq);
                end else begin
                    rAuditSeq.SetFilter("Audit Reference", '<>%1', '');
                    if rAuditSeq.FindSet then begin
                        repeat
                            // Create with reference
                            CreateTempAuditForAuditType(rAudit, rAuditType, rAuditSeq);
                        until rAuditSeq.Next = 0;
                    end;
                end;
            until rAuditType.Next = 0;
    end;

    local procedure CreateTempAuditForAuditType(var prAudit: Record "HISAudit Header"; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    begin
        // Find Records
        case prAuditType.Area of
            prAuditType.Area::Purchase:
                // Find Purchase References
                begin
                    FindPurchaseReferences(prAudit, prAuditType, prAuditSeq);
                end;
            prAuditType.Area::Sales:
                // Find Sales References
                begin
                    FindSalesReferences(prAudit, prAuditType, prAuditSeq);
                end;
            prAuditType.Area::Job:
                // Find Job References
                begin
                    FindJobReferences(prAudit, prAuditType, prAuditSeq);
                end;
            else begin
                FindCommonReferences(prAudit, prAuditType, prAuditSeq);
            end;
        end; // CASE
    end;

    local procedure FindPurchaseReferences(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        rPurchInv: Record "Purch. Inv. Header";
        dDateBegin: Date;
        rCont: Record Contact;
        bCreateAudit: Boolean;
        cAuditRef: Code[20];
        rJob: Record Job;
    begin
        case prAuditType."Document Type" of
            prAuditType."Document Type"::"Posted Purch. Invoice":
                FindPurchaseReferencesPostedInv(prAudit, prAuditType, prAuditSeq);
            prAuditType."Document Type"::"Purchase Rcpt.":
                FindPurchaseReferencesReceipt(prAudit, prAuditType, prAuditSeq);
            else
                FindPurchaseReferencesPurchHeader(prAudit, prAuditType, prAuditSeq);
        end;  // CASE
    end;

    local procedure FindSalesReferences(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        rSalesInv: Record "Sales Invoice Header";
        dDateBegin: Date;
        rCont: Record Contact;
        bCreateAudit: Boolean;
        cAuditRef: Code[20];
        rJob: Record Job;
    begin
        case prAuditType."Document Type" of
            prAuditType."Document Type"::"Posted Sales Invoice":
                FindSalesReferencesPostedInv(prAudit, prAuditType, prAuditSeq);
            prAuditType."Document Type"::"Sales Shipment":
                FindSalesReferencesShipment(prAudit, prAuditType, prAuditSeq);
            else
                FindSalesReferencesSalesHeader(prAudit, prAuditType, prAuditSeq);
        end;  // CASE
    end;

    local procedure FindPurchaseReferencesPurchHeader(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        rPurchHeader: Record "Purchase Header";
        dDateBegin: Date;
        rCont: Record Contact;
        bCreateAudit: Boolean;
        cAuditRef: Code[20];
        rJob: Record Job;
        cContNo: Code[20];
    begin
        dDateBegin := CalculateBeginDate(prAuditSeq, 0D);
        rPurchHeader.Reset;
        rPurchHeader.SetCurrentKey("Document Date");

        case prAuditType."Document Type" of
            prAuditType."Document Type"::"Purchase Invoice":
                rPurchHeader.SetRange("Document Type", rPurchHeader."Document Type"::Invoice);
            prAuditType."Document Type"::Quote:
                rPurchHeader.SetRange("Document Type", rPurchHeader."Document Type"::Quote);
            prAuditType."Document Type"::Order:
                rPurchHeader.SetRange("Document Type", rPurchHeader."Document Type"::Order);
        end; //CASE

        if prAuditType."Purchase Order Type" <> '' then
            rPurchHeader.SetRange(KVSKBAPurchaseOrderType, prAuditType."Purchase Order Type");

        if prAuditType."Document No. Filter" <> '' then
            rPurchHeader.SetFilter("No.", prAuditType."Document No. Filter");

        if prAuditType."Job Date Reference" <> prAuditType."Job Date Reference"::" " then
            rPurchHeader.SetFilter("KVSPSAJob No.", '<>%1', '');
        if prAuditType."Job No. Filter" <> '' then
            rPurchHeader.SetFilter("KVSPSAJob No.", '%1', prAuditType."Job No. Filter");
        if prAuditType."Job Date Reference" = prAuditType."Job Date Reference"::" " then begin
            if (prAuditSeq."Starting Date" <> 0D) and (prAuditSeq."Ending Date" <> 0D) then
                rPurchHeader.SetFilter("Document Date", '%1..%2', prAuditSeq."Starting Date", prAuditSeq."Ending Date")
            else
                if prAuditSeq."Starting Date" <> 0D then
                    rPurchHeader.SetFilter("Document Date", '%1..', prAuditSeq."Starting Date")
                else
                    if prAuditSeq."Ending Date" <> 0D then
                        rPurchHeader.SetFilter("Document Date", '..%1', prAuditSeq."Ending Date");
        end;


        if rPurchHeader.FindLast then
            repeat
                cAuditRef := '';
                cContNo := '';
                if rPurchHeader."KVSPSAJob No." = '' then
                    rPurchHeader."KVSPSAJob No." := rPurchHeader."HISaWF - Project No.";
                bCreateAudit := true;
                if prAuditType."Job Date Reference" = prAuditType."Job Date Reference"::" " then
                    bCreateAudit := rPurchHeader."Document Date" >= CalculateDocDate(dDateBegin, prAuditType, prAuditSeq);

                if rPurchHeader."KVSPSAJob No." = '' then
                    rPurchHeader."KVSPSAJob No." := rPurchHeader."HISaWF - Project No.";

                if bCreateAudit then begin
                    if rJob.Get(rPurchHeader."KVSPSAJob No.") then begin
                        bCreateAudit := CheckJobStatus(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                        if bCreateAudit then
                            if prAuditType."Job Audit" then
                                bCreateAudit := CheckJobDate(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                    end;

                    if not rCont.Get(rPurchHeader."HISCompany Contact No.") then begin
                        if not rCont.Get(rPurchHeader."Buy-from Contact No.") then begin
                            if not rCont.Get(FindContactByBusinessRelation(2, rPurchHeader."Buy-from Vendor No.")) then
                                if prAuditType.Type = prAuditType.Type::Contact then
                                    bCreateAudit := false;
                        end else begin
                            GetCompanyContact(rCont);
                        end;
                    end;
                    cContNo := rCont."No.";
                    rPurchHeader."HISCompany Contact No." := rCont."No.";

                    if bCreateAudit then
                        if prAuditType."Profile Questionnaire Code" <> '' then
                            bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", cContNo);

                    rPurchHeader.CalcFields(Amount);
                    if bCreateAudit then
                        if rPurchHeader.Amount < prAuditSeq."Min. Net Amount" then
                            bCreateAudit := false;

                    if bCreateAudit then
                        bCreateAudit := CheckWorkPackageFilterPurchHeader(rPurchHeader, prAuditType.Code);

                    if bCreateAudit then begin
                        case prAuditType.Type of
                            prAuditType.Type::Contact:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rCont."No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;

                                    if bCreateAudit then
                                        cAuditRef := rCont."No.";
                                end;
                            prAuditType.Type::Vendor:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rPurchHeader."Buy-from Vendor No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;
                                    if bCreateAudit then
                                        cAuditRef := rPurchHeader."Buy-from Vendor No.";
                                end;
                            prAuditType.Type::Job:
                                // Job
                                begin
                                    if rPurchHeader."KVSPSAJob No." <> '' then begin
                                        cAuditRef := rPurchHeader."KVSPSAJob No.";
                                        rJob.Get(rPurchHeader."KVSPSAJob No.");
                                        if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
                                            if rJob.Status <> prAuditType."Job Status" then
                                                bCreateAudit := false;
                                    end else
                                        bCreateAudit := false;
                                end;

                        end; // CASE
                        if bCreateAudit then
                            CheckAndInsertToDo(prAuditType,
                                               cAuditRef,
                                               rPurchHeader."KVSPSAJob No.",
                                               prAuditType."Document Type",
                                               //2, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice,Quote
                                               rPurchHeader."No.",
                                               dDateBegin,
                                               prAudit,
                                               cContNo);
                    end;
                end;
            until rPurchHeader.Next(-1) = 0;
    end;

    local procedure FindPurchaseReferencesPostedInv(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        rPurchInv: Record "Purch. Inv. Header";
        dDateBegin: Date;
        rCont: Record Contact;
        bCreateAudit: Boolean;
        cAuditRef: Code[20];
        rJob: Record Job;
        cContNo: Code[20];
    begin
        dDateBegin := CalculateBeginDate(prAuditSeq, 0D);
        rPurchInv.Reset;
        rPurchInv.SetCurrentKey("Document Date");

        if prAuditType."Purchase Order Type" <> '' then
            rPurchInv.SetRange(KVSKBAPurchaseOrderType, prAuditType."Purchase Order Type");

        if prAuditType."Document No. Filter" <> '' then
            rPurchInv.SetFilter("No.", prAuditType."Document No. Filter");

        if prAuditType."Job Date Reference" <> prAuditType."Job Date Reference"::" " then
            rPurchInv.SetFilter("KVSPSAJob No.", '<>%1', '');
        if prAuditType."Job No. Filter" <> '' then
            rPurchInv.SetFilter("KVSPSAJob No.", '%1', prAuditType."Job No. Filter");
        if prAuditType."Job Date Reference" = prAuditType."Job Date Reference"::" " then begin
            if (prAuditSeq."Starting Date" <> 0D) and (prAuditSeq."Ending Date" <> 0D) then
                rPurchInv.SetFilter("Document Date", '%1..%2', prAuditSeq."Starting Date", prAuditSeq."Ending Date")
            else
                if prAuditSeq."Starting Date" <> 0D then
                    rPurchInv.SetFilter("Document Date", '%1..', prAuditSeq."Starting Date")
                else
                    if prAuditSeq."Ending Date" <> 0D then
                        rPurchInv.SetFilter("Document Date", '..%1', prAuditSeq."Ending Date");
        end;


        if rPurchInv.FindLast then
            repeat
                cAuditRef := '';
                cContNo := '';
                if rPurchInv."KVSPSAJob No." = '' then
                    rPurchInv."KVSPSAJob No." := rPurchInv."HISaWF - Project No.";
                bCreateAudit := true;
                if prAuditType."Job Date Reference" = prAuditType."Job Date Reference"::" " then
                    bCreateAudit := rPurchInv."Document Date" >= CalculateDocDate(dDateBegin, prAuditType, prAuditSeq);

                if bCreateAudit then begin
                    if rJob.Get(rPurchInv."KVSPSAJob No.") then begin
                        bCreateAudit := CheckJobStatus(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                        if bCreateAudit then
                            if prAuditType."Job Audit" then
                                bCreateAudit := CheckJobDate(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                    end;

                    if not rCont.Get(rPurchInv."HISCompany Contact No.") then begin
                        if not rCont.Get(rPurchInv."Buy-from Contact No.") then begin
                            if not rCont.Get(FindContactByBusinessRelation(2, rPurchInv."Buy-from Vendor No.")) then
                                if prAuditType.Type = prAuditType.Type::Contact then
                                    bCreateAudit := false;
                        end else begin
                            GetCompanyContact(rCont);
                        end;
                    end;
                    cContNo := rCont."No.";
                    rPurchInv."HISCompany Contact No." := rCont."No.";

                    if bCreateAudit then
                        if prAuditType."Profile Questionnaire Code" <> '' then
                            bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", cContNo);

                    rPurchInv.CalcFields(Amount);
                    if bCreateAudit then
                        if rPurchInv.Amount < prAuditSeq."Min. Net Amount" then
                            bCreateAudit := false;
                    if bCreateAudit then
                        bCreateAudit := CheckWorkPackageFilterPurchInv(rPurchInv, prAuditType.Code);


                    if bCreateAudit then begin
                        case prAuditType.Type of
                            prAuditType.Type::Contact:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rCont."No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;

                                    if bCreateAudit then
                                        cAuditRef := rCont."No.";
                                end;
                            prAuditType.Type::Vendor:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rPurchInv."Buy-from Vendor No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;
                                    if bCreateAudit then
                                        cAuditRef := rPurchInv."Buy-from Vendor No.";
                                end;
                            prAuditType.Type::Job:
                                // Job
                                begin
                                    if rPurchInv."KVSPSAJob No." <> '' then begin
                                        cAuditRef := rPurchInv."KVSPSAJob No.";
                                        rJob.Get(rPurchInv."KVSPSAJob No.");
                                        if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
                                            if rJob.Status <> prAuditType."Job Status" then
                                                bCreateAudit := false;
                                    end else
                                        bCreateAudit := false;
                                end;

                        end; // CASE
                        if bCreateAudit then
                            CheckAndInsertToDo(prAuditType,
                                               cAuditRef,
                                               rPurchInv."KVSPSAJob No.",
                                               5, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                               rPurchInv."No.",
                                               dDateBegin,
                                               prAudit,
                                               cContNo);
                    end;
                end;
            until rPurchInv.Next(-1) = 0;
    end;

    local procedure FindPurchaseReferencesReceipt(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        rPurchRcpt: Record "Purch. Rcpt. Header";
        dDateBegin: Date;
        rCont: Record Contact;
        bCreateAudit: Boolean;
        cAuditRef: Code[20];
        rJob: Record Job;
        cContNo: Code[20];
    begin
        dDateBegin := CalculateBeginDate(prAuditSeq, 0D);
        rPurchRcpt.Reset;
        rPurchRcpt.SetCurrentKey("Document Date");

        if prAuditType."Purchase Order Type" <> '' then
            rPurchRcpt.SetRange(KVSKBAPurchaseOrderType, prAuditType."Purchase Order Type");

        if prAuditType."Document No. Filter" <> '' then
            rPurchRcpt.SetFilter("No.", prAuditType."Document No. Filter");

        if prAuditType."Job No. Filter" <> '' then
            rPurchRcpt.SetFilter("KVSPSAJob No.", '%1', prAuditType."Job No. Filter");

        if (prAuditSeq."Starting Date" <> 0D) and (prAuditSeq."Ending Date" <> 0D) then
            rPurchRcpt.SetFilter("Document Date", '%1..%2', prAuditSeq."Starting Date", prAuditSeq."Ending Date")
        else
            if prAuditSeq."Starting Date" <> 0D then
                rPurchRcpt.SetFilter("Document Date", '%1..', prAuditSeq."Starting Date")
            else
                if prAuditSeq."Ending Date" <> 0D then
                    rPurchRcpt.SetFilter("Document Date", '..%1', prAuditSeq."Ending Date");

        //rPurchRcpt.SETFILTER("Document Date",'>=%1',dDateBegin);
        if rPurchRcpt.FindLast then
            repeat
                cAuditRef := '';
                cContNo := '';
                bCreateAudit := true;
                if rPurchRcpt."Document Date" >= CalculateDocDate(dDateBegin, prAuditType, prAuditSeq) then begin
                    if bCreateAudit then begin
                        if rJob.Get(rPurchRcpt."KVSPSAJob No.") then begin
                            bCreateAudit := CheckJobStatus(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                            if bCreateAudit then
                                bCreateAudit := CheckJobDate(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                        end;
                    end;

                    if rCont.Get(rPurchRcpt."Buy-from Contact No.") then begin
                        GetCompanyContact(rCont);
                        cContNo := rCont."No.";
                    end else
                        if not rCont.Get(FindContactByBusinessRelation(2, rPurchRcpt."Buy-from Vendor No.")) then begin
                            if prAuditType.Type = prAuditType.Type::Contact then
                                bCreateAudit := false;
                        end else
                            cContNo := rCont."No.";

                    if bCreateAudit then
                        if prAuditType."Profile Questionnaire Code" <> '' then
                            bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", cContNo)
                        else
                            bCreateAudit := true;

                    if bCreateAudit then begin
                        case prAuditType.Type of
                            prAuditType.Type::Contact:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rCont."No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;

                                    if bCreateAudit then
                                        cAuditRef := rCont."No.";
                                end;
                            prAuditType.Type::Vendor:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rPurchRcpt."Buy-from Vendor No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;
                                    if bCreateAudit then
                                        cAuditRef := rPurchRcpt."Buy-from Vendor No.";
                                end;
                            prAuditType.Type::Job:
                                // Job
                                begin
                                    if rPurchRcpt."KVSPSAJob No." <> '' then begin
                                        cAuditRef := rPurchRcpt."KVSPSAJob No.";
                                        rJob.Get(rPurchRcpt."KVSPSAJob No.");
                                        if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
                                            if rJob.Status <> prAuditType."Job Status" then
                                                bCreateAudit := false;
                                    end else
                                        bCreateAudit := false;
                                end;

                        end; // CASE
                        if bCreateAudit then
                            CheckAndInsertToDo(prAuditType,
                                               cAuditRef,
                                               rPurchRcpt."KVSPSAJob No.",
                                               //1, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                               prAuditType."Document Type",
                                               rPurchRcpt."No.",
                                               dDateBegin,
                                               prAudit,
                                               cContNo);
                    end;
                end;
            until rPurchRcpt.Next(-1) = 0;
    end;

    local procedure FindSalesReferencesSalesHeader(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        rSalesHeader: Record "Sales Header";
        dDateBegin: Date;
        rCont: Record Contact;
        bCreateAudit: Boolean;
        cAuditRef: Code[20];
        rJob: Record Job;
        cContNo: Code[20];
    begin
        dDateBegin := CalculateBeginDate(prAuditSeq, 0D);
        rSalesHeader.Reset;
        case prAuditType."Document Type" of
            prAuditType."Document Type"::"Sales Invoice":
                rSalesHeader.SetRange("Document Type", rSalesHeader."Document Type"::Invoice);
            prAuditType."Document Type"::Quote:
                rSalesHeader.SetRange("Document Type", rSalesHeader."Document Type"::Quote);
        end;

        if prAuditType."Document No. Filter" <> '' then
            rSalesHeader.SetFilter("No.", prAuditType."Document No. Filter");

        if prAuditType."Job No. Filter" <> '' then
            rSalesHeader.SetFilter("KVSPSAJob No.", '%1', prAuditType."Job No. Filter");

        rSalesHeader.SetRange("Document Type", rSalesHeader."Document Type"::Invoice);
        //rSalesHeader.SETFILTER("Document Date",'>=%1',dDateBegin);
        if (prAuditSeq."Starting Date" <> 0D) and (prAuditSeq."Ending Date" <> 0D) then
            rSalesHeader.SetFilter("Document Date", '%1..%2', prAuditSeq."Starting Date", prAuditSeq."Ending Date")
        else
            if prAuditSeq."Starting Date" <> 0D then
                rSalesHeader.SetFilter("Document Date", '%1..', prAuditSeq."Starting Date")
            else
                if prAuditSeq."Ending Date" <> 0D then
                    rSalesHeader.SetFilter("Document Date", '..%1', prAuditSeq."Ending Date");
        if rSalesHeader.FindLast then
            repeat
                cAuditRef := '';
                cContNo := '';
                bCreateAudit := true;

                if bCreateAudit then begin
                    if rJob.Get(rSalesHeader."KVSPSAJob No.") then begin
                        bCreateAudit := CheckJobStatus(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                        if bCreateAudit then
                            bCreateAudit := CheckJobDate(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                    end;
                end;

                if rSalesHeader."Document Date" >= CalculateDocDate(dDateBegin, prAuditType, prAuditSeq) then begin
                    if rCont.Get(rSalesHeader."Sell-to Contact No.") then begin
                        GetCompanyContact(rCont);
                        cContNo := rCont."No.";
                    end;
                    if rSalesHeader."Sell-to Contact No." = '' then
                        if not rCont.Get(FindContactByBusinessRelation(1, rSalesHeader."Sell-to Customer No.")) then
                            if prAuditType.Type = prAuditType.Type::Contact then
                                bCreateAudit := false;
                    if bCreateAudit then
                        if prAuditType."Profile Questionnaire Code" <> '' then
                            bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", cContNo)
                        else
                            bCreateAudit := true;
                    rSalesHeader.CalcFields(Amount);
                    if rSalesHeader.Amount < prAuditSeq."Min. Net Amount" then
                        bCreateAudit := false;
                    if bCreateAudit then
                        bCreateAudit := CheckWorkPackageFilterSalesHeader(rSalesHeader, prAuditType.Code);

                    if bCreateAudit then begin
                        case prAuditType.Type of
                            prAuditType.Type::Contact:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rCont."No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;

                                    if bCreateAudit then
                                        cAuditRef := rCont."No.";
                                end;
                            prAuditType.Type::Customer:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rSalesHeader."Sell-to Customer No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;
                                    if bCreateAudit then
                                        cAuditRef := rSalesHeader."Sell-to Customer No.";
                                end;
                            prAuditType.Type::Job:
                                // Job
                                begin
                                    if rSalesHeader."KVSPSAJob No." <> '' then begin
                                        if not rJob.Get(rSalesHeader."KVSPSAJob No.") then
                                            bCreateAudit := false
                                        else begin
                                            cAuditRef := rSalesHeader."KVSPSAJob No.";
                                            if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
                                                if rJob.Status <> prAuditType."Job Status" then
                                                    bCreateAudit := false;
                                        end;
                                    end else
                                        bCreateAudit := false;
                                end;

                        end; // CASE
                        if bCreateAudit then
                            CheckAndInsertToDo(prAuditType,
                                               cAuditRef,
                                               rSalesHeader."KVSPSAJob No.",
                                               prAuditType."Document Type", //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                               rSalesHeader."No.",
                                               dDateBegin,
                                               prAudit,
                                               cContNo);
                    end;
                end;
            until rSalesHeader.Next(-1) = 0;
    end;

    local procedure FindSalesReferencesPostedInv(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        rSalesInv: Record "Sales Invoice Header";
        dDateBegin: Date;
        rCont: Record Contact;
        bCreateAudit: Boolean;
        cAuditRef: Code[20];
        rJob: Record Job;
        cContNo: Code[20];
    begin
        dDateBegin := CalculateBeginDate(prAuditSeq, 0D);
        rSalesInv.Reset;
        rSalesInv.SetCurrentKey("Document Date");

        if prAuditType."Document No. Filter" <> '' then
            rSalesInv.SetFilter("No.", prAuditType."Document No. Filter");

        if prAuditType."Job No. Filter" <> '' then
            rSalesInv.SetFilter("KVSPSAJob No.", '%1', prAuditType."Job No. Filter");

        //rSalesInv.SETFILTER("Document Date",'>=%1',dDateBegin);
        if (prAuditSeq."Starting Date" <> 0D) and (prAuditSeq."Ending Date" <> 0D) then
            rSalesInv.SetFilter("Document Date", '%1..%2', prAuditSeq."Starting Date", prAuditSeq."Ending Date")
        else
            if prAuditSeq."Starting Date" <> 0D then
                rSalesInv.SetFilter("Document Date", '%1..', prAuditSeq."Starting Date")
            else
                if prAuditSeq."Ending Date" <> 0D then
                    rSalesInv.SetFilter("Document Date", '..%1', prAuditSeq."Ending Date");
        if rSalesInv.FindLast then
            repeat
                cAuditRef := '';
                cContNo := '';
                bCreateAudit := true;
                if rSalesInv."Document Date" >= CalculateDocDate(dDateBegin, prAuditType, prAuditSeq) then begin

                    if bCreateAudit then begin
                        if rJob.Get(rSalesInv."KVSPSAJob No.") then begin
                            bCreateAudit := CheckJobStatus(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                            if bCreateAudit then
                                bCreateAudit := CheckJobDate(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                        end;
                    end;

                    if rCont.Get(rSalesInv."Sell-to Contact No.") then begin
                        GetCompanyContact(rCont);
                        cContNo := rCont."No.";
                    end;
                    if rSalesInv."Sell-to Contact No." = '' then
                        if not rCont.Get(FindContactByBusinessRelation(1, rSalesInv."Sell-to Customer No.")) then
                            bCreateAudit := false
                        else
                            cContNo := rCont."No.";


                    if bCreateAudit then
                        if prAuditType."Profile Questionnaire Code" <> '' then
                            bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", cContNo)
                        else
                            bCreateAudit := true;

                    rSalesInv.CalcFields(Amount);
                    if rSalesInv.Amount < prAuditSeq."Min. Net Amount" then
                        bCreateAudit := false;
                    if bCreateAudit then
                        bCreateAudit := CheckWorkPackageFilterSalesInv(rSalesInv, prAuditType.Code);

                    if bCreateAudit then begin
                        case prAuditType.Type of
                            prAuditType.Type::Contact:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rCont."No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;

                                    if bCreateAudit then
                                        cAuditRef := rCont."No.";
                                end;
                            prAuditType.Type::Customer:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rSalesInv."Sell-to Customer No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;
                                    if bCreateAudit then
                                        cAuditRef := rSalesInv."Sell-to Customer No.";
                                end;
                            prAuditType.Type::Job:
                                // Job
                                begin
                                    if rSalesInv."KVSPSAJob No." <> '' then begin
                                        if not rJob.Get(rSalesInv."KVSPSAJob No.") then
                                            bCreateAudit := false
                                        else begin
                                            cAuditRef := rSalesInv."KVSPSAJob No.";
                                            if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
                                                if rJob.Status <> prAuditType."Job Status" then
                                                    bCreateAudit := false;
                                        end;
                                    end else
                                        bCreateAudit := false;
                                end;

                        end; // CASE
                        if bCreateAudit then
                            CheckAndInsertToDo(prAuditType,
                                               cAuditRef,
                                               rSalesInv."KVSPSAJob No.",
                                               6, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                               rSalesInv."No.",
                                               dDateBegin,
                                               prAudit,
                                               cContNo);
                    end;
                end;
            until rSalesInv.Next(-1) = 0;
    end;

    local procedure FindSalesReferencesShipment(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        rSalesShp: Record "Sales Shipment Header";
        dDateBegin: Date;
        rCont: Record Contact;
        bCreateAudit: Boolean;
        cAuditRef: Code[20];
        rJob: Record Job;
        cContNo: Code[20];
    begin
        dDateBegin := CalculateBeginDate(prAuditSeq, 0D);
        rSalesShp.Reset;
        rSalesShp.SetCurrentKey("Document Date");
        //rSalesShp.SETFILTER("Document Date",'>=%1',dDateBegin);

        if prAuditType."Document No. Filter" <> '' then
            rSalesShp.SetFilter("No.", prAuditType."Document No. Filter");

        if prAuditType."Job No. Filter" <> '' then
            rSalesShp.SetFilter("KVSPSAJob No.", '%1', prAuditType."Job No. Filter");

        if (prAuditSeq."Starting Date" <> 0D) and (prAuditSeq."Ending Date" <> 0D) then
            rSalesShp.SetFilter("Document Date", '%1..%2', prAuditSeq."Starting Date", prAuditSeq."Ending Date")
        else
            if prAuditSeq."Starting Date" <> 0D then
                rSalesShp.SetFilter("Document Date", '%1..', prAuditSeq."Starting Date")
            else
                if prAuditSeq."Ending Date" <> 0D then
                    rSalesShp.SetFilter("Document Date", '..%1', prAuditSeq."Ending Date");
        if rSalesShp.FindLast then
            repeat
                cAuditRef := '';
                cContNo := '';
                bCreateAudit := true;
                if rSalesShp."Document Date" >= CalculateDocDate(dDateBegin, prAuditType, prAuditSeq) then begin

                    if bCreateAudit then begin
                        if rJob.Get(rSalesShp."KVSPSAJob No.") then begin
                            bCreateAudit := CheckJobStatus(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                            if bCreateAudit then
                                bCreateAudit := CheckJobDate(prAuditType, rJob."No.", prAuditSeq, dDateBegin);
                        end;
                    end;


                    if rCont.Get(rSalesShp."Sell-to Contact No.") then begin
                        GetCompanyContact(rCont);
                        cContNo := rCont."No.";
                    end;
                    if rSalesShp."Sell-to Contact No." = '' then
                        if not rCont.Get(FindContactByBusinessRelation(1, rSalesShp."Sell-to Customer No.")) then
                            bCreateAudit := false
                        else
                            cContNo := rCont."No.";


                    if bCreateAudit then
                        if prAuditType."Profile Questionnaire Code" <> '' then
                            bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", cContNo)
                        else
                            bCreateAudit := true;

                    if bCreateAudit then begin
                        case prAuditType.Type of
                            prAuditType.Type::Contact:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rCont."No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;

                                    if bCreateAudit then
                                        cAuditRef := rCont."No.";
                                end;
                            prAuditType.Type::Customer:
                                begin
                                    if prAuditSeq."Audit Reference" <> '' then
                                        if rSalesShp."Sell-to Customer No." <> prAuditSeq."Audit Reference" then
                                            bCreateAudit := false;
                                    if bCreateAudit then
                                        cAuditRef := rSalesShp."Sell-to Customer No.";
                                end;
                            prAuditType.Type::Job:
                                // Job
                                begin
                                    if rSalesShp."KVSPSAJob No." <> '' then begin
                                        if not rJob.Get(rSalesShp."KVSPSAJob No.") then
                                            bCreateAudit := false
                                        else begin
                                            cAuditRef := rSalesShp."KVSPSAJob No.";
                                            if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
                                                if rJob.Status <> prAuditType."Job Status" then
                                                    bCreateAudit := false;
                                        end;
                                    end else
                                        bCreateAudit := false;
                                end;

                        end; // CASE
                        if bCreateAudit then
                            CheckAndInsertToDo(prAuditType,
                                               cAuditRef,
                                               rSalesShp."KVSPSAJob No.",
                                               //3, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice,Quote
                                               prAuditType."Document Type",
                                               rSalesShp."No.",
                                               dDateBegin,
                                               prAudit,
                                               cContNo);
                    end;
                end;
            until rSalesShp.Next(-1) = 0;
    end;

    local procedure FindJobReferences(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        rPurchInv: Record "Purch. Inv. Header";
        rSalesInv: Record "Sales Invoice Header";
        dDateBegin: Date;
        rCont: Record Contact;
        bCreateAudit: Boolean;
        cAuditRef: Code[20];
        rJob: Record Job;
        rJobContact: Record "KVSPSAJob Contact";
        dJobDate: Date;
        dDateEnd: Date;
        cContNo: Code[20];
    begin
        dDateBegin := CalculateBeginDate(prAuditSeq, 0D);
        dDateEnd := CalculateEndDate(prAuditSeq, 0D);
        rJob.Reset;
        // Job Audit Job
        if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
            rJob.SetRange(Status, prAuditType."Job Status");

        if prAuditType."Job No. Filter" <> '' then
            rJob.SetFilter("No.", '%1', prAuditType."Job No. Filter");

        if prAuditSeq."Audit Reference" <> '' then
            rJob.SetRange("No.", prAuditSeq."Audit Reference");

        if rJob.FindSet then
            repeat
                bCreateAudit := false;
                dJobDate := GetJobDate(rJob, prAuditType, prAuditSeq);
                if dJobDate <> 0D then begin
                    if (dJobDate <> 0D) and (dDateBegin < CalculateDocDate(dJobDate, prAuditType, prAuditSeq)) then
                        bCreateAudit := true;
                    if (dJobDate <> 0D) and (dDateEnd < CalculateDocDate(dJobDate, prAuditType, prAuditSeq)) then
                        bCreateAudit := false;
                end;
                if bCreateAudit then begin
                    case prAuditType.Type of
                        prAuditType.Type::Contact:
                            begin
                                rJobContact.Reset;
                                rJobContact.SetRange("Job No.", rJob."No.");
                                if rJobContact.FindSet then
                                    repeat
                                        bCreateAudit := false;
                                        if rCont.Get(rJobContact."Contact No.") then begin
                                            if rCont.Type = rCont.Type::Company then begin
                                                if prAuditType."Profile Questionnaire Code" <> '' then
                                                    bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", rCont."No.")
                                                else
                                                    bCreateAudit := true;
                                            end;
                                            if bCreateAudit then
                                                cAuditRef := rCont."No.";
                                            cContNo := rCont."No.";
                                            CheckAndInsertToDo(prAuditType,
                                                              cAuditRef,
                                                              rJob."No.",
                                                              0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice,Quote
                                                              '',
                                                              dDateBegin,
                                                              prAudit,
                                                              cContNo);
                                        end;
                                    until rJobContact.Next = 0;
                            end;
                        prAuditType.Type::Customer:
                            begin
                                if rCont.Get(rJob."Sell-to Contact No.") then begin
                                    cContNo := rCont."No.";
                                    if rCont.Type = rCont.Type::Company then begin
                                        if prAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", rCont."No.")
                                        else
                                            bCreateAudit := true;
                                    end;
                                end;
                                if bCreateAudit then
                                    cAuditRef := rJob."Sell-to Customer No.";
                                CheckAndInsertToDo(prAuditType,
                                                  cAuditRef,
                                                  rJob."No.",
                                                  0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                  '',
                                                  dDateBegin,
                                                  prAudit,
                                                  cContNo);
                            end;
                        prAuditType.Type::Vendor:
                            begin
                                rPurchInv.SetRange("KVSPSAJob No.", rJob."No.");
                                rPurchInv.SetFilter("Document Date", '>=%1', prAuditSeq."Starting Date");
                                if rPurchInv.FindSet then
                                    repeat
                                        if rCont.Get(rPurchInv."Buy-from Contact No.") then begin
                                            cContNo := rCont."No.";
                                            if rCont.Type = rCont.Type::Company then begin
                                                if prAuditType."Profile Questionnaire Code" <> '' then
                                                    bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", rCont."No.")
                                                else
                                                    bCreateAudit := true;
                                            end;
                                        end;
                                        if bCreateAudit then
                                            cAuditRef := rPurchInv."Buy-from Vendor No.";
                                        CheckAndInsertToDo(prAuditType,
                                                            cAuditRef,
                                                            rJob."No.",
                                                            0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                            '',
                                                            dDateBegin,
                                                            prAudit,
                                                            cContNo);
                                    until rPurchInv.Next = 0;
                            end;
                        prAuditType.Type::Job:
                            begin
                                cAuditRef := rJob."No.";
                                if rCont.Get(rJob."Sell-to Contact No.") then
                                    cContNo := rCont."No.";
                                CheckAndInsertToDo(prAuditType,
                                                    cAuditRef,
                                                    rJob."No.",
                                                    0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                    '',
                                                    dDateBegin,
                                                    prAudit,
                                                    cContNo);
                            end;
                    end;  //CASE
                end;
            until rJob.Next = 0;
    end;

    local procedure FindCommonReferences(var prAudit: Record "HISAudit Header" temporary; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup")
    var
        dDateBegin: Date;
        irCont: Record Contact;
        irVend: Record Vendor;
        irCust: Record Customer;
        irJob: Record Job;
        bCreateAudit: Boolean;
        dJobDate: Date;
    begin
        dDateBegin := CalculateBeginDate(prAuditSeq, 0D);
        case prAuditType.Type of
            prAuditType.Type::Contact:
                begin
                    irCont.SetRange(Type, irCont.Type::Company);
                    if prAuditSeq."Audit Reference" <> '' then
                        irCont.SetRange("No.", prAuditSeq."Audit Reference");
                    if irCont.FindSet then
                        repeat
                            bCreateAudit := true;
                            if prAuditType."Profile Questionnaire Code" <> '' then
                                bCreateAudit := CheckProfileQuest(prAuditType."Profile Questionnaire Code", irCont."No.")
                            else
                                bCreateAudit := true;
                            if dDateBegin > WorkDate then
                                bCreateAudit := false;
                            if bCreateAudit then
                                CheckAndInsertToDo(prAuditType,
                                                    irCont."No.",
                                                    '',
                                                    0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                    '',
                                                    dDateBegin,
                                                    prAudit,
                                                    irCont."No.");
                        until irCont.Next = 0;
                end;
            prAuditType.Type::Customer:
                begin
                    if prAuditSeq."Audit Reference" <> '' then
                        irCust.SetRange("No.", prAuditSeq."Audit Reference");
                    if irCust.FindSet then
                        repeat
                            bCreateAudit := true;

                            if dDateBegin > WorkDate then
                                bCreateAudit := false;
                            if dDateBegin <> 0D then
                                irCust.SetFilter("Date Filter", '%1..', dDateBegin);
                            irCust.CalcFields("Sales (LCY)");
                            if irCust."Sales (LCY)" < prAuditSeq."Min. Net Amount" then
                                bCreateAudit := false;

                            if bCreateAudit then
                                CheckAndInsertToDo(prAuditType,
                                                    irCust."No.",
                                                    '',
                                                    0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                    '',
                                                    dDateBegin,
                                                    prAudit,
                                                    FindContactByBusinessRelation(1, irCust."No."));
                        until irCust.Next = 0;
                end;
            prAuditType.Type::Job:
                begin
                    if prAuditSeq."Audit Reference" <> '' then
                        irJob.SetRange("No.", prAuditSeq."Audit Reference");
                    if irJob.FindSet then
                        repeat
                            bCreateAudit := true;
                            dJobDate := GetJobDate(irJob, prAuditType, prAuditSeq);
                            if (dJobDate = 0D) or (dJobDate < CalculateDocDate(dDateBegin, prAuditType, prAuditSeq)) then
                                bCreateAudit := false;
                            //irJob.CALCFIELDS("Usage Cost (LCY)");
                            if prAuditSeq."Min. Net Amount" > irJob."HISQuote Value (LCY)" then
                                bCreateAudit := false;
                            if bCreateAudit then
                                CheckAndInsertToDo(prAuditType,
                                                    irJob."No.",
                                                    '',
                                                    0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                    '',
                                                    dDateBegin,
                                                    prAudit,
                                                    irJob."Sell-to Contact No.");
                        until irJob.Next = 0;
                end;
            prAuditType.Type::Vendor:
                begin
                    if prAuditSeq."Audit Reference" <> '' then
                        irVend.SetRange("No.", prAuditSeq."Audit Reference");
                    if irVend.FindSet then
                        repeat
                            bCreateAudit := true;
                            if dDateBegin > WorkDate then
                                bCreateAudit := false;
                            if dDateBegin <> 0D then
                                irVend.SetFilter("Date Filter", '%1..', dDateBegin);
                            irVend.CalcFields("Purchases (LCY)");
                            if irVend."Purchases (LCY)" < prAuditSeq."Min. Net Amount" then
                                bCreateAudit := false;
                            if bCreateAudit then
                                CheckAndInsertToDo(prAuditType,
                                                    irVend."No.",
                                                    '',
                                                    0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                    '',
                                                    dDateBegin,
                                                    prAudit,
                                                    FindContactByBusinessRelation(2, irVend."No."));
                        until irVend.Next = 0;
                end;
        end; //CASE
    end;

    local procedure CheckAndInsertToDo(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pcJobNo: Code[20]; poDocumentType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote,"Order"; pcDocumentNo: Code[20]; pDate: Date; var prTempAudit: Record "HISAudit Header"; pcContactNo: Code[20]): Integer
    var
        ExDocNo: Integer;
    begin
        if pcAuditReference = '' then
            exit(-1);
        ExDocNo := GetExistingAudit(prAuditType,
                                pcAuditReference,
                                pDate,
                                pcJobNo,
                                poDocumentType,
                                pcDocumentNo);
        if ExDocNo = 0 then
            ExDocNo := GetExistingTempAudit(prAuditType,
                                  pcAuditReference,
                                  pDate,
                                  pcJobNo,
                                  poDocumentType,
                                  pcDocumentNo,
                                  prTempAudit);
        prTempAudit.Reset;
        if ExDocNo = 0 then
            InsertTempAudit(prAuditType,
                            pcAuditReference,
                            pcJobNo,
                            poDocumentType, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                            pcDocumentNo,
                            pDate,
                            prTempAudit);
        exit(ExDocNo);
    end;

    local procedure InsertTempAudit(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pcJobNo: Code[20]; poDocumentType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote,"Order"; pcDocumentNo: Code[20]; pDate: Date; var prTempAudit: Record "HISAudit Header" temporary)
    var
        rCont: Record Contact;
        rContBusRel: Record "Contact Business Relation";
        EntryNo: Integer;
        irJob: Record Job;
        rAuditSeq: Record "HISAudit Sequence Setup" temporary;
        rVend: Record Vendor;
        rCust: Record Customer;
    begin
        if prTempAudit.FindLast then
            EntryNo := prTempAudit."No." + 1
        else
            EntryNo := 1;
        prTempAudit.Init;
        prTempAudit."No." := EntryNo;
        prTempAudit.Insert;
        prTempAudit.Validate("Audit Type", prAuditType.Type);
        prTempAudit."Audit Type Code" := prAuditType.Code;
        prTempAudit.Validate("Audit Reference", pcAuditReference);

        //IF irJob.GET(pcJobNo) THEN BEGIN
        //  prTempAudit."Job Status" := irJob.Status;
        //  prTempAudit.VALIDATE("Job No.", pcJobNo);
        //  rAuditSeq.INIT;
        //  prTempAudit."Document Date" := GetJobDate(irJob,prAuditType,rAuditSeq);
        //  prTempAudit.Amount := irJob."Quote Value (LCY)";
        //END;
        if prAuditType.Type = prAuditType.Type::Customer then
            if rCust.Get(pcAuditReference) then begin
                rCust.CalcFields("Sales (LCY)");
                prTempAudit.Amount := rCust."Sales (LCY)";
                prTempAudit."Salesperson/Purchaser Code" := rCust."Salesperson Code";
            end;
        if prAuditType.Type = prAuditType.Type::Vendor then
            if rVend.Get(pcAuditReference) then begin
                rVend.CalcFields("Purchases (LCY)");
                prTempAudit.Amount := rVend."Purchases (LCY)";
                prTempAudit."Salesperson/Purchaser Code" := rVend."Purchaser Code";
            end;
        prTempAudit.Validate("Document Type", poDocumentType);
        prTempAudit.Validate("Document No.", pcDocumentNo);

        if irJob.Get(pcJobNo) then begin
            prTempAudit."Job Status" := irJob.Status;
            prTempAudit.Validate("Job No.", pcJobNo);
            rAuditSeq.Init;
            if prAuditType."Job Audit" then
                prTempAudit."Document Date" := GetJobDate(irJob, prAuditType, rAuditSeq);
            prTempAudit.Amount := irJob."HISQuote Value (LCY)";
        end;

        prTempAudit."Begin Date" := pDate;
        prTempAudit.Date := WorkDate;
        prTempAudit.Mandatory := prAuditType.Mandatory;
        prTempAudit."Relevant to Assessment" := prAuditType."Relevant to Assessment";
        prAuditType.Optional := prAuditType.Optional;
        prTempAudit.Description := prAuditType.Description + ' ' + prTempAudit."Reference Name";
        prTempAudit.Modify;
    end;

    internal procedure SaveNewAuditFormToDo(pToDo: Record "HISAudit Header")
    var
        rAuditHeader: Record "HISAudit Header";
        AuditCard: Page "HISAudit Card";
    begin
        rAuditHeader.Init;
        rAuditHeader.TransferFields(pToDo, false);
        rAuditHeader.Insert(true);
        rAuditHeader.Validate("Audit Type Code");
        rAuditHeader.Modify;
        if AutoProcessing then
            exit;
        if GuiAllowed then begin
            Commit;
            rAuditHeader.FilterGroup(2);
            rAuditHeader.SetRange("No.", rAuditHeader."No.");
            rAuditHeader.FilterGroup(0);
            AuditCard.SetRecord(rAuditHeader);
            AuditCard.SetTableView(rAuditHeader);
            AuditCard.RunModal;
        end;
    end;

    internal procedure GetExistingAudit(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pdDate: Date; pJobNo: Code[20]; pDocType: enum HISAuditDocumentTypes; pDocNo: Code[20]): Integer
    var
        rAudit: Record "HISAudit Header";
        rJob: Record Job;
        rAuditSeq: Record "HISAudit Sequence Setup";
        bSeqAvail: Boolean;
    begin
        bSeqAvail := GetAuditSequence(prAuditType, pcAuditReference, rAuditSeq);
        if bSeqAvail then
            if rAuditSeq."Audit Period" = rAuditSeq."Audit Period"::Always then
                exit(0);
        rAudit.Reset;
        rAudit.SetRange("Audit Type", prAuditType.Type);
        rAudit.SetRange("Audit Type Code", prAuditType.Code);
        rAudit.SetRange("Audit Reference", pcAuditReference);
        if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
            rAudit.SetRange("Job Status", prAuditType."Job Status");

        if prAuditType."Every Document" then begin
            if not prAuditType."Job Audit" then begin
                if pDocNo <> '' then begin
                    rAudit.SetRange("Document Type", pDocType);
                    rAudit.SetRange("Document No.", pDocNo);
                end;
            end;
        end;
        if prAuditType."Job Audit" then
            if pJobNo <> '' then
                rAudit.SetRange("Job No.", pJobNo);

        /*
        IF prAuditType.Area = prAuditType.Area::Job THEN BEGIN
          IF rJob.GET(pJobNo) THEN BEGIN
            rAudit.SETRANGE("Job No.",pJobNo);
            IF prAuditType."Job Status" <> prAuditType."Job Status"::"not available" THEN
              rAudit.SETRANGE("Job Status",rJob.Status);
          END;
        END;
        */
        if not prAuditType."Job Audit" then
            if pdDate <> 0D then
                rAudit.SetFilter(Date, '>=%1', pdDate);

        if rAudit.FindLast then
            exit(rAudit."No.")
        else
            exit(0);

    end;

    internal procedure GetExistingTempAudit(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pdDate: Date; pJobNo: Code[20]; pDocType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote,"Order"; pDocNo: Code[20]; var prTempAudit: Record "HISAudit Header" temporary): Integer
    var
        rAudit: Record "HISAudit Header";
        rJob: Record Job;
        rAuditSeq: Record "HISAudit Sequence Setup";
        bSeqAvail: Boolean;
    begin
        bSeqAvail := GetAuditSequence(prAuditType, pcAuditReference, rAuditSeq);
        if bSeqAvail then
            if rAuditSeq."Audit Period" = rAuditSeq."Audit Period"::Always then
                exit(0);
        prTempAudit.Reset;
        prTempAudit.SetRange("Audit Type", prAuditType.Type);
        prTempAudit.SetRange("Audit Type Code", prAuditType.Code);
        prTempAudit.SetRange("Audit Reference", pcAuditReference);
        if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
            prTempAudit.SetRange("Job Status", prAuditType."Job Status");
        if prAuditType."Every Document" then begin
            if not prAuditType."Job Audit" then begin
                if pDocNo <> '' then begin
                    prTempAudit.SetRange("Document Type", pDocType);
                    prTempAudit.SetRange("Document No.", pDocNo);
                end;
            end;
        end;
        if prAuditType."Job Audit" then
            if pJobNo <> '' then
                prTempAudit.SetRange("Job No.", pJobNo);
        /*
        IF prAuditType.Area = prAuditType.Area::Job THEN BEGIN
          IF rJob.GET(pJobNo) THEN BEGIN
            prTempAudit.SETRANGE("Job No.",pJobNo);
            IF prAuditType."Job Status" <> prAuditType."Job Status"::"not available" THEN
              prTempAudit.SETRANGE("Job Status",rJob.Status);
          END;
        END;
        */
        if not prAuditType."Job Audit" then
            if pdDate <> 0D then
                prTempAudit.SetFilter(Date, '>=%1', pdDate);

        if prTempAudit.FindLast then
            exit(prTempAudit."No.")
        else
            exit(0);

    end;

    local procedure CalculateDocDate(pDate: Date; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup"): Date
    var
        EmptyTimeSpan: DateFormula;
    begin
        if prAuditType."Timespan after Job finished" <> EmptyTimeSpan then begin
            if pDate = 0D then
                if not prAuditType."Job Audit" then
                    pDate := WorkDate
                else
                    exit(pDate);
            exit(CalcDate(prAuditType."Timespan after Job finished", pDate));
        end else
            exit(pDate);
    end;

    local procedure CalculateBeginDate(prAuditSeq: Record "HISAudit Sequence Setup"; pDate: Date): Date
    var
        dDateBegin: Date;
        rCalendar: Record Date;
        AuditType: Record "HISAudit Type";
        EmptyDateFormula: DateFormula;
    begin
        /*
        IF prAuditSeq."Starting Date" <> 0D THEN
          IF (prAuditSeq."Starting Date" > WORKDATE) THEN BEGIN
            dDateBegin := DMY2DATE(1,1,2099);
            EXIT (dDateBegin);
          END;
        IF prAuditSeq."Ending Date" <> 0D THEN
          IF prAuditSeq."Ending Date" < WORKDATE THEN BEGIN
            dDateBegin := DMY2DATE(1,1,2099);
            EXIT(dDateBegin);
          END;
        */
        if pDate = 0D then
            pDate := WorkDate;
        AuditType.Get(prAuditSeq."Audit Type Code");
        case prAuditSeq."Audit Period" of
            prAuditSeq."Audit Period"::Year:
                begin
                    dDateBegin := DMY2Date(1, 1, Date2DMY(pDate, 3));
                end;
            prAuditSeq."Audit Period"::Month:
                begin
                    dDateBegin := DMY2Date(1, Date2DMY(pDate, 2), Date2DMY(pDate, 3));
                end;
            prAuditSeq."Audit Period"::Week:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Week);
                    rCalendar.SetFilter("Period Start", '<=%1', pDate);
                    rCalendar.FindLast;
                    dDateBegin := rCalendar."Period Start";
                end;
            prAuditSeq."Audit Period"::Always:
                begin
                    dDateBegin := prAuditSeq."Starting Date";
                end;
            prAuditSeq."Audit Period"::Quarter:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Quarter);
                    rCalendar.SetFilter("Period Start", '<=%1', pDate);
                    rCalendar.FindLast;
                    dDateBegin := rCalendar."Period Start";
                end;
            prAuditSeq."Audit Period"::Once:
                begin
                    dDateBegin := prAuditSeq."Starting Date";
                end;
        end; //CASE

        exit(dDateBegin);

    end;

    local procedure CalculateEndDate(prAuditSeq: Record "HISAudit Sequence Setup"; pDate: Date): Date
    var
        dDateEnd: Date;
        rCalendar: Record Date;
        AuditType: Record "HISAudit Type";
        EmptyDateFormula: DateFormula;
    begin
        if pDate = 0D then
            pDate := WorkDate;
        AuditType.Get(prAuditSeq."Audit Type Code");
        case prAuditSeq."Audit Period" of
            prAuditSeq."Audit Period"::Year:
                begin
                    dDateEnd := DMY2Date(31, 12, Date2DMY(pDate, 3));
                end;
            prAuditSeq."Audit Period"::Month:
                begin
                    dDateEnd := DMY2Date(1, Date2DMY(pDate, 2), Date2DMY(pDate, 3));
                end;
            prAuditSeq."Audit Period"::Week:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Week);
                    rCalendar.SetFilter("Period Start", '<=%1', pDate);
                    rCalendar.FindLast;
                    dDateEnd := rCalendar."Period End";
                end;
            prAuditSeq."Audit Period"::Always:
                begin
                    dDateEnd := prAuditSeq."Ending Date";
                end;
            prAuditSeq."Audit Period"::Quarter:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Quarter);
                    rCalendar.SetFilter("Period Start", '<=%1', pDate);
                    rCalendar.FindLast;
                    dDateEnd := rCalendar."Period End";
                end;
            prAuditSeq."Audit Period"::Once:
                begin
                    dDateEnd := prAuditSeq."Ending Date";
                end;
        end; //CASE
        if dDateEnd = 0D then
            dDateEnd := CalcDate('1M', WorkDate);
        exit(dDateEnd);
    end;

    local procedure GetCompanyContact(var prContact: Record Contact)
    begin
        if prContact.Type = prContact.Type::Person then
            prContact.Get(prContact."Company No.");
    end;

    local procedure CheckProfileQuest(pQuestCode: Code[20]; pContactNo: Code[20]): Boolean
    var
        rProfileQuest: Record "Profile Questionnaire Line";
        rProfileAnswer: Record "Contact Profile Answer";
        bCreateAudit: Boolean;
    begin
        bCreateAudit := false;
        rProfileQuest.Reset;
        rProfileQuest.SetRange("Profile Questionnaire Code", pQuestCode);
        rProfileQuest.SetRange("HISAudit mandatory", true);
        if rProfileQuest.FindSet then
            repeat
                rProfileAnswer.Reset;
                rProfileAnswer.SetRange("Contact No.", pContactNo);
                rProfileAnswer.SetRange("Profile Questionnaire Code", rProfileQuest."Profile Questionnaire Code");
                rProfileAnswer.SetRange("Line No.", rProfileQuest."Line No.");
                if rProfileAnswer.FindFirst then
                    bCreateAudit := true;
            until rProfileQuest.Next = 0;
        exit(bCreateAudit);
    end;

    local procedure GetAuditSequence(prAuditType: Record "HISAudit Type"; pcReference: Code[20]; var prAuditSequence: Record "HISAudit Sequence Setup"): Boolean
    var
        rSeq: Record "HISAudit Sequence Setup";
    begin

        prAuditSequence.Reset;
        prAuditSequence.SetRange("Audit Type", prAuditType.Type);
        prAuditSequence.SetRange("Audit Type Code", prAuditType.Code);
        prAuditSequence.SetRange("Audit Reference", pcReference);
        prAuditSequence.SetFilter("Starting Date", '<=%1|%2', WorkDate, 0D);
        prAuditSequence.SetFilter("Ending Date", '>=%1|%2', WorkDate, 0D);
        if not prAuditSequence.FindLast then begin
            prAuditSequence.SetRange("Audit Reference", '');
            if prAuditSequence.FindLast then
                exit(true);
        end else
            if prAuditType."Every Document" then begin
                prAuditSequence.Init;
                prAuditSequence."Audit Type" := prAuditType.Type;
                prAuditSequence."Audit Type Code" := prAuditType.Code;
                prAuditSequence."Audit Reference" := pcReference;
                prAuditSequence."Audit Period" := prAuditSequence."Audit Period"::Always;
                exit(true);
            end;
        exit(false);
    end;

    local procedure GetJobDate(prJob: Record Job; prAuditType: Record "HISAudit Type"; prAuditSequence: Record "HISAudit Sequence Setup"): Date
    var
        MyDate: Date;
    begin
        MyDate := 0D;
        case prAuditType."Job Date Reference" of
            prAuditType."Job Date Reference"::"Creation Date":
                MyDate := prJob."Creation Date";
            prAuditType."Job Date Reference"::"Starting Date":
                MyDate := prJob."Starting Date";
            prAuditType."Job Date Reference"::"Ending Date":
                MyDate := prJob."Ending Date";
            prAuditType."Job Date Reference"::"Closing Date":
                MyDate := prJob."KVSPSAClosing Date";
            prAuditType."Job Date Reference"::"Postings Allowed Until":
                MyDate := prJob."HISPostings Allowed Until";

            else
                MyDate := prJob."Creation Date";
        end;//CASE
            /*
            IF prAuditSequence."Starting Date" <>0D THEN
              IF MyDate < prAuditSequence."Starting Date" THEN
                EXIT(0D);
            IF prAuditSequence."Ending Date" <> 0D THEN
              IF MyDate > prAuditSequence."Ending Date" THEN
                EXIT(0D);
            */
        exit(MyDate);

    end;

    local procedure CreateMandatoryTempAudit(var rAudit: Record "HISAudit Header" temporary; AuditTypeCode: Code[20])
    var
        rAuditType: Record "HISAudit Type";
        rAuditSeq: Record "HISAudit Sequence Setup";
        bSeqFound: Boolean;
    begin
        rAudit.DeleteAll;
        // 1. Audit Typen abfragen

        rAuditType.Reset;
        rAuditType.SetRange(Mandatory, true);
        if AuditTypeCode <> '' then
            rAuditType.SetRange(Code, AuditTypeCode);
        if rAuditType.FindSet then
            repeat
                bSeqFound := false;
                rAuditSeq.Reset;
                rAuditSeq.SetCurrentKey("Starting Date");
                rAuditSeq.SetRange("Audit Type", rAuditType.Type);
                rAuditSeq.SetRange("Audit Type Code", rAuditType.Code);
                rAuditSeq.SetRange("Audit Reference", '');
                rAuditSeq.SetFilter("Starting Date", '<=%1|%2', WorkDate, 0D);
                rAuditSeq.SetFilter("Ending Date", '>=%1|%2', WorkDate, 0D);
                if rAuditSeq.FindLast then begin
                    // Create for all References
                    CreateTempAuditForAuditType(rAudit, rAuditType, rAuditSeq);
                end else begin
                    rAuditSeq.SetFilter("Audit Reference", '<>%1', '');
                    if rAuditSeq.FindSet then begin
                        repeat
                            // Create with reference
                            CreateTempAuditForAuditType(rAudit, rAuditType, rAuditSeq);
                        until rAuditSeq.Next = 0;
                    end else begin
                        // Create with Dummy Sequence for all References
                        rAuditSeq.SetRange("Audit Reference");
                        rAuditSeq.Init;
                        rAuditSeq."Audit Type" := rAuditType.Type;
                        rAuditSeq."Audit Type Code" := rAuditType.Code;
                        rAuditSeq."Audit Reference" := '';
                        rAuditSeq."Audit Period" := rAuditSeq."Audit Period"::Always;
                        CreateTempAuditForAuditType(rAudit, rAuditType, rAuditSeq);
                    end;
                end;
            until rAuditType.Next = 0;
    end;

    internal procedure CreateMandatoryAuditToDo(AuditTypeCode: Code[20])
    var
        AuditToDo: Record "HISAudit To-Do";
        EntryNo: Integer;
        prTempAuditHeader: Record "HISAudit Header" temporary;
    begin
        CreateMandatoryTempAudit(prTempAuditHeader, AuditTypeCode);
        //prTempAuditHeader.SETRANGE(Mandatory,TRUE);
        if prTempAuditHeader.FindSet(false) then
            repeat
                SaveNewAuditFormToDo(prTempAuditHeader);
            until prTempAuditHeader.Next = 0;
    end;

    internal procedure CheckMandatoryAuditPurchase(pPurchHeader: Record "Purchase Header")
    var
        AuditHeader: Record "HISAudit Header";
        ErrAuditMandatory: Label 'Please create an Audit for this Document first.';
    begin
        if pPurchHeader."HISAudit mandatory" = false then
            exit;
        if pPurchHeader."Document Type" = pPurchHeader."Document Type"::Invoice then begin
            if pPurchHeader."KVSPSAJob No." = '' then
                pPurchHeader."KVSPSAJob No." := pPurchHeader."HISaWF - Project No.";
            AuditHeader.SetRange("Document Type", AuditHeader."Document Type"::"Purchase Invoice");
            AuditHeader.SetRange("Document No.", pPurchHeader."No.");
            if AuditHeader.FindFirst then begin
                if AuditHeader.Status = AuditHeader.Status::Released then
                    CreateAudit(1, pPurchHeader."Buy-from Vendor No.", 2, pPurchHeader."No.", '', pPurchHeader."Document Date", pPurchHeader."HISaWF - Project No.")
                else begin
                    AuditHeader.SetResponsible(pPurchHeader."KVSPSAJob No.");
                end;
            end else
                //CreateAudit(1,pPurchHeader."Buy-from Vendor No.",2,pPurchHeader."No.");
                Error(ErrAuditMandatory);
        end;
    end;

    local procedure CheckJobStatus(prAuditType: Record "HISAudit Type"; pJobNo: Code[20]; prAuditSeq: Record "HISAudit Sequence Setup"; pDateBegin: Date): Boolean
    var
        rJob: Record Job;
        bCreateAudit: Boolean;
        dJobDate: Date;
    begin
        if pJobNo = '' then
            exit(false);
        if not rJob.Get(pJobNo) then
            exit(false);

        bCreateAudit := true;
        if prAuditType."Job Status" <> rJob.Status then
            bCreateAudit := false;
        if prAuditType."Job Status" = prAuditType."Job Status"::"not available" then
            bCreateAudit := true;



        //dJobDate := GetJobDate(rJob,prAuditType,prAuditSeq);
        //IF dJobDate <> 0D THEN BEGIN
        //  IF (dJobDate <> 0D) AND (pDateBegin < CalculateDocDate(dJobDate,prAuditType,prAuditSeq)) THEN
        //    bCreateAudit := TRUE;
        //  IF (dJobDate <> 0D) AND (CalculateEndDate(prAuditSeq,0D) < CalculateDocDate(dJobDate,prAuditType,prAuditSeq)) THEN
        //    bCreateAudit := FALSE;
        //END;

        exit(bCreateAudit);

    end;

    local procedure CheckJobDate(prAuditType: Record "HISAudit Type"; pJobNo: Code[20]; prAuditSeq: Record "HISAudit Sequence Setup"; pDateBegin: Date): Boolean
    var
        rJob: Record Job;
        bCreateAudit: Boolean;
        dJobDate: Date;
    begin
        if prAuditType."Job Date Reference" = prAuditType."Job Date Reference"::" " then
            exit(true);
        if not rJob.Get(pJobNo) then
            exit(false);

        dJobDate := CalculateDocDate(GetJobDate(rJob, prAuditType, prAuditSeq), prAuditType, prAuditSeq);
        if dJobDate = 0D then
            exit(false);

        if (prAuditSeq."Starting Date" <> 0D) and (prAuditSeq."Ending Date" <> 0D) then begin
            if (dJobDate < prAuditSeq."Starting Date") or (dJobDate > prAuditSeq."Ending Date") then
                exit(false);
        end else begin
            if prAuditSeq."Starting Date" <> 0D then
                if dJobDate < prAuditSeq."Starting Date" then
                    exit(false);
            if prAuditSeq."Ending Date" <> 0D then
                if dJobDate > prAuditSeq."Ending Date" then
                    exit(false);
        end;
        //IF pDateBegin > CalculateDocDate(dJobDate,prAuditType,prAuditSeq) THEN
        //  EXIT(FALSE);
        //IF CalculateEndDate(prAuditSeq,0D) < CalculateDocDate(dJobDate,prAuditType,prAuditSeq) THEN
        //  EXIT(FALSE);

        exit(true);
    end;

    local procedure CheckWorkPackageFilter(pDocType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote,"Order"; pDocNo: Code[20]; pAuditType: Code[20]): Boolean
    var
        lPurchHeader: Record "Purchase Header";
        lPurchInvHeader: Record "Purch. Inv. Header";
        lSalesHeader: Record "Sales Header";
        lSalesInvHeader: Record "Sales Invoice Header";
    begin
        case pDocType of
            pDocType::Order:
                begin
                    lPurchHeader.Get(lPurchHeader."Document Type"::Order, pDocNo);
                    if not CheckWorkPackageFilterPurchHeader(lPurchHeader, pAuditType) then
                        exit(false);
                end;
            pDocType::"Purchase Invoice":
                begin
                    lPurchHeader.Get(lPurchHeader."Document Type"::Invoice, pDocNo);
                    if not CheckWorkPackageFilterPurchHeader(lPurchHeader, pAuditType) then
                        exit(false);
                end;
            pDocType::Quote:
                begin
                    lPurchHeader.Get(lPurchHeader."Document Type"::Quote, pDocNo);
                    if not CheckWorkPackageFilterPurchHeader(lPurchHeader, pAuditType) then
                        exit(false);
                end;
            pDocType::"Posted Purch. Invoice":
                begin
                    lPurchInvHeader.Get(pDocNo);
                    if not CheckWorkPackageFilterPurchInv(lPurchInvHeader, pAuditType) then
                        exit(false);
                end;
            pDocType::"Sales Invoice":
                begin
                    lSalesHeader.Get(lSalesHeader."Document Type"::Invoice, pDocNo);
                    if not CheckWorkPackageFilterSalesHeader(lSalesHeader, pAuditType) then
                        exit(false);
                end;
            pDocType::"Posted Sales Invoice":
                begin
                    lSalesInvHeader.Get(pDocNo);
                    if not CheckWorkPackageFilterSalesInv(lSalesInvHeader, pAuditType) then
                        exit(false);
                end;
        end; //CASE

        exit(true);
    end;

    local procedure CheckWorkPackageFilterPurchHeader(pPurchHeader: Record "Purchase Header"; pAuditType: Code[20]): Boolean
    var
        PurchLine: Record "Purchase Line";
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        bReturnVal: Boolean;
    begin
        bReturnVal := false;
        WorkPackageFilter.SetRange("Audit Code", pAuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet then
            exit(true)
        else begin
            pPurchHeader.CalcFields(Amount);
            repeat
                PurchLine.SetRange("Document Type", pPurchHeader."Document Type");
                PurchLine.SetRange("Document No.", pPurchHeader."No.");
                PurchLine.SetFilter(Type, '<>%1', 0);
                PurchLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
                if PurchLine.FindFirst then
                    if pPurchHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                        bReturnVal := true;
            until WorkPackageFilter.Next = 0;
        end;
        exit(bReturnVal);
    end;

    local procedure CheckWorkPackageFilterSalesHeader(pSalesHeader: Record "Sales Header"; pAuditType: Code[20]): Boolean
    var
        SalesLine: Record "Purchase Line";
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        bReturnVal: Boolean;
    begin
        bReturnVal := false;
        WorkPackageFilter.SetRange("Audit Code", pAuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet then
            exit(true)
        else begin
            pSalesHeader.CalcFields(Amount);
            repeat
                SalesLine.SetRange("Document Type", pSalesHeader."Document Type");
                SalesLine.SetRange("Document No.", pSalesHeader."No.");
                SalesLine.SetFilter(Type, '<>%1', 0);
                SalesLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
                if SalesLine.FindFirst then
                    if pSalesHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                        bReturnVal := true;
            until WorkPackageFilter.Next = 0;
        end;
        exit(bReturnVal);
    end;

    local procedure CheckWorkPackageFilterPurchInv(pPurchInvHeader: Record "Purch. Inv. Header"; pAuditType: Code[20]): Boolean
    var
        PurchInvLine: Record "Purch. Inv. Line";
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        bReturnVal: Boolean;
    begin
        bReturnVal := false;
        WorkPackageFilter.SetRange("Audit Code", pAuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet then
            exit(true)
        else begin
            pPurchInvHeader.CalcFields(Amount);
            repeat
                PurchInvLine.SetRange("Document No.", pPurchInvHeader."No.");
                PurchInvLine.SetFilter(Type, '<>%1', 0);
                PurchInvLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
                if PurchInvLine.FindFirst then
                    if pPurchInvHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                        bReturnVal := true;
            until WorkPackageFilter.Next = 0;
        end;
        exit(bReturnVal);
    end;

    local procedure CheckWorkPackageFilterSalesInv(pSalesInvHeader: Record "Sales Invoice Header"; pAuditType: Code[20]): Boolean
    var
        SalesInvLine: Record "Sales Invoice Line";
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        bReturnVal: Boolean;
    begin
        bReturnVal := false;
        WorkPackageFilter.SetRange("Audit Code", pAuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet then
            exit(true)
        else begin
            pSalesInvHeader.CalcFields(Amount);
            repeat
                SalesInvLine.SetRange("Document No.", pSalesInvHeader."No.");
                SalesInvLine.SetFilter(Type, '<>%1', 0);
                SalesInvLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
                if SalesInvLine.FindFirst then
                    if pSalesInvHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                        bReturnVal := true;
            until WorkPackageFilter.Next = 0;
        end;
        exit(bReturnVal);
    end;

    local procedure FindContactByBusinessRelation(Type: Option " ",Customer,Vendor; CustVendNo: Code[20]) ContactCode: Code[20]
    var
        ContBusRel: Record "Contact Business Relation";
        Cont: Record Contact;
    begin
        ContactCode := '';
        ContBusRel.Reset;
        ContBusRel.SetRange("Link to Table", Type);
        ContBusRel.SetRange("No.", CustVendNo);

        if ContBusRel.FindSet then
            repeat
                if Cont.Get(ContBusRel."Contact No.") then
                    if Cont.Type = Cont.Type::Company then
                        ContactCode := Cont."No.";
            until ContBusRel.Next = 0;
        exit(ContactCode);
    end;

    local procedure GetAuditTypeAndCreateToDo()
    begin
    end;

    internal procedure CreateAuditFromDoc(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pcJobNo: Code[20]; poDocumentType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote,"Order"; pcDocumentNo: Code[20]; pDate: Date)
    var
        rTempAudit: Record "HISAudit Header" temporary;
        AuditHeader: Record "HISAudit Header";
        AuditCard: Page "HISAudit Card";
        AuditNo: Integer;
    begin
        AuditNo := CheckAndInsertToDo(prAuditType, pcAuditReference, pcJobNo, poDocumentType, pcDocumentNo, pDate, rTempAudit, '');
        if AuditNo = 0 then
            SaveNewAuditFormToDo(rTempAudit)
        else begin
            if GuiAllowed then begin
                Commit;
                AuditHeader.FilterGroup(2);
                AuditHeader.SetRange("No.", AuditNo);
                AuditHeader.FilterGroup(0);
                AuditCard.SetRecord(AuditHeader);
                AuditCard.SetTableView(AuditHeader);
                AuditCard.RunModal;
            end;
        end;
    end;

    internal procedure CreateToDo(AuditTypeCode: Code[20]; var prToDo: Record "HISAudit To-Do" temporary)
    var
        rAuditType: Record "HISAudit Type";
        rAuditSeq: Record "HISAudit Sequence Setup";
        bSeqFound: Boolean;
    begin
        //---Common Audit -------------------------------------------------------
        prToDo.DeleteAll;
        rAuditType.Reset;
        if AuditTypeCode <> '' then
            rAuditType.SetRange(Code, AuditTypeCode);
        rAuditType.SetRange("Job Audit", false);
        rAuditType.SetRange(Optional, false);
        if rAuditType.FindSet then
            repeat
                bSeqFound := false;
                rAuditSeq.Reset;
                rAuditSeq.SetCurrentKey("Starting Date");
                rAuditSeq.SetRange("Audit Type", rAuditType.Type);
                rAuditSeq.SetRange("Audit Type Code", rAuditType.Code);
                rAuditSeq.SetRange("Audit Reference", '');
                rAuditSeq.SetFilter("Starting Date", '<=%1|%2', WorkDate, 0D);
                rAuditSeq.SetFilter("Ending Date", '>=%1|%2', WorkDate, 0D);
                if rAuditSeq.FindLast then begin
                    bSeqFound := true;
                    CreateCommonAuditToDo(rAuditType, rAuditSeq, prToDo);
                end else begin
                    rAuditSeq.Reset;
                    rAuditSeq.SetCurrentKey("Starting Date");
                    rAuditSeq.SetRange("Audit Type", rAuditType.Type);
                    rAuditSeq.SetRange("Audit Type Code", rAuditType.Code);
                    rAuditSeq.SetFilter("Audit Reference", '<>%1', '');
                    rAuditSeq.SetFilter("Starting Date", '<=%1|%2', WorkDate, 0D);
                    rAuditSeq.SetFilter("Ending Date", '>=%1|%2', WorkDate, 0D);
                    if rAuditSeq.FindSet then begin
                        bSeqFound := true;
                        repeat
                            CreateCommonAuditToDo(rAuditType, rAuditSeq, prToDo);
                        until rAuditSeq.Next = 0;
                    end;
                end;
                if not bSeqFound then begin
                    rAuditSeq.Init;
                    rAuditSeq."Audit Type" := rAuditType.Type;
                    rAuditSeq."Audit Type Code" := rAuditType.Code;
                    rAuditSeq."Audit Reference" := '';
                    rAuditSeq."Audit Period" := rAuditSeq."Audit Period"::Always;
                    CreateCommonAuditToDo(rAuditType, rAuditSeq, prToDo);
                end;
            until rAuditType.Next = 0;

        //---Job Audit------------------------------------------------------------
        rAuditType.Reset;
        if AuditTypeCode <> '' then
            rAuditType.SetRange(Code, AuditTypeCode);
        rAuditType.SetRange("Job Audit", true);
        if rAuditType.FindSet then
            repeat
                CreateJobAuditToDo(rAuditType, prToDo);
            until rAuditType.Next = 0;

        //---Optional Audit-------------------------------------------------------
        rAuditType.Reset;
        rAuditType.SetRange("Job Audit", false);
        rAuditType.SetRange(Optional, true);
        if AuditTypeCode <> '' then
            rAuditType.SetRange(Code, AuditTypeCode);
        if rAuditType.FindSet then
            repeat
                bSeqFound := false;
                rAuditSeq.Reset;
                rAuditSeq.SetCurrentKey("Starting Date");
                rAuditSeq.SetRange("Audit Type", rAuditType.Type);
                rAuditSeq.SetRange("Audit Type Code", rAuditType.Code);
                rAuditSeq.SetRange("Audit Reference", '');
                rAuditSeq.SetFilter("Starting Date", '<=%1|%2', WorkDate, 0D);
                rAuditSeq.SetFilter("Ending Date", '>=%1|%2', WorkDate, 0D);
                if rAuditSeq.FindLast then begin
                    bSeqFound := true;
                    CreateOptionalAuditToDo(rAuditType, rAuditSeq, prToDo);
                end else begin
                    rAuditSeq.Reset;
                    rAuditSeq.SetCurrentKey("Starting Date");
                    rAuditSeq.SetRange("Audit Type", rAuditType.Type);
                    rAuditSeq.SetRange("Audit Type Code", rAuditType.Code);
                    rAuditSeq.SetFilter("Audit Reference", '<>%1', '');
                    rAuditSeq.SetFilter("Starting Date", '<=%1|%2', WorkDate, 0D);
                    rAuditSeq.SetFilter("Ending Date", '>=%1|%2', WorkDate, 0D);
                    if rAuditSeq.FindSet then begin
                        bSeqFound := true;
                        repeat
                            CreateOptionalAuditToDo(rAuditType, rAuditSeq, prToDo);
                        until rAuditSeq.Next = 0;
                    end;
                end;
                if not bSeqFound then begin
                    rAuditSeq.Init;
                    rAuditSeq."Audit Type" := rAuditType.Type;
                    rAuditSeq."Audit Type Code" := rAuditType.Code;
                    rAuditSeq."Audit Reference" := '';
                    rAuditSeq."Audit Period" := rAuditSeq."Audit Period"::Always;
                    CreateOptionalAuditToDo(rAuditType, rAuditSeq, prToDo);
                end;
                if rAuditSeq.FindLast then begin
                    CreateOptionalAuditToDo(rAuditType, rAuditSeq, prToDo);
                end;
            until rAuditType.Next = 0;
    end;

    internal procedure CreateAudit(pAuditType: Option " ",Vendor,Customer,Job,Contact; pAuditReference: Code[20]; pDocumentType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote,"Order"; pDocumentNo: Code[20]; pAuditTypeCode: Code[20]; pDate: Date; pJobNo: Code[20])
    var
        AuditHeader: Record "HISAudit Header";
        AuditType: Record "HISAudit Type";
        AuditCard: Page "HISAudit Card";
        AuditTypes: Page "HISAudit Types";
        AuditSeq: Record "HISAudit Sequence Setup";
        rJob: Record Job;
        JobNo: Code[20];
        JobStatus: enum KVSPSAJobBudgetStatus; //Option Planning,Quote,Open,Completed,,,,,Lost;
        dDateBegin: Date;
        bAuditTypeSelected: Boolean;
        TempAuditHeader: Record "HISAudit Header" temporary;
    begin
        // HIS140.DAKO++
        bAuditTypeSelected := false;
        if pAuditTypeCode <> '' then begin
            AuditType.Get(pAuditTypeCode);
            bAuditTypeSelected := true;
        end else begin
            AuditType.SetRange(Type, pAuditType);
            if pDocumentType <> 0 then
                AuditType.SetRange("Document Type", pDocumentType)
            else
                AuditType.SetRange("Document Type", 0);
            AuditType.SetRange(Standard, true);
            if not AuditType.FindFirst then begin
                AuditType.Reset;
                if pAuditType = pAuditType::Customer then begin
                    AuditType.SetFilter(Type, '<>%1', AuditType.Type::Vendor);
                    //AuditType.SETFILTER(Area,'<>%1',AuditType.Area::Purchase);
                    if pJobNo = '' then
                        AuditType.SetFilter(Area, '%1|%2', AuditType.Area::Sales, 0);
                    if pDocumentNo = '' then begin
                        //AuditType.SETRANGE(Type,AuditType.Type::Customer);
                        AuditType.SetRange(Area, AuditType.Area::" ");
                    end else begin
                        AuditType.SetRange("Document Type", pDocumentType);
                        AuditType."Document No. Filter" := pDocumentNo;
                    end;
                end;
                if pAuditType = pAuditType::Vendor then begin
                    AuditType.SetFilter(Type, '<>%1', AuditType.Type::Customer);
                    //AuditType.SETFILTER(Area,'<>%1',AuditType.Area::Sales);
                    if pJobNo = '' then
                        AuditType.SetFilter(Area, '%1|%2', AuditType.Area::Purchase, 0);
                    if pDocumentNo = '' then begin
                        //AuditType.SETRANGE(Type,AuditType.Type::Vendor);
                        AuditType.SetRange(Area, AuditType.Area::" ");
                    end else begin
                        AuditType.SetRange("Document Type", pDocumentType);
                        AuditType."Document No. Filter" := pDocumentNo;
                    end;
                end;

                if pAuditType = pAuditType::Contact then begin
                    AuditType.SetRange(Type, AuditType.Type::Contact);
                    if pDocumentType <> 0 then begin
                        if pDocumentType in [pDocumentType::"Posted Purch. Invoice", pDocumentType::"Purchase Invoice", pDocumentType::"Purchase Rcpt."] then
                            AuditType.SetFilter(Area, '%1|%2', AuditType.Area::Purchase, 0);
                        if pDocumentType in [pDocumentType::"Posted Sales Invoice", pDocumentType::"Sales Invoice", pDocumentType::"Sales Shipment"] then
                            AuditType.SetFilter(Area, '%1|%2', AuditType.Area::Sales, 0);
                        AuditType."Document No. Filter" := pDocumentNo;
                    end;
                    if (pJobNo <> '') and (pDocumentType = 0) then
                        AuditType.SetFilter(Area, '%1|%2', AuditType.Area::Job, 0)
                    else
                        if (pJobNo = '') and (pDocumentType = 0) then
                            AuditType.SetRange(Area, 0);
                end;

                if pAuditType = pAuditType::Job then begin
                    AuditType.SetRange(Type, AuditType.Type::Job);
                    if pDocumentNo = '' then begin
                        AuditType.SetFilter(Area, '%1|%2', AuditType.Area::Job, 0);
                        AuditType."Document No. Filter" := pJobNo;
                    end else begin
                        AuditType.SetRange("Document Type", pDocumentType);
                        AuditType."Document No. Filter" := pDocumentNo;
                    end;
                end;

                if AuditType.FindFirst then begin
                    if AuditType.Count > 1 then begin
                        AuditTypes.LookupMode(true);
                        AuditTypes.SetTableView(AuditType);
                        if AuditTypes.RunModal = ACTION::LookupOK then begin
                            AuditTypes.GetRecord(AuditType);
                            bAuditTypeSelected := true;
                        end;
                    end else
                        bAuditTypeSelected := true;
                end;
            end else
                bAuditTypeSelected := true;
        end;
        if not bAuditTypeSelected then
            Error('Es wurde kein Audit-Typ im Filter %1 gefunden.', AuditType.GetFilters);
        case AuditType.Type of
            AuditType.Type::Contact:
                begin
                    if pAuditType = pAuditType::Customer then
                        pAuditReference := FindContactByBusinessRelation(1, pAuditReference);
                    if pAuditType = pAuditType::Vendor then
                        pAuditReference := FindContactByBusinessRelation(2, pAuditReference);
                    if pAuditType = pAuditType::Job then
                        pAuditReference := pJobNo;
                end;
            AuditType.Type::Customer:
                begin

                end;
            AuditType.Type::Vendor:
                begin

                end;
            AuditType.Type::Job:
                begin
                    rJob.Get(pJobNo);
                    JobNo := rJob."No.";
                    JobStatus := rJob.Status;
                    if AuditType."Job Status" <> rJob.Status then
                        Error('Projekt Status ist für diesen Audit Typ nicht zulässig.');
                    pAuditReference := rJob."No.";
                end;
        end;// CASE
        /*
        IF pDocumentType <> 0 THEN BEGIN
          IF AuditType.Type = AuditType.Type::Contact THEN BEGIN
            IF pAuditType = pAuditType::Customer THEN
              pAuditReference := FindContactByBusinessRelation(1,pAuditReference);
            IF pAuditType = pAuditType::Vendor THEN
              pAuditReference := FindContactByBusinessRelation(2,pAuditReference);
          END;
        END;
        
        IF (pDocumentType = 0) AND (pJobNo <> '') THEN
          IF rJob.GET(pDocumentNo) THEN BEGIN
            JobNo := rJob."No.";
            JobStatus := rJob.Status;
            IF AuditType."Job Status" <> rJob.Status THEN
              ERROR('Projekt Status ist für diesen Audit Typ nicht zulässig.');
            IF pAuditType = pAuditType::Job THEN
              pAuditReference := rJob."No.";
          END ELSE BEGIN
            JobNo := '';
            JobStatus := 0;
          END;
        */
        if pAuditReference = '' then
            Error('Keine Audit Referenz für %1 gefunden', AuditType.Type);

        if GetAuditSequence(AuditType, pAuditReference, AuditSeq) then
            dDateBegin := CalculateBeginDate(AuditSeq, 0D)
        else
            dDateBegin := 0D;

        if pDate < dDateBegin then begin
            Message(txtAuditExpired);
            exit;
        end;

        if pDocumentNo <> '' then begin
            if not CheckWorkPackageFilter(pDocumentType, pDocumentNo, AuditType.Code) then
                exit;
        end;
        CreateAuditFromDoc(AuditType, pAuditReference, pJobNo, pDocumentType, pDocumentNo, dDateBegin);
        /*
        CreateTempAuditForAuditType(TempAuditHeader,AuditType,AuditSeq);
        SaveNewAuditFormToDo(TempAuditHeader);
        
        IF GetExistingAudit(AuditType,
                            pAuditReference,
                            dDateBegin,
                            JobNo,
                            pDocumentType,
                            pDocumentNo) = 0
        THEN BEGIN
        
          AuditHeader.INIT;
          AuditHeader.INSERT(TRUE);
          AuditHeader.VALIDATE("Audit Type Code", AuditType.Code);
          AuditHeader.VALIDATE("Audit Reference",pAuditReference);
          //IF (pAuditType <> pAuditType::Job) AND (pAuditType <> pAuditType::Contact) THEN BEGIN
          IF (pDocumentType <> 0) AND (pDocumentNo <> '') THEN BEGIN
            AuditHeader.VALIDATE("Document Type",pDocumentType);
            AuditHeader.VALIDATE("Document No.",pDocumentNo);
          END;
          AuditHeader."Begin Date" := dDateBegin;
          IF (pDocumentType = 0) AND (pDocumentNo <> '') THEN BEGIN
            IF rJob.GET(pDocumentNo) THEN
              AuditHeader.VALIDATE("Job No.",rJob."No.");
          END;
          AuditHeader.Description := COPYSTR(STRSUBSTNO(txtAuditDescription,
                                                AuditType.Description,
                                                FORMAT(AuditHeader."Audit Type"),
                                                AuditHeader."Audit Reference",
                                                AuditHeader."Reference Name"),1,250);
          AuditHeader.MODIFY(TRUE);
        
        END ELSE
          AuditHeader.GET(GetExistingAudit(AuditType,
                                          pAuditReference,
                                          dDateBegin,
                                          JobNo,
                                          pDocumentType,
                                          pDocumentNo));
        IF GUIALLOWED THEN BEGIN
          AuditHeader.FILTERGROUP(2);
          AuditHeader.SETRANGE("No.",TempAuditHeader);
          AuditHeader.FILTERGROUP(0);
          AuditCard.SETRECORD(AuditHeader);
          AuditCard.SETTABLEVIEW(AuditHeader);
          AuditCard.RUNMODAL;
        END;
        // HIS140.DAKO--
        */

    end;

    internal procedure CreateSequence(pAuditType: Option " ",Vendor,Customer,Job,Contact; pReference: Code[20])
    var
        AuditType: Record "HISAudit Type";
        AuditTypes: Page "HISAudit Types";
        txtErrNoAuditType: Label 'No Audit Type found for Type %1.';
    begin
        AuditType.SetRange(Type, pAuditType);
        if not AuditType.FindFirst then
            Error(txtErrNoAuditType, pAuditType);
        AuditTypes.SetTableView(AuditType);
        AuditTypes.RunModal;
    end;

    local procedure "---OLD---"()
    begin
    end;

    internal procedure CreatAuditFromToDo(pAuditToDo: Record "HISAudit To-Do" temporary)
    var
        AuditHeader: Record "HISAudit Header";
        AuditSeq: Record "HISAudit Sequence Setup";
        AuditType: Record "HISAudit Type";
        dDateBegin: Date;
        AuditCard: Page "HISAudit Card";
    begin
        AuditType.Get(pAuditToDo."Audit Type Code");
        if GetAuditSequence(AuditType, pAuditToDo."Audit Reference", AuditSeq) then
            dDateBegin := CalculateBeginDate(AuditSeq, 0D)
        else
            dDateBegin := 0D;

        if pAuditToDo.Date < dDateBegin then begin
            Message(txtAuditExpired);
            exit;
        end;
        if GetExistingAudit(AuditType,
                            pAuditToDo."Audit Reference",
                            dDateBegin,
                            pAuditToDo."Job No.",
                            pAuditToDo."Document Type",
                            pAuditToDo."Document No.") = 0
        then begin
            AuditHeader.Init;
            AuditHeader.Insert(true);
            AuditHeader.Validate("Audit Type Code", pAuditToDo."Audit Type Code");
            AuditHeader.Validate("Audit Reference", pAuditToDo."Audit Reference");
            //IF (pAuditType <> pAuditType::Job) AND (pAuditType <> pAuditType::Contact) THEN BEGIN
            AuditHeader.Validate("Document Type", pAuditToDo."Document Type");
            AuditHeader.Validate("Document No.", pAuditToDo."Document No.");
            AuditHeader.Validate("Job No.", pAuditToDo."Job No.");
            AuditHeader.Validate("Job Status", pAuditToDo."Job Status");
            AuditHeader.Description := CopyStr(StrSubstNo(txtAuditDescription,
                                                  AuditType.Description,
                                                  Format(AuditHeader."Audit Type"),
                                                  AuditHeader."Audit Reference",
                                                  AuditHeader."Reference Name"), 1, 250);
            AuditHeader."Begin Date" := dDateBegin;
            AuditHeader.Modify(true);

        end else
            AuditHeader.Get(GetExistingAudit(AuditType,
                                            pAuditToDo."Audit Reference",
                                            dDateBegin,
                                            pAuditToDo."Job No.",
                                            pAuditToDo."Document Type",
                                            pAuditToDo."Document No."));
        if GuiAllowed then begin
            Commit;
            AuditHeader.FilterGroup(2);
            AuditHeader.SetRange("No.", AuditHeader."No.");
            AuditHeader.FilterGroup(0);
            AuditCard.SetRecord(AuditHeader);
            AuditCard.SetTableView(AuditHeader);
            AuditCard.RunModal;
        end;
    end;

    local procedure CreateJobAuditToDo(pAuditType: Record "HISAudit Type"; var prToDo: Record "HISAudit To-Do" temporary)
    var
        rJob: Record Job;
        rAudit: Record "HISAudit Header";
        rAuditSeq: Record "HISAudit Sequence Setup";
        rTempAudit: Record "HISAudit Header" temporary;
        rPurchInv: Record "Purch. Inv. Header";
        rSalesInv: Record "Sales Invoice Header";
        rJobContact: Record "KVSPSAJob Contact";
        rContact: Record Contact;
        rProfileQuest: Record "Profile Questionnaire Line";
        rProfileAnswer: Record "Contact Profile Answer";
        bCreateAudit: Boolean;
        AuditSeq: Record "HISAudit Sequence Setup";
        dDateBegin: Date;
        txtAuditDescription: Label 'Audit %1 for %2 %3 %4';
    begin
        // Job Audit
        // Depends on Job Status, not Sequence Period
        // Sequence can be used for Filtering, Sequence Period has no effect
        // For each Job, only Job Contacts will be listed
        // For Contacs, Profile will be checked
        //--------------------------------------------------------
        // Find Jobs with Job Status
        rJob.Reset;
        if pAuditType."Job Status" <> pAuditType."Job Status"::"not available" then
            rJob.SetRange(Status, pAuditType."Job Status");

        if rJob.FindSet then
            repeat
                // Find all References from Job
                if pAuditType.Area = pAuditType.Area::Purchase then begin
                    // Job Audit Area Purchase
                    if pAuditType.Type = pAuditType.Type::Vendor then begin
                        // Job Audit Area Purchase Vendor
                        // Find all Vendors with Job
                        rPurchInv.Reset;
                        rPurchInv.SetRange("KVSPSAJob No.", rJob."No.");
                        if rPurchInv.FindSet then
                            repeat
                                // Check, if Audit already exists
                                if GetAuditSequence(pAuditType, rPurchInv."Buy-from Vendor No.", rAuditSeq) then
                                    dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                else
                                    dDateBegin := 0D;
                                if CalculateDocDate(rPurchInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then begin
                                    // Fall ##13
                                    CheckAndInsertToDo(pAuditType,
                                                      rPurchInv."Buy-from Vendor No.",
                                                      rJob."No.",
                                                      5, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                      rPurchInv."No.",
                                                      dDateBegin,
                                                      rTempAudit, '');
                                end;
                            until rPurchInv.Next = 0;

                    end;
                    if pAuditType.Type = pAuditType.Type::Contact then begin
                        // Job Audit Area Purchase Contact
                        // Find all Contacts with Job in Purchase
                        if pAuditType."Job Contacts" then begin
                            rJobContact.Reset;
                            rJobContact.SetRange("Job No.", rJob."No.");
                            if rJobContact.FindSet then
                                repeat
                                    bCreateAudit := false;
                                    if rContact.Get(rJobContact."Contact No.") then begin
                                        if rContact.Type = rContact.Type::Company then begin
                                            if GetAuditSequence(pAuditType, rJobContact."Contact No.", rAuditSeq) then
                                                dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                            else
                                                dDateBegin := 0D;
                                            // Check Contact Questionaire
                                            if pAuditType."Profile Questionnaire Code" <> '' then
                                                bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rJobContact."Contact No.")
                                            else
                                                bCreateAudit := true;

                                            if bCreateAudit then begin
                                                // Check, if Audit already exists


                                                if GetJobDate(rJob, pAuditType, rAuditSeq) <> 0D then begin
                                                    // Fall ##04.0
                                                    CheckAndInsertToDo(pAuditType,
                                                                      rJobContact."Contact No.",
                                                                      rJob."No.",
                                                                      0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                                      '',
                                                                      dDateBegin,
                                                                      rTempAudit, '');
                                                end;
                                            end;
                                        end;
                                    end;
                                until rJobContact.Next = 0;
                        end else begin
                            rPurchInv.Reset;
                            rPurchInv.SetRange("KVSPSAJob No.", rJob."No.");
                            if rPurchInv.FindSet then
                                repeat
                                    bCreateAudit := false;

                                    if rContact.Get(rPurchInv."Buy-from Contact No.") then begin
                                        //IF rContact.Type = rContact.Type::Company THEN BEGIN
                                        GetCompanyContact(rContact);
                                        if GetAuditSequence(pAuditType, rContact."No.", rAuditSeq) then
                                            dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                        else
                                            dDateBegin := 0D;
                                        // Check Contact Questionaire
                                        if pAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rContact."No.")
                                        else
                                            bCreateAudit := true;

                                        if bCreateAudit then begin
                                            // Check, if Audit already exists


                                            if GetJobDate(rJob, pAuditType, rAuditSeq) <> 0D then begin
                                                // Fall ##04.1
                                                CheckAndInsertToDo(pAuditType,
                                                                  rContact."No.",
                                                                  rJob."No.",
                                                                  0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                                  '',
                                                                  dDateBegin,
                                                                  rTempAudit, '');
                                            end;
                                        end;
                                        //END;
                                    end;
                                until rPurchInv.Next = 0;
                        end;

                    end;
                end;
                if pAuditType.Area = pAuditType.Area::Sales then begin
                    // Job Audit Area Sales
                    if pAuditType.Type = pAuditType.Type::Customer then begin
                        // Job Audit Area Sales Customer
                        // Find all Customer with Job
                        rSalesInv.Reset;
                        rSalesInv.SetRange("KVSPSAJob No.", rJob."No.");
                        if rSalesInv.FindSet then
                            repeat
                                // Check, if Audit already exists
                                if GetAuditSequence(pAuditType, rSalesInv."Sell-to Customer No.", rAuditSeq) then
                                    dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                else
                                    dDateBegin := 0D;
                                if CalculateDocDate(rSalesInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then begin
                                    // Fall ##16
                                    CheckAndInsertToDo(pAuditType,
                                                       rSalesInv."Sell-to Customer No.",
                                                       rJob."No.",
                                                       6, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                       rSalesInv."No.",
                                                       dDateBegin,
                                                       rTempAudit, '');
                                end;
                            until rPurchInv.Next = 0;
                    end;
                    if pAuditType.Type = pAuditType.Type::Contact then begin
                        // Job Audit Area Sales Contact
                        // Find all Contacts with Job in Sales
                        // Check Contact Questionaire
                        if pAuditType."Job Contacts" then begin
                            rJobContact.Reset;
                            rJobContact.SetRange("Job No.", rJob."No.");
                            if rJobContact.FindSet then
                                repeat
                                    bCreateAudit := false;
                                    if rContact.Get(rJobContact."Contact No.") then begin
                                        if rContact.Type = rContact.Type::Company then begin
                                            // Check Contact Questionaire
                                            if pAuditType."Profile Questionnaire Code" <> '' then
                                                bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rJobContact."Contact No.")
                                            else
                                                bCreateAudit := true;

                                            if bCreateAudit then begin
                                                // Check, if Audit already exists
                                                if GetAuditSequence(pAuditType, rJobContact."Contact No.", rAuditSeq) then
                                                    dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                                else
                                                    dDateBegin := 0D;

                                                if GetJobDate(rJob, pAuditType, rAuditSeq) <> 0D then begin
                                                    // Fall ##07
                                                    CheckAndInsertToDo(pAuditType,
                                                                    rJobContact."Contact No.",
                                                                    rJob."No.",
                                                                    0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                                    '',
                                                                    dDateBegin,
                                                                    rTempAudit, '');
                                                end;
                                            end;
                                        end;
                                    end;
                                until rJobContact.Next = 0;
                        end else begin
                            rSalesInv.Reset;
                            rSalesInv.SetRange("KVSPSAJob No.", rJob."No.");
                            if rSalesInv.FindSet then
                                repeat
                                    if rContact.Get(rSalesInv."Sell-to Contact No.") then begin
                                        GetCompanyContact(rContact);
                                        // Check Contact Questionaire
                                        if pAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rJobContact."Contact No.")
                                        else
                                            bCreateAudit := true;
                                        if bCreateAudit then begin
                                            // Check, if Audit already exists
                                            if GetAuditSequence(pAuditType, rJobContact."Contact No.", rAuditSeq) then
                                                dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                            else
                                                dDateBegin := 0D;

                                            if GetJobDate(rJob, pAuditType, rAuditSeq) <> 0D then begin
                                                // Fall ##07
                                                CheckAndInsertToDo(pAuditType,
                                                                rJobContact."Contact No.",
                                                                rJob."No.",
                                                                0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                                '',
                                                                dDateBegin,
                                                                rTempAudit, '');
                                            end;
                                        end;
                                    end;
                                until rSalesInv.Next = 0;
                        end;
                    end;
                end;
                if pAuditType.Area = pAuditType.Area::Job then begin
                    // Job Audit Job
                    if pAuditType.Type = pAuditType.Type::Contact then begin
                        //IF pAuditType."Job Contacts" THEN BEGIN
                        rJobContact.Reset;
                        rJobContact.SetRange("Job No.", rJob."No.");
                        if rJobContact.FindSet then
                            repeat
                                bCreateAudit := false;
                                if rContact.Get(rJobContact."Contact No.") then begin
                                    if rContact.Type = rContact.Type::Company then begin
                                        // Check Contact Questionaire
                                        if pAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rJobContact."Contact No.")
                                        else
                                            bCreateAudit := true;
                                    end;
                                    if bCreateAudit then begin
                                        if GetAuditSequence(pAuditType, rJobContact."Contact No.", rAuditSeq) then
                                            dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                        else
                                            dDateBegin := 0D;

                                        if GetJobDate(rJob, pAuditType, rAuditSeq) <> 0D then begin
                                            // Fall ##10
                                            CheckAndInsertToDo(pAuditType,
                                                              rContact."No.",
                                                              rJob."No.",
                                                              0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                              '',
                                                              dDateBegin,
                                                              rTempAudit, '');
                                        end;
                                    end;
                                end;
                            until rJobContact.Next = 0;
                        //END;
                    end;
                    if pAuditType.Type = pAuditType.Type::Job then begin
                        if GetAuditSequence(pAuditType, rJobContact."Contact No.", rAuditSeq) then
                            dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                        else
                            dDateBegin := 0D;
                        if GetJobDate(rJob, pAuditType, rAuditSeq) <> 0D then begin
                            // Fall ##19
                            CheckAndInsertToDo(pAuditType,
                                                rJob."No.",
                                                rJob."No.",
                                                0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                '',
                                                dDateBegin,
                                                rTempAudit, '');
                        end;
                    end;
                end;
            until rJob.Next = 0;

        InsertAuditToDo(rTempAudit, prToDo);
    end;

    local procedure CreateCommonAuditToDo(pAuditType: Record "HISAudit Type"; pAuditSeq: Record "HISAudit Sequence Setup"; var prToDo: Record "HISAudit To-Do" temporary)
    var
        rJob: Record Job;
        rAudit: Record "HISAudit Header";
        rTempAudit: Record "HISAudit Header" temporary;
        rPurchInv: Record "Purch. Inv. Header";
        rSalesInv: Record "Sales Invoice Header";
        rJobContact: Record "KVSPSAJob Contact";
        rContact: Record Contact;
        rProfileQuest: Record "Profile Questionnaire Line";
        rProfileAnswer: Record "Contact Profile Answer";
        bCreateAudit: Boolean;
        dDateBegin: Date;
        txtAuditDescription: Label 'Audit %1 for %2 %3 %4';
        rAuditSeq: Record "HISAudit Sequence Setup";
    begin
        // Common Audit
        //----------------------------------------------------------
        dDateBegin := CalculateBeginDate(pAuditSeq, 0D);
        case pAuditType.Type of
            pAuditType.Type::Contact:
                // Common Audit Contact
                begin
                    // depends on Area, which Record to be checked

                    if pAuditType.Area = pAuditType.Area::Purchase then begin
                        // Common Audit Contact Area Purchase
                        rPurchInv.Reset;
                        rPurchInv.SetCurrentKey("Document Date");

                        rPurchInv.SetFilter("Document Date", '>=%1', dDateBegin);
                        if rPurchInv.FindLast then
                            repeat
                                if CalculateDocDate(rPurchInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then begin
                                    rPurchInv.CalcFields(Amount);
                                    if rPurchInv."KVSPSAJob No." = '' then
                                        rPurchInv."KVSPSAJob No." := rPurchInv."HISaWF - Project No.";
                                    if rPurchInv."HISCompany Contact No." = '' then
                                        if rContact.Get(rPurchInv."Buy-from Contact No.") then
                                            if rContact.Type = rContact.Type::Person then
                                                rPurchInv."HISCompany Contact No." := rContact."Company No."
                                            else
                                                rPurchInv."HISCompany Contact No." := rContact."No.";
                                    if rPurchInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                        if pAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rPurchInv."HISCompany Contact No.")
                                        else
                                            bCreateAudit := true;
                                        if bCreateAudit then
                                            // Fall ##02
                                            CheckAndInsertToDo(pAuditType,
                                        rPurchInv."HISCompany Contact No.",
                                        rPurchInv."KVSPSAJob No.",
                                        5, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                        rPurchInv."No.",
                                        dDateBegin,
                                        rTempAudit, '');
                                    end;
                                end;
                            until rPurchInv.Next(-1) = 0;
                    end;
                    if pAuditType.Area = pAuditType.Area::Sales then begin
                        // Common Audit Contact Area Sales
                        rSalesInv.Reset;
                        rSalesInv.SetCurrentKey("Document Date");
                        rSalesInv.SetFilter("Document Date", '>=%1', dDateBegin);
                        if rSalesInv.FindLast then
                            repeat
                                if CalculateDocDate(rSalesInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then begin
                                    rSalesInv.CalcFields(Amount);
                                    if rContact.Get(rSalesInv."Sell-to Contact No.") then
                                        if rContact.Type = rContact.Type::Person then
                                            rSalesInv."Sell-to Contact No." := rContact."Company No.";
                                    if rSalesInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                        if pAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rSalesInv."Sell-to Contact No.")
                                        else
                                            bCreateAudit := true;
                                        if bCreateAudit then
                                            // Fall ##05
                                            CheckAndInsertToDo(pAuditType,
                                        rSalesInv."Sell-to Contact No.",
                                        rSalesInv."KVSPSAJob No.",
                                        6, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                        rSalesInv."No.",
                                        dDateBegin,
                                        rTempAudit, '');
                                    end;
                                end;
                            until rSalesInv.Next(-1) = 0;
                    end;
                    if pAuditType.Area = pAuditType.Area::Job then begin
                        // Common Audit Contact Area Job
                        rJob.Reset;
                        case pAuditType."Job Date Reference" of
                            pAuditType."Job Date Reference"::"Starting Date":
                                rJob.SetFilter("Starting Date", '>=%1', dDateBegin);
                            pAuditType."Job Date Reference"::"Ending Date":
                                rJob.SetFilter("Ending Date", '>=%1', dDateBegin);
                            pAuditType."Job Date Reference"::"Creation Date":
                                rJob.SetFilter("Creation Date", '>=%1', dDateBegin);
                            pAuditType."Job Date Reference"::"Closing Date":
                                rJob.SetFilter("KVSPSAClosing Date", '>=%1', dDateBegin);
                            else
                                Error('Projekt Datumsreferenz muss angegeben werden in Audit Typ');
                        end;
                        if rJob.FindSet then
                            repeat
                                if rContact.Get(rJob."Sell-to Contact No.") then
                                    if rContact.Type = rContact.Type::Person then
                                        rJob."Sell-to Contact No." := rContact."Company No.";
                                if pAuditType."Profile Questionnaire Code" <> '' then
                                    bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rJob."Sell-to Contact No.")
                                else
                                    bCreateAudit := true;
                                if bCreateAudit then
                                    // Fall ##08
                                    CheckAndInsertToDo(pAuditType,
                                    rJob."Sell-to Contact No.",
                                    rJob."No.",
                                    0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                    '',
                                    dDateBegin,
                                    rTempAudit, '');
                            until rJob.Next = 0;
                    end;
                end;
            pAuditType.Type::Customer:
                // Common Audit Customer
                begin
                    // Check Sales Invoices
                    rSalesInv.Reset;
                    rSalesInv.SetCurrentKey("Document Date");
                    rSalesInv.SetFilter("Document Date", '>=%1', dDateBegin);
                    if rSalesInv.FindLast then
                        repeat
                            if CalculateDocDate(rSalesInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then begin
                                rSalesInv.CalcFields(Amount);
                                if rSalesInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                    // Fall ##14
                                    CheckAndInsertToDo(pAuditType,
                                                    rSalesInv."Sell-to Customer No.",
                                                    rSalesInv."KVSPSAJob No.",
                                                    6, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                    rSalesInv."No.",
                                                    dDateBegin,
                                                    rTempAudit, '');
                                end;
                            end;
                        until rSalesInv.Next(-1) = 0;
                end;
            pAuditType.Type::Job:
                // Common Audit Job
                begin
                    // Check Job
                    rJob.Reset;
                    case pAuditType."Job Date Reference" of
                        pAuditType."Job Date Reference"::"Starting Date":
                            rJob.SetFilter("Starting Date", '>=%1', dDateBegin);
                        pAuditType."Job Date Reference"::"Ending Date":
                            rJob.SetFilter("Ending Date", '>=%1', dDateBegin);
                        pAuditType."Job Date Reference"::"Creation Date":
                            rJob.SetFilter("Creation Date", '>=%1', dDateBegin);
                        pAuditType."Job Date Reference"::"Closing Date":
                            rJob.SetFilter("KVSPSAClosing Date", '>=%1', dDateBegin);
                        else
                            Error('Projekt Datumsreferenz muss angegeben werden in Audit Typ');
                    end;
                    if pAuditType."Job Status" <> pAuditType."Job Status"::"not available" then
                        rJob.SetRange(Status, pAuditType."Job Status");
                    if rJob.FindSet then
                        repeat
                            // Fall ##17
                            CheckAndInsertToDo(pAuditType,
                                               rJob."No.",
                                               rJob."No.",
                                               0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                               '',
                                               dDateBegin,
                                               rTempAudit, '');
                        until rJob.Next = 0;
                end;
            pAuditType.Type::Vendor:
                // Common Audit Vendor
                begin
                    // Check Purchase Invoices
                    rPurchInv.Reset;
                    rPurchInv.SetCurrentKey("Document Date");
                    rPurchInv.SetFilter("Document Date", '>=%1', dDateBegin);
                    if rPurchInv.FindLast then
                        repeat
                            if CalculateDocDate(rPurchInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then begin
                                rPurchInv.CalcFields(Amount);
                                if rPurchInv."KVSPSAJob No." = '' then
                                    rPurchInv."KVSPSAJob No." := rPurchInv."HISaWF - Project No.";
                                if rPurchInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                    // Fall ##11
                                    CheckAndInsertToDo(pAuditType,
                                            rPurchInv."Buy-from Vendor No.",
                                            rPurchInv."KVSPSAJob No.",
                                            5, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                            rPurchInv."No.",
                                            dDateBegin,
                                            rTempAudit, '');
                                end;
                            end;
                        until rPurchInv.Next(-1) = 0;
                end;
        end; // CASE

        InsertAuditToDo(rTempAudit, prToDo);
    end;

    local procedure CreateOptionalAuditToDo(pAuditType: Record "HISAudit Type"; pAuditSeq: Record "HISAudit Sequence Setup"; var prToDo: Record "HISAudit To-Do" temporary)
    var
        rJob: Record Job;
        rAudit: Record "HISAudit Header";
        rTempAudit: Record "HISAudit Header" temporary;
        rPurchInv: Record "Purch. Inv. Header";
        rSalesInv: Record "Sales Invoice Header";
        rJobContact: Record "KVSPSAJob Contact";
        rContact: Record Contact;
        rProfileQuest: Record "Profile Questionnaire Line";
        rProfileAnswer: Record "Contact Profile Answer";
        bCreateAudit: Boolean;
        dDateBegin: Date;
        txtAuditDescription: Label 'Audit %1 for %2 %3 %4';
    begin
        // Optional Audit
        //----------------------------------------------------------
        dDateBegin := CalculateBeginDate(pAuditSeq, 0D);
        case pAuditType.Type of
            pAuditType.Type::Contact:
                // Common Audit Contact
                begin
                    // depends on Area, which Record to be checked

                    if pAuditType.Area = pAuditType.Area::Purchase then begin
                        // Common Audit Contact Area Purchase
                        rPurchInv.Reset;
                        rPurchInv.SetCurrentKey("Document Date");

                        rPurchInv.SetFilter("Document Date", '>=%1', dDateBegin);
                        if rPurchInv.FindLast then
                            repeat
                                if CalculateDocDate(rPurchInv."Document Date", pAuditType, pAuditSeq) >= dDateBegin then begin
                                    rPurchInv.CalcFields(Amount);
                                    if rPurchInv."KVSPSAJob No." = '' then
                                        rPurchInv."KVSPSAJob No." := rPurchInv."HISaWF - Project No.";
                                    if rPurchInv."HISCompany Contact No." = '' then
                                        if rContact.Get(rPurchInv."Buy-from Contact No.") then
                                            if rContact.Type = rContact.Type::Person then
                                                rPurchInv."HISCompany Contact No." := rContact."Company No."
                                            else
                                                rPurchInv."HISCompany Contact No." := rContact."No.";
                                    if rPurchInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                        if pAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rPurchInv."HISCompany Contact No.")
                                        else
                                            bCreateAudit := true;
                                        if bCreateAudit then
                                            // Fall ##03
                                            CheckAndInsertToDo(pAuditType,
                                      rPurchInv."HISCompany Contact No.",
                                      rPurchInv."KVSPSAJob No.",
                                      0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                      '',
                                      dDateBegin,
                                      rTempAudit, '');
                                    end;
                                end;
                            until rPurchInv.Next(-1) = 0;
                    end;
                    if pAuditType.Area = pAuditType.Area::Sales then begin
                        // Common Audit Contact Area Sales
                        rSalesInv.Reset;
                        rSalesInv.SetCurrentKey("Document Date");
                        rSalesInv.SetFilter("Document Date", '>=%1', dDateBegin);
                        if rSalesInv.FindLast then
                            repeat
                                if CalculateDocDate(rSalesInv."Document Date", pAuditType, pAuditSeq) >= dDateBegin then begin
                                    rSalesInv.CalcFields(Amount);
                                    //IF AuditSeq."Audit Period" <> AuditSeq."Audit Period"::Always THEN BEGIN
                                    if rContact.Get(rSalesInv."Sell-to Contact No.") then
                                        if rContact.Type = rContact.Type::Person then
                                            rSalesInv."Sell-to Contact No." := rContact."Company No."
                                        else
                                            rSalesInv."Sell-to Contact No." := rContact."No.";

                                    if rSalesInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                        if pAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rSalesInv."Sell-to Contact No.")
                                        else
                                            bCreateAudit := true;
                                        if bCreateAudit then
                                            // Fall ##06
                                            CheckAndInsertToDo(pAuditType,
                                      rSalesInv."Sell-to Contact No.",
                                      rSalesInv."KVSPSAJob No.",
                                      0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                      '',
                                      dDateBegin,
                                      rTempAudit, '');
                                    end;
                                end;
                            until rSalesInv.Next(-1) = 0;
                    end;
                    if pAuditType.Area = pAuditType.Area::Job then begin
                        // Common Audit Contact Area Job
                        rJob.Reset;
                        case pAuditType."Job Date Reference" of
                            pAuditType."Job Date Reference"::"Starting Date":
                                rJob.SetFilter("Starting Date", '>=%1', dDateBegin);
                            pAuditType."Job Date Reference"::"Ending Date":
                                rJob.SetFilter("Ending Date", '>=%1', dDateBegin);
                            pAuditType."Job Date Reference"::"Creation Date":
                                rJob.SetFilter("Creation Date", '>=%1', dDateBegin);
                            pAuditType."Job Date Reference"::"Closing Date":
                                rJob.SetFilter("KVSPSAClosing Date", '>=%1', dDateBegin);
                            else
                                Error('Projekt Datumsreferenz muss angegeben werden in Audit Typ');
                        end;
                        if rJob.FindSet then
                            repeat
                                //IF AuditSeq."Audit Period" <> AuditSeq."Audit Period"::Always THEN BEGIN
                                if rContact.Get(rJob."Sell-to Contact No.") then
                                    if rContact.Type = rContact.Type::Person then
                                        rJob."Sell-to Contact No." := rContact."Company No.";

                                if pAuditType."Profile Questionnaire Code" <> '' then
                                    bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rJob."Sell-to Contact No.")
                                else
                                    bCreateAudit := true;

                                if bCreateAudit then begin
                                    // Fall ##09
                                    CheckAndInsertToDo(pAuditType,
                                                       rJob."Sell-to Contact No.",
                                                       rJob."No.",
                                                       0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                       '',
                                                       dDateBegin,
                                                       rTempAudit, '');
                                end;
                            //END;
                            until rJob.Next = 0;
                    end;
                end;
            pAuditType.Type::Customer:
                // Common Audit Customer
                begin
                    // Check Sales Invoices
                    rSalesInv.Reset;
                    rSalesInv.SetCurrentKey("Document Date");
                    rSalesInv.SetFilter("Document Date", '>=%1', dDateBegin);
                    if rSalesInv.FindLast then
                        repeat
                            if CalculateDocDate(rSalesInv."Document Date", pAuditType, pAuditSeq) >= dDateBegin then begin
                                rSalesInv.CalcFields(Amount);
                                //IF AuditSeq."Audit Period" <> AuditSeq."Audit Period"::Always THEN BEGIN
                                // Fall ##15
                                if rSalesInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                    CheckAndInsertToDo(pAuditType,
                                                       rSalesInv."Sell-to Customer No.",
                                                       rSalesInv."KVSPSAJob No.",
                                                       0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                       '',
                                                       dDateBegin,
                                                       rTempAudit, '');
                                end;
                            end;
                        until rSalesInv.Next(-1) = 0;
                end;
            pAuditType.Type::Job:
                // Common Audit Job
                begin
                    // Check Job
                    rJob.Reset;
                    case pAuditType."Job Date Reference" of
                        pAuditType."Job Date Reference"::"Starting Date":
                            rJob.SetFilter("Starting Date", '>=%1', dDateBegin);
                        pAuditType."Job Date Reference"::"Ending Date":
                            rJob.SetFilter("Ending Date", '>=%1', dDateBegin);
                        pAuditType."Job Date Reference"::"Creation Date":
                            rJob.SetFilter("Creation Date", '>=%1', dDateBegin);
                        pAuditType."Job Date Reference"::"Closing Date":
                            rJob.SetFilter("KVSPSAClosing Date", '>=%1', dDateBegin);
                        else
                            Error('Projekt Datumsreferenz muss angegeben werden in Audit Typ');
                    end;
                    if pAuditType."Job Status" <> pAuditType."Job Status"::"not available" then
                        rJob.SetRange(Status, pAuditType."Job Status");
                    if rJob.FindSet then
                        repeat
                            //IF AuditSeq."Audit Period" <> AuditSeq."Audit Period"::Always THEN BEGIN
                            // Fall ##18
                            CheckAndInsertToDo(pAuditType,
                                               rJob."No.",
                                               rJob."No.",
                                               0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                               '',
                                               dDateBegin,
                                               rTempAudit, '');
                        //END;
                        until rJob.Next = 0;
                end;
            pAuditType.Type::Vendor:
                // Common Audit Vendor
                begin
                    // Check Purchase Invoices
                    rPurchInv.Reset;
                    rPurchInv.SetCurrentKey("Document Date");
                    rPurchInv.SetFilter("Document Date", '>=%1', dDateBegin);
                    if rPurchInv.FindLast then
                        repeat
                            if CalculateDocDate(rPurchInv."Document Date", pAuditType, pAuditSeq) >= dDateBegin then begin
                                rPurchInv.CalcFields(Amount);
                                if rPurchInv."KVSPSAJob No." = '' then
                                    rPurchInv."KVSPSAJob No." := rPurchInv."HISaWF - Project No.";
                                //IF AuditSeq."Audit Period" <> AuditSeq."Audit Period"::Always THEN BEGIN
                                // Fall ##12
                                if rPurchInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                    CheckAndInsertToDo(pAuditType,
                                                       rPurchInv."Buy-from Vendor No.",
                                                       rPurchInv."KVSPSAJob No.",
                                                       0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                       '',
                                                       dDateBegin,
                                                       rTempAudit, '');
                                end;
                            end;
                        until rPurchInv.Next(-1) = 0;
                end;
        end; // CASE

        InsertAuditToDo(rTempAudit, prToDo);
    end;

    local procedure InsertAuditToDo(var prTempAudit: Record "HISAudit Header"; var rToDo: Record "HISAudit To-Do" temporary)
    var
        EntryNo: Integer;
        rJob: Record Job;
        rAuditType: Record "HISAudit Type";
        rAuditSeq: Record "HISAudit Sequence Setup";
    begin
        if rToDo.FindLast then
            EntryNo := rToDo."Entry No." + 1
        else
            EntryNo := 1;
        if prTempAudit.FindSet then
            repeat
                rAuditType.Get(prTempAudit."Audit Type Code");
                //bSeqAvail := GetAuditSequence(rAuditType,prTempAudit."Audit Reference",rAuditSeq);
                rToDo.Reset;
                rToDo.SetRange("Audit Type Code", prTempAudit."Audit Type Code");
                rToDo.SetRange("Audit Type", prTempAudit."Audit Type");
                rToDo.SetRange("Audit Reference", prTempAudit."Audit Reference");
                if rAuditType."Every Document" then begin
                    rToDo.SetRange("Document Type", prTempAudit."Document Type");
                    rToDo.SetRange("Document No.", prTempAudit."Document No.");
                end;
                if rAuditType."Job Audit" then
                    rToDo.SetRange("Job No.", prTempAudit."Job No.");
                if ((rAuditType."Job Audit") and (prTempAudit."Job No." <> '')) or
                   (rAuditType.Type = rAuditType.Type::Job) then begin
                    if rJob.Get(prTempAudit."Job No.") then begin
                        //rToDo.SETRANGE("Job No.",pJobNo);
                        if rAuditType."Job Status" <> rAuditType."Job Status"::"not available" then
                            rToDo.SetRange("Job Status", rJob.Status);
                    end;
                end;
                if prTempAudit.Date <> 0D then
                    rToDo.SetFilter(Date, '>=%1', prTempAudit.Date);

                if rToDo.IsEmpty then begin
                    rToDo.Init;
                    rToDo."Entry No." := EntryNo;
                    rToDo.Validate("Audit Type Code", prTempAudit."Audit Type Code");
                    rToDo.Validate("Audit Type", prTempAudit."Audit Type");
                    rToDo.Validate("Audit Reference", prTempAudit."Audit Reference");
                    //IF prTempAuditSeq."Starting Date" <> 0D THEN
                    //  rToDo.Date := prTempAuditSeq."Starting Date"
                    //ELSE
                    rToDo.Date := WorkDate;
                    rToDo."Date Begin" := prTempAudit.Date;
                    rToDo."Document Type" := prTempAudit."Document Type";
                    rToDo."Document No." := prTempAudit."Document No.";
                    rToDo.Description := CopyStr(StrSubstNo(txtAuditDescription,
                                                        rAuditType.Description,
                                                        Format(rToDo."Audit Type"),
                                                        rToDo."Audit Reference",
                                                        rToDo."Reference Name"), 1, 250);
                    rToDo.Insert(true);
                    if rJob.Get(prTempAudit."Job No.") then begin
                        rToDo.Validate("Job No.", prTempAudit."Job No.");
                        rToDo.Modify;
                    end;

                    EntryNo += 1;
                end;
            until prTempAudit.Next = 0;
        rToDo.Reset;
        prTempAudit.DeleteAll;
    end;
}

