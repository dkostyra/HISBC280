// Use NewAuditManagement
// Old Object
/*
codeunit 50054 "HISOld Audit Management"
{

    trigger OnRun()
    begin
    end;

    var
        txtAuditExpired: Label 'Audit Sequence expired.';
        txtNoStdAuditType: Label 'No Standard Audit Type found for Type %1.';
        txtAuditDescription: Label 'Audit %1 for %2 %3 %4';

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

    internal procedure CreateAudit(pAuditType: Option " ",Vendor,Customer,Job,Contact; pAuditReference: Code[20]; pDocumentType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice"; pDocumentNo: Code[20]; pAuditTypeCode: Code[20]; pDate: Date)
    var
        AuditHeader: Record "HISAudit Header";
        AuditType: Record "HISAudit Type";
        AuditCard: Page "HISAudit Card";
        AuditTypes: Page "HISAudit Types";
        AuditSeq: Record "HISAudit Sequence Setup";
        rJob: Record Job;
        JobNo: Code[20];
        JobStatus: Option Planning,Quote,Open,Completed,,,,,Lost;
        dDateBegin: Date;
    begin
        // HIS140.DAKO++
        if pAuditTypeCode <> '' then begin
            AuditType.Get(pAuditTypeCode);
        end else begin
            AuditType.SetRange(Type, pAuditType);
            AuditType.SetRange(Standard, true);
            if not AuditType.FindFirst then begin
                AuditType.SetRange(Standard);
                if not AuditType.FindFirst then
                    Error(txtNoStdAuditType, Format(pAuditType))
                else
                    if AuditType.Count > 1 then begin
                        AuditTypes.LookupMode(true);
                        AuditTypes.SetTableView(AuditType);
                        if AuditTypes.RunModal = ACTION::LookupOK then
                            AuditTypes.GetRecord(AuditType);
                    end;
            end;
        end;

        if GetAuditSequence(AuditType, pAuditReference, AuditSeq) then
            dDateBegin := CalculateBeginDate(AuditSeq)
        else
            dDateBegin := 0D;

        if pDate < dDateBegin then begin
            Message(txtAuditExpired);
            exit;
        end;

        if (pDocumentType = 0) and (pDocumentNo <> '') then
            if rJob.Get(pDocumentNo) then begin
                JobNo := rJob."No.";
                JobStatus := rJob.Status;
            end else begin
                JobNo := '';
                JobStatus := 0;
            end;

        if GetExistingAudit(AuditType,
                            pAuditReference,
                            dDateBegin,
                            JobNo,
                            pDocumentType,
                            pDocumentNo) = 0
        then begin

            AuditHeader.Init;
            AuditHeader.Insert(true);
            AuditHeader.Validate("Audit Type Code", AuditType.Code);
            AuditHeader.Validate("Audit Reference", pAuditReference);
            //IF (pAuditType <> pAuditType::Job) AND (pAuditType <> pAuditType::Contact) THEN BEGIN
            if (pDocumentType <> 0) and (pDocumentNo <> '') then begin
                AuditHeader.Validate("Document Type", pDocumentType);
                AuditHeader.Validate("Document No.", pDocumentNo);
            end;
            AuditHeader."Begin Date" := dDateBegin;
            if (pDocumentType = 0) and (pDocumentNo <> '') then begin
                if rJob.Get(pDocumentNo) then
                    AuditHeader.Validate("Job No.", rJob."No.");
            end;
            AuditHeader.Description := CopyStr(StrSubstNo(txtAuditDescription,
                                                  AuditType.Description,
                                                  Format(AuditHeader."Audit Type"),
                                                  AuditHeader."Audit Reference",
                                                  AuditHeader."Reference Name"), 1, 250);
            AuditHeader.Modify(true);

        end else
            AuditHeader.Get(GetExistingAudit(AuditType,
                                            pAuditReference,
                                            dDateBegin,
                                            JobNo,
                                            pDocumentType,
                                            pDocumentNo));
        if GuiAllowed then begin
            Commit;
            AuditHeader.FilterGroup(2);
            AuditHeader.SetRange("No.", AuditHeader."No.");
            AuditHeader.FilterGroup(0);
            AuditCard.SetRecord(AuditHeader);
            AuditCard.SetTableView(AuditHeader);
            AuditCard.RunModal;
        end;
        // HIS140.DAKO--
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
            dDateBegin := CalculateBeginDate(AuditSeq)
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

    internal procedure CheckMandatoryAuditPurchase(pPurchHeader: Record "Purchase Header")
    var
        AuditHeader: Record "HISAudit Header";
        ErrAuditMandatory: Label 'Please create an Audit for this Document first.';
    begin
        if pPurchHeader."HISAudit mandatory" = false then
            exit;
        if pPurchHeader."Document Type" = pPurchHeader."Document Type"::Invoice then begin
            AuditHeader.SetRange("Document Type", AuditHeader."Document Type"::"Purchase Invoice");
            AuditHeader.SetRange("Document No.", pPurchHeader."No.");
            if AuditHeader.FindFirst then begin
                if AuditHeader.Status = AuditHeader.Status::Released then
                    CreateAudit(1, pPurchHeader."Buy-from Vendor No.", 2, pPurchHeader."No.", '', pPurchHeader."Document Date")
                else begin
                    if pPurchHeader."Job No." = '' then
                        pPurchHeader."Job No." := pPurchHeader."HISaWF - Project No.";
                    AuditHeader.SetResponsible(pPurchHeader."Job No.");
                end;
            end else
                //CreateAudit(1,pPurchHeader."Buy-from Vendor No.",2,pPurchHeader."No.");
                Error(ErrAuditMandatory);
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
        dDocDate: Date;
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
                        rPurchInv.SetRange("Job No.", rJob."No.");
                        if rPurchInv.FindSet then
                            repeat
                                // Check, if Audit already exists
                                if GetAuditSequence(pAuditType, rPurchInv."Buy-from Vendor No.", rAuditSeq) then
                                    dDateBegin := CalculateBeginDate(rAuditSeq)
                                else
                                    dDateBegin := 0D;
                                dDocDate := CalculateDocDate(rPurchInv."Document Date", pAuditType);
                                if dDocDate >= dDateBegin then begin
                                    // Fall ##13
                                    CheckAndInsertToDo(pAuditType,
                                                      rPurchInv."Buy-from Vendor No.",
                                                      rJob."No.",
                                                      5, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                      rPurchInv."No.",
                                                      dDateBegin,
                                                      dDocDate,
                                                      rTempAudit);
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
                                                dDateBegin := CalculateBeginDate(rAuditSeq)
                                            else
                                                dDateBegin := 0D;
                                            // Check Contact Questionaire
                                            if pAuditType."Profile Questionnaire Code" <> '' then
                                                bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rJobContact."Contact No.")
                                            else
                                                bCreateAudit := true;

                                            if bCreateAudit then begin
                                                // Check, if Audit already exists

                                                dDocDate := GetJobDate(rJob, pAuditType);
                                                if dDocDate >= dDateBegin then begin
                                                    // Fall ##04.0
                                                    CheckAndInsertToDo(pAuditType,
                                                                      rJobContact."Contact No.",
                                                                      rJob."No.",
                                                                      0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                                      '',
                                                                      dDateBegin,
                                                                      dDocDate,
                                                                      rTempAudit);
                                                end;
                                            end;
                                        end;
                                    end;
                                until rJobContact.Next = 0;
                        end else begin
                            rPurchInv.Reset;
                            rPurchInv.SetRange("Job No.", rJob."No.");
                            if rPurchInv.FindSet then
                                repeat
                                    bCreateAudit := false;

                                    if rContact.Get(rPurchInv."Buy-from Contact No.") then begin
                                        //IF rContact.Type = rContact.Type::Company THEN BEGIN
                                        GetCompanyContact(rContact);
                                        if GetAuditSequence(pAuditType, rContact."No.", rAuditSeq) then
                                            dDateBegin := CalculateBeginDate(rAuditSeq)
                                        else
                                            dDateBegin := 0D;
                                        // Check Contact Questionaire
                                        if pAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rContact."No.")
                                        else
                                            bCreateAudit := true;

                                        if bCreateAudit then begin
                                            // Check, if Audit already exists

                                            dDocDate := GetJobDate(rJob, pAuditType);
                                            if dDocDate >= dDateBegin then begin
                                                // Fall ##04.1
                                                CheckAndInsertToDo(pAuditType,
                                                                  rContact."No.",
                                                                  rJob."No.",
                                                                  0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                                  '',
                                                                  dDateBegin,
                                                                  dDocDate,
                                                                  rTempAudit);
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
                        rSalesInv.SetRange("Job No.", rJob."No.");
                        if rSalesInv.FindSet then
                            repeat
                                // Check, if Audit already exists
                                if GetAuditSequence(pAuditType, rSalesInv."Sell-to Customer No.", rAuditSeq) then
                                    dDateBegin := CalculateBeginDate(rAuditSeq)
                                else
                                    dDateBegin := 0D;
                                dDocDate := CalculateDocDate(rSalesInv."Document Date", pAuditType);
                                if dDocDate >= dDateBegin then begin
                                    // Fall ##16
                                    CheckAndInsertToDo(pAuditType,
                                                       rSalesInv."Sell-to Customer No.",
                                                       rJob."No.",
                                                       6, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                       rSalesInv."No.",
                                                       dDateBegin,
                                                       dDocDate,
                                                       rTempAudit);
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
                                                    dDateBegin := CalculateBeginDate(rAuditSeq)
                                                else
                                                    dDateBegin := 0D;
                                                dDocDate := GetJobDate(rJob, pAuditType);
                                                if dDocDate >= dDateBegin then begin
                                                    // Fall ##07
                                                    CheckAndInsertToDo(pAuditType,
                                                                    rJobContact."Contact No.",
                                                                    rJob."No.",
                                                                    0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                                    '',
                                                                    dDateBegin,
                                                                    dDocDate,
                                                                    rTempAudit);
                                                end;
                                            end;
                                        end;
                                    end;
                                until rJobContact.Next = 0;
                        end else begin
                            rSalesInv.Reset;
                            rSalesInv.SetRange("Job No.", rJob."No.");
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
                                                dDateBegin := CalculateBeginDate(rAuditSeq)
                                            else
                                                dDateBegin := 0D;
                                            dDocDate := GetJobDate(rJob, pAuditType);
                                            if dDocDate >= dDateBegin then begin
                                                // Fall ##07
                                                CheckAndInsertToDo(pAuditType,
                                                                rJobContact."Contact No.",
                                                                rJob."No.",
                                                                0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                                '',
                                                                dDateBegin,
                                                                dDocDate,
                                                                rTempAudit);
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
                                            dDateBegin := CalculateBeginDate(rAuditSeq)
                                        else
                                            dDateBegin := 0D;
                                        dDocDate := GetJobDate(rJob, pAuditType);
                                        if dDocDate <> 0D then
                                            if dDocDate >= dDateBegin then begin
                                                // Fall ##10
                                                CheckAndInsertToDo(pAuditType,
                                                                  rContact."No.",
                                                                  rJob."No.",
                                                                  0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                                  '',
                                                                  dDateBegin,
                                                                  dDocDate,
                                                                  rTempAudit);
                                            end;
                                    end;
                                end;
                            until rJobContact.Next = 0;
                        //END;
                    end;
                    if pAuditType.Type = pAuditType.Type::Job then begin
                        if GetAuditSequence(pAuditType, rJobContact."Contact No.", rAuditSeq) then
                            dDateBegin := CalculateBeginDate(rAuditSeq)
                        else
                            dDateBegin := 0D;
                        dDocDate := GetJobDate(rJob, pAuditType);
                        if dDocDate >= dDateBegin then begin
                            // Fall ##19
                            CheckAndInsertToDo(pAuditType,
                                                rJob."No.",
                                                rJob."No.",
                                                0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                '',
                                                dDateBegin,
                                                dDocDate,
                                                rTempAudit);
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
        dDateBegin := CalculateBeginDate(pAuditSeq);
        case pAuditType.Type of
            pAuditType.Type::Contact:
                // Common Audit Contact
                begin
                    // depends on Area, which Record to be checked

                    if pAuditType.Area = pAuditType.Area::Purchase then begin
                        // Common Audit Contact Area Purchase
                        rPurchInv.Reset;
                        rPurchInv.SetCurrentKey("Posting Date");

                        rPurchInv.SetFilter("Posting Date", '>=%1', dDateBegin);
                        if rPurchInv.FindLast then
                            repeat
                                if CalculateDocDate(rPurchInv."Posting Date", pAuditType) >= dDateBegin then begin
                                    rPurchInv.CalcFields(Amount);
                                    if rPurchInv."Job No." = '' then
                                        rPurchInv."Job No." := rPurchInv."HISaWF - Project No.";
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
                                        rPurchInv."Job No.",
                                        5, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                        rPurchInv."No.",
                                        dDateBegin,
                                        rPurchInv."Document Date",
                                        rTempAudit);
                                    end;
                                end;
                            until rPurchInv.Next(-1) = 0;
                    end;
                    if pAuditType.Area = pAuditType.Area::Sales then begin
                        // Common Audit Contact Area Sales
                        rSalesInv.Reset;
                        rSalesInv.SetCurrentKey("Posting Date");
                        rSalesInv.SetFilter("Posting Date", '>=%1', dDateBegin);
                        if rSalesInv.FindLast then
                            repeat
                                if CalculateDocDate(rSalesInv."Document Date", pAuditType) >= dDateBegin then begin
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
                                        rSalesInv."Job No.",
                                        6, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                        rSalesInv."No.",
                                        dDateBegin,
                                        rSalesInv."Document Date",
                                        rTempAudit);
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
                                rJob.SetFilter("Closing Date", '>=%1', dDateBegin);
                            pAuditType."Job Date Reference"::"Postings Allowed Until":
                                rJob.SetFilter("Postings Allowed Until", '>=%1', dDateBegin);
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
                                    GetJobDate(rJob, pAuditType),
                                    rTempAudit);
                            until rJob.Next = 0;
                    end;
                end;
            pAuditType.Type::Customer:
                // Common Audit Customer
                begin
                    // Check Sales Invoices
                    rSalesInv.Reset;
                    rSalesInv.SetCurrentKey("Posting Date");
                    rSalesInv.SetFilter("Posting Date", '>=%1', dDateBegin);
                    if rSalesInv.FindLast then
                        repeat
                            if CalculateDocDate(rSalesInv."Document Date", pAuditType) >= dDateBegin then begin
                                rSalesInv.CalcFields(Amount);
                                if rSalesInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                    // Fall ##14
                                    CheckAndInsertToDo(pAuditType,
                                                    rSalesInv."Sell-to Customer No.",
                                                    rSalesInv."Job No.",
                                                    6, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                    rSalesInv."No.",
                                                    dDateBegin,
                                                    rSalesInv."Document Date",
                                                    rTempAudit);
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
                            rJob.SetFilter("Closing Date", '>=%1', dDateBegin);
                        pAuditType."Job Date Reference"::"Postings Allowed Until":
                            rJob.SetFilter("Postings Allowed Until", '>=%1', dDateBegin);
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
                                               GetJobDate(rJob, pAuditType),
                                               rTempAudit);
                        until rJob.Next = 0;
                end;
            pAuditType.Type::Vendor:
                // Common Audit Vendor
                begin
                    // Check Purchase Invoices
                    rPurchInv.Reset;
                    rPurchInv.SetCurrentKey("Posting Date");
                    rPurchInv.SetFilter("Posting Date", '>=%1', dDateBegin);
                    if rPurchInv.FindLast then
                        repeat
                            if CalculateDocDate(rPurchInv."Document Date", pAuditType) >= dDateBegin then begin
                                rPurchInv.CalcFields(Amount);
                                if rPurchInv."Job No." = '' then
                                    rPurchInv."Job No." := rPurchInv."HISaWF - Project No.";
                                if rPurchInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                    // Fall ##11
                                    CheckAndInsertToDo(pAuditType,
                                            rPurchInv."Buy-from Vendor No.",
                                            rPurchInv."Job No.",
                                            5, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                            rPurchInv."No.",
                                            dDateBegin,
                                            rPurchInv."Document Date",
                                            rTempAudit);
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
        dDateBegin := CalculateBeginDate(pAuditSeq);
        case pAuditType.Type of
            pAuditType.Type::Contact:
                // Common Audit Contact
                begin
                    // depends on Area, which Record to be checked

                    if pAuditType.Area = pAuditType.Area::Purchase then begin
                        // Common Audit Contact Area Purchase
                        rPurchInv.Reset;
                        rPurchInv.SetCurrentKey("Posting Date");

                        rPurchInv.SetFilter("Posting Date", '>=%1', dDateBegin);
                        if rPurchInv.FindLast then
                            repeat
                                if CalculateDocDate(rPurchInv."Document Date", pAuditType) >= dDateBegin then begin
                                    rPurchInv.CalcFields(Amount);
                                    if rPurchInv."Job No." = '' then
                                        rPurchInv."Job No." := rPurchInv."HISaWF - Project No.";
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
                                      rPurchInv."Job No.",
                                      0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                      '',
                                      dDateBegin,
                                      rPurchInv."Document Date",
                                      rTempAudit);
                                    end;
                                end;
                            until rPurchInv.Next(-1) = 0;
                    end;
                    if pAuditType.Area = pAuditType.Area::Sales then begin
                        // Common Audit Contact Area Sales
                        rSalesInv.Reset;
                        rSalesInv.SetCurrentKey("Posting Date");
                        rSalesInv.SetFilter("Posting Date", '>=%1', dDateBegin);
                        if rSalesInv.FindLast then
                            repeat
                                if CalculateDocDate(rSalesInv."Document Date", pAuditType) >= dDateBegin then begin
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
                                      rSalesInv."Job No.",
                                      0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                      '',
                                      dDateBegin,
                                      rSalesInv."Document Date",
                                      rTempAudit);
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
                                rJob.SetFilter("Closing Date", '>=%1', dDateBegin);
                            pAuditType."Job Date Reference"::"Postings Allowed Until":
                                rJob.SetFilter("Postings Allowed Until", '>=%1', dDateBegin);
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
                                                       GetJobDate(rJob, pAuditType),
                                                       rTempAudit);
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
                    rSalesInv.SetCurrentKey("Posting Date");
                    rSalesInv.SetFilter("Posting Date", '>=%1', dDateBegin);
                    if rSalesInv.FindLast then
                        repeat
                            if CalculateDocDate(rSalesInv."Document Date", pAuditType) >= dDateBegin then begin
                                rSalesInv.CalcFields(Amount);
                                //IF AuditSeq."Audit Period" <> AuditSeq."Audit Period"::Always THEN BEGIN
                                // Fall ##15
                                if rSalesInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                    CheckAndInsertToDo(pAuditType,
                                                       rSalesInv."Sell-to Customer No.",
                                                       rSalesInv."Job No.",
                                                       0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                       '',
                                                       dDateBegin,
                                                       rSalesInv."Document Date",
                                                       rTempAudit);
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
                            rJob.SetFilter("Closing Date", '>=%1', dDateBegin);
                        pAuditType."Job Date Reference"::"Postings Allowed Until":
                            rJob.SetFilter("Postings Allowed Until", '>=%1', dDateBegin);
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
                                               GetJobDate(rJob, pAuditType),
                                               rTempAudit);
                        //END;
                        until rJob.Next = 0;
                end;
            pAuditType.Type::Vendor:
                // Common Audit Vendor
                begin
                    // Check Purchase Invoices
                    rPurchInv.Reset;
                    rPurchInv.SetCurrentKey("Posting Date");
                    rPurchInv.SetFilter("Posting Date", '>=%1', dDateBegin);
                    if rPurchInv.FindLast then
                        repeat
                            if CalculateDocDate(rSalesInv."Document Date", pAuditType) >= dDateBegin then begin
                                rPurchInv.CalcFields(Amount);
                                if rPurchInv."Job No." = '' then
                                    rPurchInv."Job No." := rPurchInv."HISaWF - Project No.";
                                //IF AuditSeq."Audit Period" <> AuditSeq."Audit Period"::Always THEN BEGIN
                                // Fall ##12
                                if rPurchInv.Amount >= pAuditSeq."Min. Net Amount" then begin
                                    CheckAndInsertToDo(pAuditType,
                                                       rPurchInv."Buy-from Vendor No.",
                                                       rPurchInv."Job No.",
                                                       0, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                                                       '',
                                                       dDateBegin,
                                                       rPurchInv."Document Date",
                                                       rTempAudit);
                                end;
                            end;
                        until rPurchInv.Next(-1) = 0;
                end;
        end; // CASE

        InsertAuditToDo(rTempAudit, prToDo);
    end;

    local procedure CheckAndInsertToDo(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pcJobNo: Code[20]; poDocumentType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice"; pcDocumentNo: Code[20]; pDate: Date; pDocDate: Date; var prTempAudit: Record "HISAudit Header")
    var
        ExDocNo: Integer;
    begin
        if prAuditType."Every Document" then
            ExDocNo := GetExistingAudit(prAuditType,
                                  pcAuditReference,
                                  pDate,
                                  pcJobNo,
                                  poDocumentType,
                                  pcDocumentNo)
        else
            ExDocNo := GetExistingAudit(prAuditType,
                                  pcAuditReference,
                                  pDate,
                                  pcJobNo,
                                  0,
                                  '');
        if ExDocNo = 0 then
            InsertTempAudit(prAuditType,
                            pcAuditReference,
                            pcJobNo,
                            poDocumentType, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                            pcDocumentNo,
                            pDate,
                            pDocDate,
                            prTempAudit);
    end;

    local procedure InsertTempAudit(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pcJobNo: Code[20]; poDocumentType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice"; pcDocumentNo: Code[20]; pDate: Date; pDocDate: Date; var prTempAudit: Record "HISAudit Header" temporary)
    var
        rCont: Record Contact;
        rContBusRel: Record "Contact Business Relation";
        EntryNo: Integer;
    begin
        if prTempAudit.FindLast then
            EntryNo := prTempAudit."No." + 1
        else
            EntryNo := 1;
        prTempAudit.Init;
        prTempAudit."No." := EntryNo;
        prTempAudit."Audit Type" := prAuditType.Type;
        if prAuditType.Type = prAuditType.Type::Contact then
            if rCont.Get(pcAuditReference) then
                if rCont.Type = rCont.Type::Person then
                    pcAuditReference := rCont."Company No.";
        prTempAudit."Audit Type Code" := prAuditType.Code;
        prTempAudit."Audit Reference" := pcAuditReference;
        prTempAudit."Job No." := pcJobNo;
        prTempAudit."Document Type" := poDocumentType;
        prTempAudit."Document No." := pcDocumentNo;
        prTempAudit.Date := pDate;
        prTempAudit."Document Date" := pDocDate;
        if prTempAudit.Insert then;
    end;

    local procedure InsertAuditToDo(var prTempAudit: Record "HISAudit Header"; var rToDo: Record "HISAudit To-Do" temporary)
    var
        EntryNo: Integer;
        txtAuditDescription: Label 'Audit %1 for %2 %3 %4';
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
                    rToDo.SetRange("Job No.", prTempAudit."Job No.");
                end;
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

    local procedure CalculateBeginDate(prAuditSeq: Record "HISAudit Sequence Setup"): Date
    var
        dDateBegin: Date;
        rCalendar: Record Date;
        AuditType: Record "HISAudit Type";
        EmptyDateFormula: DateFormula;
    begin
        if prAuditSeq."Starting Date" <> 0D then
            if (prAuditSeq."Starting Date" > WorkDate) then begin
                dDateBegin := DMY2Date(1, 1, 2099);
                exit(dDateBegin);
            end;
        if prAuditSeq."Ending Date" <> 0D then
            if prAuditSeq."Ending Date" < WorkDate then begin
                dDateBegin := DMY2Date(1, 1, 2099);
                exit(dDateBegin);
            end;
        AuditType.Get(prAuditSeq."Audit Type Code");
        case prAuditSeq."Audit Period" of
            prAuditSeq."Audit Period"::Year:
                begin
                    dDateBegin := DMY2Date(1, 1, Date2DMY(WorkDate, 3));
                end;
            prAuditSeq."Audit Period"::Month:
                begin
                    dDateBegin := DMY2Date(1, Date2DMY(WorkDate, 2), Date2DMY(WorkDate, 3));
                end;
            prAuditSeq."Audit Period"::Week:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Week);
                    rCalendar.SetFilter("Period Start", '<=%1', WorkDate);
                    rCalendar.FindLast;
                    dDateBegin := rCalendar."Period Start";
                end;
            prAuditSeq."Audit Period"::Always:
                begin
                    dDateBegin := 0D;
                end;
            prAuditSeq."Audit Period"::Quarter:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Quarter);
                    rCalendar.SetFilter("Period Start", '<=%1', WorkDate);
                    rCalendar.FindLast;
                    dDateBegin := rCalendar."Period Start";
                end;
            prAuditSeq."Audit Period"::Once:
                begin
                    dDateBegin := 0D;
                end;
        end; //CASE
        AuditType.Get(prAuditSeq."Audit Type Code");

        exit(dDateBegin);
    end;

    local procedure CalculateDocDate(pDate: Date; prAuditType: Record "Audit Type"): Date
    var
        EmptyTimeSpan: DateFormula;
    begin
        if prAuditType."Timespan after Job finished" <> EmptyTimeSpan then begin
            if pDate = 0D then
                pDate := WorkDate;
            exit(CalcDate(prAuditType."Timespan after Job finished", pDate))
        end else
            exit(pDate);
    end;

    internal procedure GetExistingAudit(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pdDate: Date; pJobNo: Code[20]; pDocType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice"; pDocNo: Code[20]): Integer
    var
        rAudit: Record "HISAudit Header";
        rJob: Record Job;
        rAuditSeq: Record "HISAudit Sequence Setup";
        bSeqAvail: Boolean;
    begin
        bSeqAvail := GetAuditSequence(prAuditType, pcAuditReference, rAuditSeq);
        rAudit.Reset;
        rAudit.SetRange("Audit Type", prAuditType.Type);
        rAudit.SetRange("Audit Type Code", prAuditType.Code);
        rAudit.SetRange("Audit Reference", pcAuditReference);
        if prAuditType."Every Document" then begin
            rAudit.SetRange("Document Type", pDocType);
            rAudit.SetRange("Document No.", pDocNo);
            rAudit.SetRange("Job No.", pJobNo);
        end;
        if ((prAuditType."Job Audit") and (pJobNo <> '')) or
           (prAuditType.Type = prAuditType.Type::Job) then begin
            if rJob.Get(pJobNo) then begin
                //rAudit.SETRANGE("Job No.",pJobNo);
                if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
                    rAudit.SetRange("Job Status", rJob.Status);
            end;
        end;
        if pdDate <> 0D then
            rAudit.SetFilter("Begin Date", '>=%1', pdDate);

        if rAudit.FindLast then begin
            if GetExistingTempAudit(prAuditType, pcAuditReference, pdDate, pJobNo, pDocType, pDocNo) = 0 then
                exit(rAudit."No.")
            else
                exit(0);
        end else
            exit(0);
    end;

    internal procedure GetExistingTempAudit(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pdDate: Date; pJobNo: Code[20]; pDocType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice"; pDocNo: Code[20]): Integer
    var
        rAudit: Record "HISAudit Header";
        rJob: Record Job;
        rAuditSeq: Record "HISAudit Sequence Setup";
        bSeqAvail: Boolean;
    begin
        bSeqAvail := GetAuditSequence(prAuditType, pcAuditReference, rAuditSeq);
        rAudit.Reset;
        rAudit.SetRange("Audit Type", prAuditType.Type);
        rAudit.SetRange("Audit Type Code", prAuditType.Code);
        rAudit.SetRange("Audit Reference", pcAuditReference);
        if prAuditType."Every Document" then begin
            rAudit.SetRange("Document Type", pDocType);
            rAudit.SetRange("Document No.", pDocNo);
            rAudit.SetRange("Job No.", pJobNo);
        end;
        if ((prAuditType."Job Audit") and (pJobNo <> '')) or
           (prAuditType.Type = prAuditType.Type::Job) then begin
            if rJob.Get(pJobNo) then begin
                //rAudit.SETRANGE("Job No.",pJobNo);
                if prAuditType."Job Status" <> prAuditType."Job Status"::"not available" then
                    rAudit.SetRange("Job Status", rJob.Status);
            end;
        end;
        if pdDate <> 0D then
            rAudit.SetFilter("Begin Date", '>=%1', pdDate);

        if rAudit.FindLast then
            exit(rAudit."No.")
        else
            exit(0);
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
        rProfileQuest.SetRange("Audit mandatory", true);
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
        if prAuditType."Every Document" then
            exit(false);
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
            exit(true);
        exit(false);
    end;

    local procedure GetJobDate(prJob: Record Job; prAuditType: Record "Audit Type"): Date
    begin
        with prAuditType do begin
            case "Job Date Reference" of
                "Job Date Reference"::"Creation Date":
                    exit(CalculateDocDate(prJob."Creation Date", prAuditType));
                "Job Date Reference"::"Starting Date":
                    exit(CalculateDocDate(prJob."Starting Date", prAuditType));
                "Job Date Reference"::"Ending Date":
                    exit(CalculateDocDate(prJob."Ending Date", prAuditType));
                "Job Date Reference"::"Closing Date":
                    exit(CalculateDocDate(prJob."Closing Date", prAuditType));
                "Job Date Reference"::"Postings Allowed Until":
                    exit(CalculateDocDate(prJob."Postings Allowed Until", prAuditType));
                else
                    exit(0D);
            end;//CASE
        end;
    end;

    local procedure GetCompanyContact(var prContact: Record Contact)
    begin
        if prContact.Type = prContact.Type::Person then
            prContact.Get(prContact."Company No.");
    end;

    local procedure CreateMandatoryAuditToDo(prTempAuditHeader: Record "HISAudit Header" temporary)
    var
        AuditToDo: Record "HISAudit To-Do";
        EntryNo: Integer;
    begin
        with AuditToDo do begin
            if FindLast then
                EntryNo := "Entry No." + 1
            else
                EntryNo := 1;

            Init;
            "Entry No." := EntryNo;
            Insert;
        end;
    end;
}

*/