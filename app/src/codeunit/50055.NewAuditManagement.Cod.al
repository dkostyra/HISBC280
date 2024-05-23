codeunit 50055 "HISNew Audit Management"
{
    var
        txtAuditDescription: Label 'Audit %1 for %2 %3 %4';
        txtAuditExpired: Label 'Reference Date for Audit Sequence too old.';


    internal procedure CreateAudit(NewAuditType: Enum HISAuditType; AuditReferenceNo: Code[20]; AuditDocumentType: Enum HISAuditDocumentType; DocumentNo: Code[20]; AuditTypeCode: Code[20]; Date: Date; NewJobNo: Code[20])
    var
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
        AuditType: Record "HISAudit Type";
        Job: Record Job;
        AuditTypes: Page "HISAudit Types";
        AuditTypeSelected: Boolean;
        JobNo: Code[20];
        dDateBegin: Date;
        KVSPSAJobBudgetStatus: Enum KVSPSAJobBudgetStatus;
        NoAuditTypeFoundInFilterErr: Label 'No Audit Type has been found with filter %1.';
        JobStatusNotAllowedErr: Label 'Job Status %1 is not allowed for audit type %2.';
        NoAuditReferenceFoundErr: Label 'No audit reference found for %1.';
    begin
        AuditTypeSelected := false;
        if AuditTypeCode <> '' then begin
            AuditType.Get(AuditTypeCode);
            AuditTypeSelected := true;
        end else begin
            AuditType.SetRange(Type, NewAuditType);
            if AuditDocumentType <> Enum::HISAuditDocumentType::Empty then
                AuditType.SetRange("Document Type", AuditDocumentType)
            else
                AuditType.SetRange("Document Type", Enum::HISAuditDocumentType::Empty);
            AuditType.SetRange(Standard, true);
            if not AuditType.FindFirst() then begin
                AuditType.Reset();
                if NewAuditType = NewAuditType::Customer then begin
                    AuditType.SetFilter(Type, '<>%1', Enum::HISAuditType::Vendor);
                    if NewJobNo = '' then
                        AuditType.SetFilter(Area, '%1|%2', Enum::HISAuditTypeArea::Sales, Enum::HISAuditTypeArea::" ");
                    if DocumentNo = '' then
                        AuditType.SetRange(Area, Enum::HISAuditTypeArea::" ")
                    else begin
                        AuditType.SetRange("Document Type", AuditDocumentType);
                        AuditType."Document No. Filter" := DocumentNo;
                    end;
                end;
                if NewAuditType = NewAuditType::Vendor then begin
                    AuditType.SetFilter(Type, '<>%1', Enum::HISAuditType::Customer);
                    if NewJobNo = '' then
                        AuditType.SetFilter(Area, '%1|%2', Enum::HISAuditTypeArea::Purchase, Enum::HISAuditTypeArea::" ");
                    if DocumentNo = '' then
                        AuditType.SetRange(Area, Enum::HISAuditTypeArea::" ")
                    else begin
                        AuditType.SetRange("Document Type", AuditDocumentType);
                        AuditType."Document No. Filter" := DocumentNo;
                    end;
                end;

                if NewAuditType = Enum::HISAuditType::Contact then begin
                    AuditType.SetRange(Type, Enum::HISAuditType::Contact);
                    if AuditDocumentType <> Enum::HISAuditDocumentType::Empty then begin
                        if AuditDocumentType in [Enum::HISAuditDocumentType::"Posted Purch. Invoice", Enum::HISAuditDocumentType::"Purchase Invoice", Enum::HISAuditDocumentType::"Purchase Rcpt."] then
                            AuditType.SetFilter(Area, '%1|%2', Enum::HISAuditTypeArea::Purchase, Enum::HISAuditTypeArea::" ");
                        if AuditDocumentType in [AuditDocumentType::"Posted Sales Invoice", AuditDocumentType::"Sales Invoice", AuditDocumentType::"Sales Shipment"] then
                            AuditType.SetFilter(Area, '%1|%2', Enum::HISAuditTypeArea::Sales, Enum::HISAuditTypeArea::" ");
                        AuditType."Document No. Filter" := DocumentNo;
                    end;
                    if (NewJobNo <> '') and (AuditDocumentType = Enum::HISAuditDocumentType::Empty) then
                        AuditType.SetFilter(Area, '%1|%2', Enum::HISAuditTypeArea::Job, Enum::HISAuditTypeArea::" ")
                    else
                        if (NewJobNo = '') and (AuditDocumentType = Enum::HISAuditDocumentType::Empty) then
                            AuditType.SetRange(Area, 0);
                end;

                if NewAuditType = Enum::HISAuditType::Job then begin
                    AuditType.SetRange(Type, Enum::HISAuditType::Job);
                    if DocumentNo = '' then begin
                        AuditType.SetFilter(Area, '%1|%2', Enum::HISAuditTypeArea::Job, Enum::HISAuditTypeArea::" ");
                        AuditType."Document No. Filter" := NewJobNo;
                    end else begin
                        AuditType.SetRange("Document Type", AuditDocumentType);
                        AuditType."Document No. Filter" := DocumentNo;
                    end;
                end;

                if AuditType.FindFirst() then
                    if AuditType.Count > 1 then begin
                        AuditTypes.LookupMode(true);
                        AuditTypes.SetTableView(AuditType);
                        if AuditTypes.RunModal() = Action::LookupOK then begin
                            AuditTypes.GetRecord(AuditType);
                            AuditTypeSelected := true;
                        end;
                    end else
                        AuditTypeSelected := true;
            end else
                AuditTypeSelected := true;
        end;
        if not AuditTypeSelected then
            Error(NoAuditTypeFoundInFilterErr, AuditType.GetFilters);
        case AuditType.Type of
            Enum::HISAuditType::Contact:
                begin
                    if NewAuditType = NewAuditType::Customer then
                        AuditReferenceNo := FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Customer, AuditReferenceNo);
                    if NewAuditType = NewAuditType::Vendor then
                        AuditReferenceNo := FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, AuditReferenceNo);
                    if NewAuditType = NewAuditType::Job then
                        AuditReferenceNo := NewJobNo;
                end;
            Enum::HISAuditType::Job:
                begin
                    Job.Get(NewJobNo);
                    JobNo := Job."No.";
                    KVSPSAJobBudgetStatus := Job.Status;
                    if AuditType."Job Status" <> Job.Status then
                        Error(JobStatusNotAllowedErr, job.Status, AuditType.Code);
                    AuditReferenceNo := Job."No.";
                end;
        end;

        if AuditReferenceNo = '' then
            Error(NoAuditReferenceFoundErr, AuditType.Type);

        if GetAuditSequence(AuditType, AuditReferenceNo, AuditSequenceSetup) then
            dDateBegin := CalculateBeginDate(AuditSequenceSetup, 0D)
        else
            dDateBegin := 0D;

        if Date < dDateBegin then begin
            Message(txtAuditExpired);
            exit;
        end;

        if DocumentNo <> '' then
            if not CheckWorkPackageFilter(AuditDocumentType, DocumentNo, AuditType.Code) then
                exit;
        CreateAuditFromDoc(AuditType, AuditReferenceNo, NewJobNo, AuditDocumentType, DocumentNo, dDateBegin);
    end;

    internal procedure CreateAuditFromDoc(AuditType: Record "HISAudit Type"; AuditReferenceNo: Code[20]; JobNo: Code[20]; AuditDocumentType: Enum HISAuditDocumentType; DocumentNo: Code[20]; Date: Date)
    var
        AuditHeader: Record "HISAudit Header";
        TempAuditHeader: Record "HISAudit Header" temporary;
        AuditNo: Integer;
    begin
        AuditNo := CheckAndInsertToDo(AuditType, AuditReferenceNo, JobNo, AuditDocumentType, DocumentNo, Date, TempAuditHeader, '');
        if AuditNo = 0 then
            SaveNewAuditAndShow(TempAuditHeader)
        else
            if GuiAllowed then begin
                Commit();
                AuditHeader.FilterGroup(2);
                AuditHeader.SetRange("No.", AuditNo);
                AuditHeader.FilterGroup(0);
                page.RunModal(Page::"HISAudit Card", AuditHeader);
            end;
    end;

    internal procedure CreateMandatoryAuditToDo(AuditTypeCode: Code[20])
    var
        prTempAuditHeader: Record "HISAudit Header" temporary;
    begin
        CreateMandatoryTempAudit(prTempAuditHeader, AuditTypeCode);
        if prTempAuditHeader.FindSet(false) then
            repeat
                SaveNewAuditAndShow(prTempAuditHeader);
            until prTempAuditHeader.Next() = 0;
    end;

    internal procedure CreateSequence(HISAuditType: Enum HISAuditType)
    var
        AuditType: Record "HISAudit Type";
        NoAuditTypeErr: Label 'No Audit Type found for Type %1.';
    begin
        AuditType.SetRange(Type, HISAuditType);
        if not AuditType.FindFirst() then
            Error(NoAuditTypeErr, HISAuditType);
        Page.RunModal(Page::"HISAudit Types", AuditType);
    end;

    internal procedure CreateTempAudit(var TempAuditHeader: Record "HISAudit Header" temporary; AuditTypeCode: Code[20])
    var
        AuditType: Record "HISAudit Type";

    begin
        TempAuditHeader.DeleteAll();
        // 1. Audit Typen abfragen

        AuditType.Reset();
        if AuditTypeCode <> '' then
            AuditType.SetRange(Code, AuditTypeCode);
        if AuditType.FindSet() then
            repeat
                CreateTempAuditForAuditType(AuditType, TempAuditHeader);
            until AuditType.Next() = 0;
    end;

    local procedure CreateTempAuditForAuditType(AuditType: Record "HISAudit Type"; var TempAuditHeader: Record "HISAudit Header" temporary)
    var
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
        SequenceFound: Boolean;
    begin
        SequenceFound := false;
        AuditSequenceSetup.Reset();
        AuditSequenceSetup.SetCurrentKey("Starting Date");
        AuditSequenceSetup.SetRange("Audit Type", AuditType.Type);
        AuditSequenceSetup.SetRange("Audit Type Code", AuditType.Code);
        AuditSequenceSetup.SetRange("Audit Reference", '');
        if not AuditType."Job Audit" then begin
            AuditSequenceSetup.SetFilter("Starting Date", '<=%1|%2', WorkDate(), 0D);
            AuditSequenceSetup.SetFilter("Ending Date", '>=%1|%2', WorkDate(), 0D);
        end;
        if AuditSequenceSetup.FindLast() then
            // Create for all References
            CreateTempAuditForAuditType(TempAuditHeader, AuditType, AuditSequenceSetup)
        else begin
            AuditSequenceSetup.SetFilter("Audit Reference", '<>%1', '');
            if AuditSequenceSetup.FindSet() then
                repeat
                    // Create with reference
                    CreateTempAuditForAuditType(TempAuditHeader, AuditType, AuditSequenceSetup);
                until AuditSequenceSetup.Next() = 0;
        end;
    end;

    internal procedure GetExistingAudit(AuditType: Record "HISAudit Type"; AuditReferenceNo: Code[20]; Date: Date; JobNo: Code[20]; AuditDocumentType: Enum HISAuditDocumentType; DocumentNo: Code[20]): Integer
    var
        AuditHeader: Record "HISAudit Header";
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
        SequenceAvailable: Boolean;
    begin
        SequenceAvailable := GetAuditSequence(AuditType, AuditReferenceNo, AuditSequenceSetup);
        if SequenceAvailable then
            if AuditSequenceSetup."Audit Period" = Enum::HISAuditPeriods::Always then
                exit(0);
        AuditHeader.Reset();
        AuditHeader.SetRange("Audit Type", AuditType.Type);
        AuditHeader.SetRange("Audit Type Code", AuditType.Code);
        AuditHeader.SetRange("Audit Reference", AuditReferenceNo);
        if not AuditType.IgnoreJobStatus then
            AuditHeader.SetRange("Job Status", AuditType."Job Status");

        if AuditType."Every Document" then
            if not AuditType."Job Audit" then
                if DocumentNo <> '' then begin
                    AuditHeader.SetRange("Document Type", AuditDocumentType);
                    AuditHeader.SetRange("Document No.", DocumentNo);
                end;
        if AuditType."Job Audit" then
            if JobNo <> '' then
                AuditHeader.SetRange("Job No.", JobNo);

        if not AuditType."Job Audit" then
            if Date <> 0D then
                AuditHeader.SetFilter(Date, '>=%1', Date);

        if AuditHeader.FindLast() then
            exit(AuditHeader."No.");
        exit(0);
    end;

    internal procedure GetExistingTempAudit(AuditType: Record "HISAudit Type"; AuditReferenceNo: Code[20]; dDate: Date; JobNo: Code[20]; AuditDocumentType: Enum HISAuditDocumentType; DocumentNo: Code[20]; var TempAuditHeader: Record "HISAudit Header" temporary): Integer
    var
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
        SequenceAvailable: Boolean;
    begin
        SequenceAvailable := GetAuditSequence(AuditType, AuditReferenceNo, AuditSequenceSetup);
        if SequenceAvailable then
            if AuditSequenceSetup."Audit Period" = Enum::HISAuditPeriods::Always then
                exit(0);
        TempAuditHeader.Reset();
        TempAuditHeader.SetRange("Audit Type", AuditType.Type);
        TempAuditHeader.SetRange("Audit Type Code", AuditType.Code);
        TempAuditHeader.SetRange("Audit Reference", AuditReferenceNo);
        if not AuditType.IgnoreJobStatus then
            TempAuditHeader.SetRange("Job Status", AuditType."Job Status");
        if AuditType."Every Document" then
            if not AuditType."Job Audit" then
                if DocumentNo <> '' then begin
                    TempAuditHeader.SetRange("Document Type", AuditDocumentType);
                    TempAuditHeader.SetRange("Document No.", DocumentNo);
                end;
        if AuditType."Job Audit" then
            if JobNo <> '' then
                TempAuditHeader.SetRange("Job No.", JobNo);

        if not AuditType."Job Audit" then
            if dDate <> 0D then
                TempAuditHeader.SetFilter(Date, '>=%1', dDate);

        if TempAuditHeader.FindLast() then
            exit(TempAuditHeader."No.")
        else
            exit(0);
    end;

    internal procedure SaveNewAuditAndShow(NewAuditHeader: Record "HISAudit Header")
    var
        AuditHeader: Record "HISAudit Header";
    begin
        AuditHeader.Init();
        AuditHeader.TransferFields(NewAuditHeader, false);
        AuditHeader.Insert(true);
        AuditHeader.Validate("Audit Type Code");
        AuditHeader.Modify();
        if GuiAllowed then begin
            Commit();
            AuditHeader.FilterGroup(2);
            AuditHeader.SetRange("No.", AuditHeader."No.");
            AuditHeader.FilterGroup(0);
            page.RunModal(Page::"HISAudit Card", AuditHeader)
        end;
    end;

    local procedure CalculateBeginDate(AuditSequenceSetup: Record "HISAudit Sequence Setup"; ParameterDate: Date): Date
    var
        Date: Record Date;
        AuditType: Record "HISAudit Type";
        DateBegin: Date;
    begin
        if ParameterDate = 0D then
            ParameterDate := WorkDate();
        AuditType.Get(AuditSequenceSetup."Audit Type Code");
        case AuditSequenceSetup."Audit Period" of
            Enum::HISAuditPeriods::Year:
                DateBegin := DMY2Date(1, 1, Date2DMY(ParameterDate, 3));
            Enum::HISAuditPeriods::Month:
                DateBegin := DMY2Date(1, Date2DMY(ParameterDate, 2), Date2DMY(ParameterDate, 3));
            Enum::HISAuditPeriods::Week:
                begin
                    Date.SetRange("Period Type", Date."Period Type"::Week);
                    Date.SetFilter("Period Start", '<=%1', ParameterDate);
                    Date.FindLast();
                    DateBegin := Date."Period Start";
                end;
            Enum::HISAuditPeriods::Always:
                DateBegin := AuditSequenceSetup."Starting Date";
            Enum::HISAuditPeriods::Quarter:
                begin
                    Date.SetRange("Period Type", Date."Period Type"::Quarter);
                    Date.SetFilter("Period Start", '<=%1', ParameterDate);
                    Date.FindLast();
                    DateBegin := Date."Period Start";
                end;
            Enum::HISAuditPeriods::Once:
                DateBegin := AuditSequenceSetup."Starting Date";
        end; //CASE

        exit(DateBegin);
    end;

    local procedure CalculateDocDate(pDate: Date; prAuditType: Record "HISAudit Type"; prAuditSeq: Record "HISAudit Sequence Setup"): Date
    var
        EmptyTimeSpan: DateFormula;
    begin
        if prAuditType."Timespan after Job finished" <> EmptyTimeSpan then begin
            if pDate = 0D then
                if not prAuditType."Job Audit" then
                    pDate := WorkDate()
                else
                    exit(pDate);
            exit(CalcDate(prAuditType."Timespan after Job finished", pDate));
        end else
            exit(pDate);
    end;

    local procedure CalculateEndDate(prAuditSeq: Record "HISAudit Sequence Setup"; pDate: Date): Date
    var
        rCalendar: Record Date;
        AuditType: Record "HISAudit Type";
        dDateEnd: Date;
    begin
        if pDate = 0D then
            pDate := WorkDate();
        AuditType.Get(prAuditSeq."Audit Type Code");
        case prAuditSeq."Audit Period" of
            Enum::HISAuditPeriods::Year:

                dDateEnd := DMY2Date(31, 12, Date2DMY(pDate, 3));
            Enum::HISAuditPeriods::Month:

                dDateEnd := DMY2Date(1, Date2DMY(pDate, 2), Date2DMY(pDate, 3));
            Enum::HISAuditPeriods::Week:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Week);
                    rCalendar.SetFilter("Period Start", '<=%1', pDate);
                    rCalendar.FindLast();
                    dDateEnd := rCalendar."Period End";
                end;
            Enum::HISAuditPeriods::Always:

                dDateEnd := prAuditSeq."Ending Date";
            Enum::HISAuditPeriods::Quarter:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Quarter);
                    rCalendar.SetFilter("Period Start", '<=%1', pDate);
                    rCalendar.FindLast();
                    dDateEnd := rCalendar."Period End";
                end;
            Enum::HISAuditPeriods::Once:

                dDateEnd := prAuditSeq."Ending Date";
        end; //CASE
        if dDateEnd = 0D then
            dDateEnd := CalcDate('1M', WorkDate());
        exit(dDateEnd);
    end;

    local procedure CheckAndInsertToDo(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pcJobNo: Code[20]; poDocumentType: Enum HISAuditDocumentType; pcDocumentNo: Code[20];
                                                                                                                                               pDate: Date; var prTempAudit: Record "HISAudit Header"; pcContactNo: Code[20]): Integer
    var


        pDocType: Enum HISAuditDocumentType;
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
        prTempAudit.Reset();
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

    local procedure CheckJobDate(prAuditType: Record "HISAudit Type"; pJobNo: Code[20]; prAuditSeq: Record "HISAudit Sequence Setup"; pDateBegin: Date): Boolean
    var
        rJob: Record Job;
        dJobDate: Date;
    begin
        if prAuditType."Job Date Reference" = Enum::HISAuditJobDateReference::" " then
            exit(true);
        if not rJob.Get(pJobNo) then
            exit(false);

        dJobDate := CalculateDocDate(GetJobDate(rJob, prAuditType), prAuditType, prAuditSeq);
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

    local procedure CheckJobStatus(prAuditType: Record "HISAudit Type"; pJobNo: Code[20]; prAuditSeq: Record "HISAudit Sequence Setup"; pDateBegin: Date): Boolean
    var
        rJob: Record Job;
        bCreateAudit: Boolean;
    begin
        if pJobNo = '' then
            exit(false);
        if not rJob.Get(pJobNo) then
            exit(false);

        bCreateAudit := true;
        if prAuditType."Job Status" <> rJob.Status then
            bCreateAudit := false;
        if prAuditType.IgnoreJobStatus then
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

    local procedure CheckProfileQuest(pQuestCode: Code[20]; pContactNo: Code[20]): Boolean
    var
        rProfileAnswer: Record "Contact Profile Answer";
        rProfileQuest: Record "Profile Questionnaire Line";
        bCreateAudit: Boolean;
    begin
        bCreateAudit := false;
        rProfileQuest.Reset();
        rProfileQuest.SetRange("Profile Questionnaire Code", pQuestCode);
        rProfileQuest.SetRange("HISAudit mandatory", true);
        if rProfileQuest.FindSet() then
            repeat
                rProfileAnswer.Reset();
                rProfileAnswer.SetRange("Contact No.", pContactNo);
                rProfileAnswer.SetRange("Profile Questionnaire Code", rProfileQuest."Profile Questionnaire Code");
                rProfileAnswer.SetRange("Line No.", rProfileQuest."Line No.");
                if rProfileAnswer.FindFirst() then
                    bCreateAudit := true;
            until rProfileQuest.Next() = 0;
        exit(bCreateAudit);
    end;

    local procedure CheckWorkPackageFilter(pDocType: Enum HISAuditDocumentType; pDocNo: Code[20]; pAuditType: Code[20]): Boolean
    var
        lPurchInvHeader: Record "Purch. Inv. Header";
        lPurchHeader: Record "Purchase Header";
        lSalesHeader: Record "Sales Header";
        lSalesInvHeader: Record "Sales Invoice Header";
    begin
        case pDocType of
            pDocType::"Purchase Order":
                begin
                    lPurchHeader.Get(Enum::"Purchase Document Type"::Order, pDocNo);
                    if not CheckWorkPackageFilterPurchHeader(lPurchHeader, pAuditType) then
                        exit(false);
                end;
            pDocType::"Purchase Invoice":
                begin
                    lPurchHeader.Get(Enum::"Purchase Document Type"::Invoice, pDocNo);
                    if not CheckWorkPackageFilterPurchHeader(lPurchHeader, pAuditType) then
                        exit(false);
                end;
            pDocType::Quote:
                begin
                    lPurchHeader.Get(Enum::"Purchase Document Type"::Quote, pDocNo);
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
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        PurchLine: Record "Purchase Line";
        bReturnVal: Boolean;
    begin
        bReturnVal := false;
        WorkPackageFilter.SetRange("Audit Code", pAuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet() then
            exit(true)
        else begin
            pPurchHeader.CalcFields(Amount);
            repeat
                PurchLine.SetRange("Document Type", pPurchHeader."Document Type");
                PurchLine.SetRange("Document No.", pPurchHeader."No.");
                PurchLine.SetFilter(Type, '<>%1', 0);
                PurchLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
                if PurchLine.FindFirst() then
                    if pPurchHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                        bReturnVal := true;
            until WorkPackageFilter.Next() = 0;
        end;
        exit(bReturnVal);
    end;

    local procedure CheckWorkPackageFilterPurchInv(pPurchInvHeader: Record "Purch. Inv. Header"; pAuditType: Code[20]): Boolean
    var
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        PurchInvLine: Record "Purch. Inv. Line";
        bReturnVal: Boolean;
    begin
        bReturnVal := false;
        WorkPackageFilter.SetRange("Audit Code", pAuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet() then
            exit(true)
        else begin
            pPurchInvHeader.CalcFields(Amount);
            repeat
                PurchInvLine.SetRange("Document No.", pPurchInvHeader."No.");
                PurchInvLine.SetFilter(Type, '<>%1', 0);
                PurchInvLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
                if PurchInvLine.FindFirst() then
                    if pPurchInvHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                        bReturnVal := true;
            until WorkPackageFilter.Next() = 0;
        end;
        exit(bReturnVal);
    end;

    local procedure CheckWorkPackageFilterSalesHeader(pSalesHeader: Record "Sales Header"; pAuditType: Code[20]): Boolean
    var
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        SalesLine: Record "Purchase Line";
        bReturnVal: Boolean;
    begin
        bReturnVal := false;
        WorkPackageFilter.SetRange("Audit Code", pAuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet() then
            exit(true)
        else begin
            pSalesHeader.CalcFields(Amount);
            repeat
                SalesLine.SetRange("Document Type", pSalesHeader."Document Type");
                SalesLine.SetRange("Document No.", pSalesHeader."No.");
                SalesLine.SetFilter(Type, '<>%1', 0);
                SalesLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
                if SalesLine.FindFirst() then
                    if pSalesHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                        bReturnVal := true;
            until WorkPackageFilter.Next() = 0;
        end;
        exit(bReturnVal);
    end;

    local procedure CheckWorkPackageFilterSalesInv(pSalesInvHeader: Record "Sales Invoice Header"; pAuditType: Code[20]): Boolean
    var
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        SalesInvLine: Record "Sales Invoice Line";
        bReturnVal: Boolean;
    begin
        bReturnVal := false;
        WorkPackageFilter.SetRange("Audit Code", pAuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet() then
            exit(true)
        else begin
            pSalesInvHeader.CalcFields(Amount);
            repeat
                SalesInvLine.SetRange("Document No.", pSalesInvHeader."No.");
                SalesInvLine.SetFilter(Type, '<>%1', 0);
                SalesInvLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
                if SalesInvLine.FindFirst() then
                    if pSalesInvHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                        bReturnVal := true;
            until WorkPackageFilter.Next() = 0;
        end;
        exit(bReturnVal);
    end;

    local procedure CreateCommonAuditToDo(pAuditType: Record "HISAudit Type"; pAuditSeq: Record "HISAudit Sequence Setup"; var prToDo: Record "HISAudit To-Do" temporary)
    var
        rContact: Record Contact;
        rTempAudit: Record "HISAudit Header" temporary;
        rAuditSeq: Record "HISAudit Sequence Setup";
        rJob: Record Job;
        rPurchInv: Record "Purch. Inv. Header";
        rSalesInv: Record "Sales Invoice Header";
        bCreateAudit: Boolean;
        dDateBegin: Date;
    begin
        // Common Audit
        //----------------------------------------------------------
        dDateBegin := CalculateBeginDate(pAuditSeq, 0D);
        case pAuditType.Type of
            Enum::HISAuditType::Contact:
                // Common Audit Contact
                begin
                    // depends on Area, which Record to be checked

                    if pAuditType.Area = Enum::HISAuditTypeArea::Purchase then begin
                        // Common Audit Contact Area Purchase
                        rPurchInv.Reset();
                        rPurchInv.SetCurrentKey("Document Date");

                        rPurchInv.SetFilter("Document Date", '>=%1', dDateBegin);
                        if rPurchInv.FindLast() then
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
                                        Enum::HISAuditDocumentType::"Posted Purch. Invoice",
                                            rPurchInv."No.",
                                        dDateBegin,
                                        rTempAudit, '');
                                    end;
                                end;
                            until rPurchInv.Next(-1) = 0;
                    end;
                    if pAuditType.Area = Enum::HISAuditTypeArea::Sales then begin
                        // Common Audit Contact Area Sales
                        rSalesInv.Reset();
                        rSalesInv.SetCurrentKey("Document Date");
                        rSalesInv.SetFilter("Document Date", '>=%1', dDateBegin);
                        if rSalesInv.FindLast() then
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
                                        Enum::HISAuditDocumentType::"Posted Sales Invoice",
                                     rSalesInv."No.",
                                        dDateBegin,
                                        rTempAudit, '');
                                    end;
                                end;
                            until rSalesInv.Next(-1) = 0;
                    end;
                    if pAuditType.Area = Enum::HISAuditTypeArea::Job then begin
                        // Common Audit Contact Area Job
                        rJob.Reset();
                        case pAuditType."Job Date Reference" of
                            Enum::HISAuditJobDateReference::"Starting Date":
                                rJob.SetFilter("Starting Date", '>=%1', dDateBegin);
                            Enum::HISAuditJobDateReference::"Ending Date":
                                rJob.SetFilter("Ending Date", '>=%1', dDateBegin);
                            Enum::HISAuditJobDateReference::"Creation Date":
                                rJob.SetFilter("Creation Date", '>=%1', dDateBegin);
                            Enum::HISAuditJobDateReference::"Closing Date":
                                rJob.SetFilter("KVSPSAClosing Date", '>=%1', dDateBegin);
                            else
                                Error('Projekt Datumsreferenz muss angegeben werden in Audit Typ');
                        end;
                        if rJob.FindSet() then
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
                                    Enum::HISAuditDocumentType::Empty,
                                    '',
                                    dDateBegin,
                                    rTempAudit, '');
                            until rJob.Next() = 0;
                    end;
                end;
            Enum::HISAuditType::Customer:
                // Common Audit Customer
                begin
                    // Check Sales Invoices
                    rSalesInv.Reset();
                    rSalesInv.SetCurrentKey("Document Date");
                    rSalesInv.SetFilter("Document Date", '>=%1', dDateBegin);
                    if rSalesInv.FindLast() then
                        repeat
                            if CalculateDocDate(rSalesInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then begin
                                rSalesInv.CalcFields(Amount);
                                if rSalesInv.Amount >= pAuditSeq."Min. Net Amount" then
                                    // Fall ##14
                                    CheckAndInsertToDo(pAuditType,
                                                    rSalesInv."Sell-to Customer No.",
                                                    rSalesInv."KVSPSAJob No.",
                                                    Enum::HISAuditDocumentType::"Posted Sales Invoice",
                                                    rSalesInv."No.",
                                                    dDateBegin,
                                                    rTempAudit, '');
                            end;
                        until rSalesInv.Next(-1) = 0;
                end;
            Enum::HISAuditType::Job:
                // Common Audit Job
                begin
                    // Check Job
                    rJob.Reset();
                    case pAuditType."Job Date Reference" of
                        Enum::HISAuditJobDateReference::"Starting Date":
                            rJob.SetFilter("Starting Date", '>=%1', dDateBegin);
                        Enum::HISAuditJobDateReference::"Ending Date":
                            rJob.SetFilter("Ending Date", '>=%1', dDateBegin);
                        Enum::HISAuditJobDateReference::"Creation Date":
                            rJob.SetFilter("Creation Date", '>=%1', dDateBegin);
                        Enum::HISAuditJobDateReference::"Closing Date":
                            rJob.SetFilter("KVSPSAClosing Date", '>=%1', dDateBegin);
                        else
                            Error('Projekt Datumsreferenz muss angegeben werden in Audit Typ');
                    end;
                    if not pAuditType.IgnoreJobStatus then
                        rJob.SetRange(Status, pAuditType."Job Status");
                    if rJob.FindSet() then
                        repeat
                            // Fall ##17
                            CheckAndInsertToDo(pAuditType,
                                               rJob."No.",
                                               rJob."No.",
                                               Enum::HISAuditDocumentType::Empty,
                                               '',
                                               dDateBegin,
                                               rTempAudit, '');
                        until rJob.Next() = 0;
                end;
            Enum::HISAuditType::Vendor:
                // Common Audit Vendor
                begin
                    // Check Purchase Invoices
                    rPurchInv.Reset();
                    rPurchInv.SetCurrentKey("Document Date");
                    rPurchInv.SetFilter("Document Date", '>=%1', dDateBegin);
                    if rPurchInv.FindLast() then
                        repeat
                            if CalculateDocDate(rPurchInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then begin
                                rPurchInv.CalcFields(Amount);
                                if rPurchInv."KVSPSAJob No." = '' then
                                    rPurchInv."KVSPSAJob No." := rPurchInv."HISaWF - Project No.";
                                if rPurchInv.Amount >= pAuditSeq."Min. Net Amount" then
                                    // Fall ##11
                                    CheckAndInsertToDo(pAuditType,
                                            rPurchInv."Buy-from Vendor No.",
                                            rPurchInv."KVSPSAJob No.",
                                            Enum::HISAuditDocumentType::"Posted Purch. Invoice",
                                            rPurchInv."No.",
                                            dDateBegin,
                                            rTempAudit, '');
                            end;
                        until rPurchInv.Next(-1) = 0;
                end;
        end; // CASE

        InsertAuditToDo(rTempAudit, prToDo);
    end;

    local procedure CreateJobAuditToDo(pAuditType: Record "HISAudit Type"; var prToDo: Record "HISAudit To-Do" temporary)
    var
        rContact: Record Contact;
        rTempAudit: Record "HISAudit Header" temporary;
        rAuditSeq: Record "HISAudit Sequence Setup";
        rJob: Record Job;
        rJobContact: Record "KVSPSAJob Contact";
        rPurchInv: Record "Purch. Inv. Header";
        rSalesInv: Record "Sales Invoice Header";
        bCreateAudit: Boolean;
        dDateBegin: Date;
    begin
        // Job Audit
        // Depends on Job Status, not Sequence Period
        // Sequence can be used for Filtering, Sequence Period has no effect
        // For each Job, only Job Contacts will be listed
        // For Contacs, Profile will be checked
        //--------------------------------------------------------
        // Find Jobs with Job Status
        rJob.Reset();
        if not pAuditType.IgnoreJobStatus then
            rJob.SetRange(Status, pAuditType."Job Status");

        if rJob.FindSet() then
            repeat
                // Find all References from Job
                if pAuditType.Area = Enum::HISAuditTypeArea::Purchase then begin
                    // Job Audit Area Purchase
                    if pAuditType.Type = Enum::HISAuditType::Vendor then begin
                        // Job Audit Area Purchase Vendor
                        // Find all Vendors with Job
                        rPurchInv.Reset();
                        rPurchInv.SetRange("KVSPSAJob No.", rJob."No.");
                        if rPurchInv.FindSet() then
                            repeat
                                // Check, if Audit already exists
                                if GetAuditSequence(pAuditType, rPurchInv."Buy-from Vendor No.", rAuditSeq) then
                                    dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                else
                                    dDateBegin := 0D;
                                if CalculateDocDate(rPurchInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then
                                    // Fall ##13
                                    CheckAndInsertToDo(pAuditType,
                                                      rPurchInv."Buy-from Vendor No.",
                                                      rJob."No.",
                                                      Enum::HISAuditDocumentType::"Posted Purch. Invoice",
                                                      rpurchinv."No.",
                                                      dDateBegin,
                                                      rTempAudit, '');
                            until rPurchInv.Next() = 0;
                    end;
                    if pAuditType.Type = Enum::HISAuditType::Contact then
                        // Job Audit Area Purchase Contact
                        // Find all Contacts with Job in Purchase
                        if pAuditType."Job Contacts" then begin
                            rJobContact.Reset();
                            rJobContact.SetRange("Job No.", rJob."No.");
                            if rJobContact.FindSet() then
                                repeat
                                    bCreateAudit := false;
                                    if rContact.Get(rJobContact."Contact No.") then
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

                                            if bCreateAudit then
                                                // Check, if Audit already exists

                                                if GetJobDate(rJob, pAuditType) <> 0D then
                                                    // Fall ##04.0
                                                    CheckAndInsertToDo(pAuditType,
                                                                      rJobContact."Contact No.",
                                                                      rJob."No.",
                                                                      Enum::HISAuditDocumentType::Empty,
                                                                      '',
                                                                      dDateBegin,
                                                                      rTempAudit, '');
                                        end;
                                until rJobContact.Next() = 0;
                        end else begin
                            rPurchInv.Reset();
                            rPurchInv.SetRange("KVSPSAJob No.", rJob."No.");
                            if rPurchInv.FindSet() then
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

                                        if bCreateAudit then
                                            // Check, if Audit already exists

                                            if GetJobDate(rJob, pAuditType) <> 0D then
                                                // Fall ##04.1
                                                CheckAndInsertToDo(pAuditType,
                                                                  rContact."No.",
                                                                  rJob."No.",
                                                                  Enum::HISAuditDocumentType::Empty,
                                                                  '',
                                                                  dDateBegin,
                                                                  rTempAudit, '');
                                        //END;
                                    end;
                                until rPurchInv.Next() = 0;
                        end;
                end;
                if pAuditType.Area = Enum::HISAuditTypeArea::Sales then begin
                    // Job Audit Area Sales
                    if pAuditType.Type = Enum::HISAuditType::Customer then begin
                        // Job Audit Area Sales Customer
                        // Find all Customer with Job
                        rSalesInv.Reset();
                        rSalesInv.SetRange("KVSPSAJob No.", rJob."No.");
                        if rSalesInv.FindSet() then
                            repeat
                                // Check, if Audit already exists
                                if GetAuditSequence(pAuditType, rSalesInv."Sell-to Customer No.", rAuditSeq) then
                                    dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                else
                                    dDateBegin := 0D;
                                if CalculateDocDate(rSalesInv."Document Date", pAuditType, rAuditSeq) >= dDateBegin then
                                    // Fall ##16
                                    CheckAndInsertToDo(pAuditType,
                                                       rSalesInv."Sell-to Customer No.",
                                                       rJob."No.",
                                                       Enum::HISAuditDocumentType::"Posted Sales Invoice",
                                                       rSalesinv."No.",
                                                       dDateBegin,
                                                       rTempAudit, '');
                            until rPurchInv.Next() = 0;
                    end;
                    if pAuditType.Type = Enum::HISAuditType::Contact then
                        // Job Audit Area Sales Contact
                        // Find all Contacts with Job in Sales
                        // Check Contact Questionaire
                        if pAuditType."Job Contacts" then begin
                            rJobContact.Reset();
                            rJobContact.SetRange("Job No.", rJob."No.");
                            if rJobContact.FindSet() then
                                repeat
                                    bCreateAudit := false;
                                    if rContact.Get(rJobContact."Contact No.") then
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

                                                if GetJobDate(rJob, pAuditType) <> 0D then
                                                    // Fall ##07
                                                    CheckAndInsertToDo(pAuditType,
                                                                    rJobContact."Contact No.",
                                                                    rJob."No.",
                                                                    Enum::HISAuditDocumentType::Empty,
                                                                    '',
                                                                    dDateBegin,
                                                                    rTempAudit, '');
                                            end;
                                        end;
                                until rJobContact.Next() = 0;
                        end else begin
                            rSalesInv.Reset();
                            rSalesInv.SetRange("KVSPSAJob No.", rJob."No.");
                            if rSalesInv.FindSet() then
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

                                            if GetJobDate(rJob, pAuditType) <> 0D then
                                                // Fall ##07
                                                CheckAndInsertToDo(pAuditType,
                                                                rJobContact."Contact No.",
                                                                rJob."No.",
                                                                Enum::HISAuditDocumentType::Empty,
                                                                '',
                                                                dDateBegin,
                                                                rTempAudit, '');
                                        end;
                                    end;
                                until rSalesInv.Next() = 0;
                        end;
                end;
                if pAuditType.Area = Enum::HISAuditTypeArea::Job then begin
                    // Job Audit Job
                    if pAuditType.Type = Enum::HISAuditType::Contact then begin
                        //IF pAuditType."Job Contacts" THEN BEGIN
                        rJobContact.Reset();
                        rJobContact.SetRange("Job No.", rJob."No.");
                        if rJobContact.FindSet() then
                            repeat
                                bCreateAudit := false;
                                if rContact.Get(rJobContact."Contact No.") then begin
                                    if rContact.Type = rContact.Type::Company then
                                        // Check Contact Questionaire
                                        if pAuditType."Profile Questionnaire Code" <> '' then
                                            bCreateAudit := CheckProfileQuest(pAuditType."Profile Questionnaire Code", rJobContact."Contact No.")
                                        else
                                            bCreateAudit := true;
                                    if bCreateAudit then begin
                                        if GetAuditSequence(pAuditType, rJobContact."Contact No.", rAuditSeq) then
                                            dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                                        else
                                            dDateBegin := 0D;

                                        if GetJobDate(rJob, pAuditType) <> 0D then
                                            // Fall ##10
                                            CheckAndInsertToDo(pAuditType,
                                                              rContact."No.",
                                                              rJob."No.",
                                                              Enum::HISAuditDocumentType::Empty,
                                                              '',
                                                              dDateBegin,
                                                              rTempAudit, '');
                                    end;
                                end;
                            until rJobContact.Next() = 0;
                        //END;
                    end;
                    if pAuditType.Type = Enum::HISAuditType::Job then begin
                        if GetAuditSequence(pAuditType, rJobContact."Contact No.", rAuditSeq) then
                            dDateBegin := CalculateBeginDate(rAuditSeq, 0D)
                        else
                            dDateBegin := 0D;
                        if GetJobDate(rJob, pAuditType) <> 0D then
                            // Fall ##19
                            CheckAndInsertToDo(pAuditType,
                                                rJob."No.",
                                                rJob."No.",
                                                Enum::HISAuditDocumentType::Empty,
                                                '',
                                                dDateBegin,
                                                rTempAudit, '');
                    end;
                end;
            until rJob.Next() = 0;

        InsertAuditToDo(rTempAudit, prToDo);
    end;

    local procedure CreateMandatoryTempAudit(var rAudit: Record "HISAudit Header" temporary; AuditTypeCode: Code[20])
    var
        rAuditSeq: Record "HISAudit Sequence Setup";
        rAuditType: Record "HISAudit Type";
        bSeqFound: Boolean;
    begin
        rAudit.DeleteAll();
        // 1. Audit Typen abfragen

        rAuditType.Reset();
        rAuditType.SetRange(Mandatory, true);
        if AuditTypeCode <> '' then
            rAuditType.SetRange(Code, AuditTypeCode);
        if rAuditType.FindSet() then
            repeat
                bSeqFound := false;
                rAuditSeq.Reset();
                rAuditSeq.SetCurrentKey("Starting Date");
                rAuditSeq.SetRange("Audit Type", rAuditType.Type);
                rAuditSeq.SetRange("Audit Type Code", rAuditType.Code);
                rAuditSeq.SetRange("Audit Reference", '');
                rAuditSeq.SetFilter("Starting Date", '<=%1|%2', WorkDate(), 0D);
                rAuditSeq.SetFilter("Ending Date", '>=%1|%2', WorkDate(), 0D);
                if rAuditSeq.FindLast() then
                    // Create for all References
                    CreateTempAuditForAuditType(rAudit, rAuditType, rAuditSeq)
                else begin
                    rAuditSeq.SetFilter("Audit Reference", '<>%1', '');
                    if rAuditSeq.FindSet() then
                        repeat
                            // Create with reference
                            CreateTempAuditForAuditType(rAudit, rAuditType, rAuditSeq);
                        until rAuditSeq.Next() = 0
                    else begin
                        // Create with Dummy Sequence for all References
                        rAuditSeq.SetRange("Audit Reference");
                        rAuditSeq.Init();
                        rAuditSeq."Audit Type" := rAuditType.Type;
                        rAuditSeq."Audit Type Code" := rAuditType.Code;
                        rAuditSeq."Audit Reference" := '';
                        rAuditSeq."Audit Period" := Enum::HISAuditPeriods::Always;
                        CreateTempAuditForAuditType(rAudit, rAuditType, rAuditSeq);
                    end;
                end;
            until rAuditType.Next() = 0;
    end;

    local procedure CreateTempAuditForAuditType(var AuditHeader: Record "HISAudit Header"; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    begin
        case AuditType.Area of
            Enum::HISAuditTypeArea::Purchase:
                FindPurchaseReferences(AuditHeader, AuditType, AuditSequenceSetup);
            Enum::HISAuditTypeArea::Sales:
                FindSalesReferences(AuditHeader, AuditType, AuditSequenceSetup);
            Enum::HISAuditTypeArea::Job:
                FindJobReferences(AuditHeader, AuditType, AuditSequenceSetup);
            else
                FindCommonReferences(AuditHeader, AuditType, AuditSequenceSetup);
        end; // CASE
    end;

    local procedure FindCommonReferences(var TempAuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    var
        Contact: Record Contact;
        Customer: Record Customer;
        Job: Record Job;
        Vendor: Record Vendor;
        CreateAudit: Boolean;
        DateBegin, JobDate : Date;
    begin
        DateBegin := CalculateBeginDate(AuditSequenceSetup, 0D);
        case AuditType.Type of
            Enum::HISAuditType::Contact:
                begin
                    Contact.SetRange(Type, Contact.Type::Company);
                    if AuditSequenceSetup."Audit Reference" <> '' then
                        Contact.SetRange("No.", AuditSequenceSetup."Audit Reference");
                    if Contact.FindSet() then
                        repeat
                            CreateAudit := true;
                            if AuditType."Profile Questionnaire Code" <> '' then
                                CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", Contact."No.")
                            else
                                CreateAudit := true;
                            if DateBegin > WorkDate() then
                                CreateAudit := false;
                            if CreateAudit then
                                CheckAndInsertToDo(AuditType, Contact."No.", '', Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, Contact."No.");
                        until Contact.Next() = 0;
                end;
            Enum::HISAuditType::Customer:
                begin
                    if AuditSequenceSetup."Audit Reference" <> '' then
                        Customer.SetRange("No.", AuditSequenceSetup."Audit Reference");
                    if Customer.FindSet() then
                        repeat
                            CreateAudit := true;

                            if DateBegin > WorkDate() then
                                CreateAudit := false;
                            if DateBegin <> 0D then
                                Customer.SetFilter("Date Filter", '%1..', DateBegin);
                            Customer.CalcFields("Sales (LCY)");
                            if Customer."Sales (LCY)" < AuditSequenceSetup."Min. Net Amount" then
                                CreateAudit := false;

                            if CreateAudit then
                                CheckAndInsertToDo(AuditType, Customer."No.", '', Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Customer, Customer."No."));
                        until Customer.Next() = 0;
                end;
            Enum::HISAuditType::Job:
                begin
                    if AuditSequenceSetup."Audit Reference" <> '' then
                        Job.SetRange("No.", AuditSequenceSetup."Audit Reference");
                    if Job.FindSet() then
                        repeat
                            CreateAudit := true;
                            JobDate := GetJobDate(Job, AuditType);
                            if (JobDate = 0D) or (JobDate < CalculateDocDate(DateBegin, AuditType, AuditSequenceSetup)) then
                                CreateAudit := false;
                            if AuditSequenceSetup."Min. Net Amount" > Job."HISQuote Value (LCY)" then
                                CreateAudit := false;
                            if CreateAudit then
                                CheckAndInsertToDo(AuditType, Job."No.", '', Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, Job."Sell-to Contact No.");
                        until Job.Next() = 0;
                end;
            Enum::HISAuditType::Vendor:
                begin
                    if AuditSequenceSetup."Audit Reference" <> '' then
                        Vendor.SetRange("No.", AuditSequenceSetup."Audit Reference");
                    if Vendor.FindSet() then
                        repeat
                            CreateAudit := true;
                            if DateBegin > WorkDate() then
                                CreateAudit := false;
                            if DateBegin <> 0D then
                                Vendor.SetFilter("Date Filter", '%1..', DateBegin);
                            Vendor.CalcFields("Purchases (LCY)");
                            if Vendor."Purchases (LCY)" < AuditSequenceSetup."Min. Net Amount" then
                                CreateAudit := false;
                            if CreateAudit then
                                CheckAndInsertToDo(AuditType, Vendor."No.", '', Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, Vendor."No."));
                        until Vendor.Next() = 0;
                end;
        end;
    end;

    local procedure FindContactByBusinessRelation(ContactBusinessRelationLinkToTable: Enum "Contact Business Relation Link To Table"; CustomerVendorNo: Code[20]) ContactCode: Code[20]
    var
        Cont: Record Contact;
        ContBusRel: Record "Contact Business Relation";
    begin
        ContactCode := '';
        ContBusRel.Reset();
        ContBusRel.SetRange("Link to Table", ContactBusinessRelationLinkToTable);
        ContBusRel.SetRange("No.", CustomerVendorNo);

        if ContBusRel.FindSet() then
            repeat
                if Cont.Get(ContBusRel."Contact No.") then
                    if Cont.Type = Enum::"Contact Type"::Company then
                        ContactCode := Cont."No.";
            until ContBusRel.Next() = 0;
    end;

    local procedure FindJobReferences(var TempAuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    var
        Contact: Record Contact;
        Job: Record Job;
        KVSPSAJobContact: Record "KVSPSAJob Contact";
        PurchInvHeader: Record "Purch. Inv. Header";
        CreateAudit: Boolean;
        AuditReferenceNo, ContactNo : Code[20];
        DateBegin: Date;
        DateEnd: Date;
        JobDate: Date;
    begin
        DateBegin := CalculateBeginDate(AuditSequenceSetup, 0D);
        DateEnd := CalculateEndDate(AuditSequenceSetup, 0D);
        Job.Reset();
        // Job Audit Job
        if not AuditType.IgnoreJobStatus then
            Job.SetRange(Status, AuditType."Job Status");

        if AuditType."Job No. Filter" <> '' then
            Job.SetFilter("No.", '%1', AuditType."Job No. Filter");

        if AuditSequenceSetup."Audit Reference" <> '' then
            Job.SetRange("No.", AuditSequenceSetup."Audit Reference");

        if Job.FindSet() then
            repeat
                CreateAudit := false;
                JobDate := GetJobDate(Job, AuditType);
                if JobDate <> 0D then begin
                    if (JobDate <> 0D) and (DateBegin < CalculateDocDate(JobDate, AuditType, AuditSequenceSetup)) then
                        CreateAudit := true;
                    if (JobDate <> 0D) and (DateEnd < CalculateDocDate(JobDate, AuditType, AuditSequenceSetup)) then
                        CreateAudit := false;
                end;
                if CreateAudit then
                    case AuditType.Type of
                        Enum::HISAuditType::Contact:
                            begin
                                KVSPSAJobContact.Reset();
                                KVSPSAJobContact.SetRange("Job No.", Job."No.");
                                if KVSPSAJobContact.FindSet() then
                                    repeat
                                        CreateAudit := false;
                                        if Contact.Get(KVSPSAJobContact."Contact No.") then begin
                                            if Contact.Type = Contact.Type::Company then
                                                if AuditType."Profile Questionnaire Code" <> '' then
                                                    CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", Contact."No.")
                                                else
                                                    CreateAudit := true;
                                            if CreateAudit then
                                                AuditReferenceNo := Contact."No.";
                                            ContactNo := Contact."No.";
                                            CheckAndInsertToDo(AuditType, AuditReferenceNo, Job."No.", Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, ContactNo);
                                        end;
                                    until KVSPSAJobContact.Next() = 0;
                            end;
                        Enum::HISAuditType::Customer:
                            begin
                                if Contact.Get(Job."Sell-to Contact No.") then begin
                                    ContactNo := Contact."No.";
                                    if Contact.Type = Contact.Type::Company then
                                        if AuditType."Profile Questionnaire Code" <> '' then
                                            CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", Contact."No.")
                                        else
                                            CreateAudit := true;
                                end;
                                if CreateAudit then
                                    AuditReferenceNo := Job."Sell-to Customer No.";
                                CheckAndInsertToDo(AuditType, AuditReferenceNo, Job."No.", Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, ContactNo);
                            end;
                        Enum::HISAuditType::Vendor:
                            begin
                                PurchInvHeader.SetRange("KVSPSAJob No.", Job."No.");
                                PurchInvHeader.SetFilter("Document Date", '>=%1', AuditSequenceSetup."Starting Date");
                                if PurchInvHeader.FindSet() then
                                    repeat
                                        if Contact.Get(PurchInvHeader."Buy-from Contact No.") then begin
                                            ContactNo := Contact."No.";
                                            if Contact.Type = Contact.Type::Company then
                                                if AuditType."Profile Questionnaire Code" <> '' then
                                                    CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", Contact."No.")
                                                else
                                                    CreateAudit := true;
                                        end;
                                        if CreateAudit then
                                            AuditReferenceNo := PurchInvHeader."Buy-from Vendor No.";
                                        CheckAndInsertToDo(AuditType, AuditReferenceNo, Job."No.", Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, ContactNo);
                                    until PurchInvHeader.Next() = 0;
                            end;
                        Enum::HISAuditType::Job:
                            begin
                                AuditReferenceNo := Job."No.";
                                if Contact.Get(Job."Sell-to Contact No.") then
                                    ContactNo := Contact."No.";
                                CheckAndInsertToDo(AuditType, AuditReferenceNo, Job."No.", Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, ContactNo);
                            end;
                    end;  //CASE
            until Job.Next() = 0;
    end;

    local procedure FindPurchaseReferences(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    begin
        case AuditType."Document Type" of
            Enum::HISAuditDocumentType::"Posted Purch. Invoice":
                FindPurchaseReferencesPostedInv(AuditHeader, AuditType, AuditSequenceSetup);
            Enum::HISAuditDocumentType::"Purchase Rcpt.":
                FindPurchaseReferencesReceipt(AuditHeader, AuditType, AuditSequenceSetup);
            else
                FindPurchaseReferencesPurchHeader(AuditHeader, AuditType, AuditSequenceSetup);
        end;  // CASE
    end;

    local procedure FindPurchaseReferencesPostedInv(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    var
        Contact: Record Contact;
        Job: Record Job;
        PurchInvHeader: Record "Purch. Inv. Header";
        CreateAudit: Boolean;
        AuditReference, ContactNo : Code[20];
        DateBegin: Date;
    begin
        DateBegin := CalculateBeginDate(AuditSequenceSetup, 0D);
        PurchInvHeader.Reset();
        PurchInvHeader.SetCurrentKey("Document Date");

        if AuditType."Purchase Order Type" <> '' then
            PurchInvHeader.SetRange(KVSKBAPurchaseOrderType, AuditType."Purchase Order Type");

        if AuditType."Document No. Filter" <> '' then
            PurchInvHeader.SetFilter("No.", AuditType."Document No. Filter");

        if AuditType."Job Date Reference" <> Enum::HISAuditJobDateReference::" " then
            PurchInvHeader.SetFilter("KVSPSAJob No.", '<>%1', '');
        if AuditType."Job No. Filter" <> '' then
            PurchInvHeader.SetFilter("KVSPSAJob No.", AuditType."Job No. Filter");
        if AuditType."Job Date Reference" = Enum::HISAuditJobDateReference::" " then
            PurchInvHeader.SetFilter("Document Date", GetFilterFromStartEndingDate(AuditSequenceSetup));

        if PurchInvHeader.FindLast() then
            repeat
                AuditReference := '';
                ContactNo := '';
                if PurchInvHeader."KVSPSAJob No." = '' then
                    PurchInvHeader."KVSPSAJob No." := PurchInvHeader."HISaWF - Project No.";
                CreateAudit := true;
                if AuditType."Job Date Reference" = Enum::HISAuditJobDateReference::" " then
                    CreateAudit := PurchInvHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType, AuditSequenceSetup);

                if CreateAudit then begin
                    if Job.Get(PurchInvHeader."KVSPSAJob No.") then begin
                        CreateAudit := CheckJobStatus(AuditType, Job."No.", AuditSequenceSetup, DateBegin);
                        if CreateAudit then
                            if AuditType."Job Audit" then
                                CreateAudit := CheckJobDate(AuditType, Job."No.", AuditSequenceSetup, DateBegin);
                    end;

                    if not Contact.Get(PurchInvHeader."HISCompany Contact No.") then
                        if not Contact.Get(PurchInvHeader."Buy-from Contact No.") then begin
                            if not Contact.Get(FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, PurchInvHeader."Buy-from Vendor No.")) then
                                if AuditType.Type = Enum::HISAuditType::Contact then
                                    CreateAudit := false;
                        end else
                            GetCompanyContact(Contact);
                    ContactNo := Contact."No.";
                    PurchInvHeader."HISCompany Contact No." := Contact."No.";

                    if CreateAudit then
                        if AuditType."Profile Questionnaire Code" <> '' then
                            CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", ContactNo);

                    PurchInvHeader.CalcFields(Amount);
                    if CreateAudit then
                        if PurchInvHeader.Amount < AuditSequenceSetup."Min. Net Amount" then
                            CreateAudit := false;
                    if CreateAudit then
                        CreateAudit := CheckWorkPackageFilterPurchInv(PurchInvHeader, AuditType.Code);

                    if CreateAudit then begin
                        case AuditType.Type of
                            Enum::HISAuditType::Contact:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if Contact."No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;

                                    if CreateAudit then
                                        AuditReference := Contact."No.";
                                end;
                            Enum::HISAuditType::Vendor:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if PurchInvHeader."Buy-from Vendor No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;
                                    if CreateAudit then
                                        AuditReference := PurchInvHeader."Buy-from Vendor No.";
                                end;
                            Enum::HISAuditType::Job:
                                if PurchInvHeader."KVSPSAJob No." <> '' then begin
                                    AuditReference := PurchInvHeader."KVSPSAJob No.";
                                    Job.Get(PurchInvHeader."KVSPSAJob No.");
                                    if not AuditType.IgnoreJobStatus then
                                        if Job.Status <> AuditType."Job Status" then
                                            CreateAudit := false;
                                end else
                                    CreateAudit := false;
                        end;
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType, AuditReference, PurchInvHeader."KVSPSAJob No.", Enum::HISAuditDocumentType::"Posted Purch. Invoice", PurchInvHeader."No.", DateBegin, AuditHeader, ContactNo);
                    end;
                end;
            until PurchInvHeader.Next(-1) = 0;
    end;

    local procedure FindPurchaseReferencesPurchHeader(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    var
        Contact: Record Contact;
        Job: Record Job;
        PurchaseHeader: Record "Purchase Header";
        CreateAudit: Boolean;
        AuditReference, ContactNo : Code[20];
        DateBegin: Date;
    begin
        DateBegin := CalculateBeginDate(AuditSequenceSetup, 0D);
        PurchaseHeader.Reset();
        PurchaseHeader.SetCurrentKey("Document Date");

        case AuditType."Document Type" of
            Enum::HISAuditDocumentType::"Purchase Invoice":
                PurchaseHeader.SetRange("Document Type", Enum::"Purchase Document Type"::Invoice);
            Enum::HISAuditDocumentType::Quote:
                PurchaseHeader.SetRange("Document Type", Enum::"Purchase Document Type"::Quote);
            Enum::HISAuditDocumentType::"Purchase Order":
                PurchaseHeader.SetRange("Document Type", Enum::"Purchase Document Type"::Order);
        end;

        if AuditType."Purchase Order Type" <> '' then
            PurchaseHeader.SetRange(KVSKBAPurchaseOrderType, AuditType."Purchase Order Type");

        if AuditType."Document No. Filter" <> '' then
            PurchaseHeader.SetFilter("No.", AuditType."Document No. Filter");

        if AuditType."Job Date Reference" <> Enum::HISAuditJobDateReference::" " then
            PurchaseHeader.SetFilter("KVSPSAJob No.", '<>%1', '');
        if AuditType."Job No. Filter" <> '' then
            PurchaseHeader.SetFilter("KVSPSAJob No.", AuditType."Job No. Filter");
        if AuditType."Job Date Reference" = Enum::HISAuditJobDateReference::" " then
            PurchaseHeader.SetFilter("Document Date", GetFilterFromStartEndingDate(AuditSequenceSetup));

        if PurchaseHeader.FindLast() then
            repeat
                AuditReference := '';
                ContactNo := '';
                if PurchaseHeader."KVSPSAJob No." = '' then
                    PurchaseHeader."KVSPSAJob No." := PurchaseHeader."HISaWF - Project No.";
                CreateAudit := true;
                if AuditType."Job Date Reference" = Enum::HISAuditJobDateReference::" " then
                    CreateAudit := PurchaseHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType, AuditSequenceSetup);

                if PurchaseHeader."KVSPSAJob No." = '' then
                    PurchaseHeader."KVSPSAJob No." := PurchaseHeader."HISaWF - Project No.";

                if CreateAudit then begin
                    if Job.Get(PurchaseHeader."KVSPSAJob No.") then begin
                        CreateAudit := CheckJobStatus(AuditType, Job."No.", AuditSequenceSetup, DateBegin);
                        if CreateAudit then
                            if AuditType."Job Audit" then
                                CreateAudit := CheckJobDate(AuditType, Job."No.", AuditSequenceSetup, DateBegin);
                    end;

                    if not Contact.Get(PurchaseHeader."HISCompany Contact No.") then
                        if not Contact.Get(PurchaseHeader."Buy-from Contact No.") then begin
                            if not Contact.Get(FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, PurchaseHeader."Buy-from Vendor No.")) then
                                if AuditType.Type = Enum::HISAuditType::Contact then
                                    CreateAudit := false;
                        end else
                            GetCompanyContact(Contact);
                    ContactNo := Contact."No.";
                    PurchaseHeader."HISCompany Contact No." := Contact."No.";

                    if CreateAudit then
                        if AuditType."Profile Questionnaire Code" <> '' then
                            CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", ContactNo);

                    PurchaseHeader.CalcFields(Amount);
                    if CreateAudit then
                        if PurchaseHeader.Amount < AuditSequenceSetup."Min. Net Amount" then
                            CreateAudit := false;

                    if CreateAudit then
                        CreateAudit := CheckWorkPackageFilterPurchHeader(PurchaseHeader, AuditType.Code);

                    if CreateAudit then begin
                        case AuditType.Type of
                            Enum::HISAuditType::Contact:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if Contact."No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;

                                    if CreateAudit then
                                        AuditReference := Contact."No.";
                                end;
                            Enum::HISAuditType::Vendor:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if PurchaseHeader."Buy-from Vendor No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;
                                    if CreateAudit then
                                        AuditReference := PurchaseHeader."Buy-from Vendor No.";
                                end;
                            Enum::HISAuditType::Job:
                                if PurchaseHeader."KVSPSAJob No." <> '' then begin
                                    AuditReference := PurchaseHeader."KVSPSAJob No.";
                                    Job.Get(PurchaseHeader."KVSPSAJob No.");
                                    if not AuditType.IgnoreJobStatus then
                                        if Job.Status <> AuditType."Job Status" then
                                            CreateAudit := false;
                                end else
                                    CreateAudit := false;
                        end;
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType,
                                               AuditReference,
                                               PurchaseHeader."KVSPSAJob No.",
                                               AuditType."Document Type",
                                               PurchaseHeader."No.",
                                               DateBegin,
                                               AuditHeader,
                                               ContactNo);
                    end;
                end;
            until PurchaseHeader.Next(-1) = 0;
    end;

    local procedure FindPurchaseReferencesReceipt(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    var
        Contact: Record Contact;
        Job: Record Job;
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        CreateAudit: Boolean;
        AuditReference, ContactNo : Code[20];
        DateBegin: Date;
    begin
        DateBegin := CalculateBeginDate(AuditSequenceSetup, 0D);
        PurchRcptHeader.Reset();
        PurchRcptHeader.SetCurrentKey("Document Date");

        if AuditType."Purchase Order Type" <> '' then
            PurchRcptHeader.SetRange(KVSKBAPurchaseOrderType, AuditType."Purchase Order Type");

        if AuditType."Document No. Filter" <> '' then
            PurchRcptHeader.SetFilter("No.", AuditType."Document No. Filter");

        if AuditType."Job No. Filter" <> '' then
            PurchRcptHeader.SetFilter("KVSPSAJob No.", '%1', AuditType."Job No. Filter");

        PurchRcptHeader.SetFilter("Document Date", GetFilterFromStartEndingDate(AuditSequenceSetup));

        if PurchRcptHeader.FindLast() then
            repeat
                AuditReference := '';
                ContactNo := '';
                CreateAudit := true;
                if PurchRcptHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType, AuditSequenceSetup) then begin
                    if CreateAudit then
                        if Job.Get(PurchRcptHeader."KVSPSAJob No.") then begin
                            CreateAudit := CheckJobStatus(AuditType, Job."No.", AuditSequenceSetup, DateBegin);
                            if CreateAudit then
                                CreateAudit := CheckJobDate(AuditType, Job."No.", AuditSequenceSetup, DateBegin);
                        end;

                    if Contact.Get(PurchRcptHeader."Buy-from Contact No.") then begin
                        GetCompanyContact(Contact);
                        ContactNo := Contact."No.";
                    end else
                        if not Contact.Get(FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, PurchRcptHeader."Buy-from Vendor No.")) then begin
                            if AuditType.Type = Enum::HISAuditType::Contact then
                                CreateAudit := false;
                        end else
                            ContactNo := Contact."No.";

                    if CreateAudit then
                        if AuditType."Profile Questionnaire Code" <> '' then
                            CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", ContactNo)
                        else
                            CreateAudit := true;

                    if CreateAudit then begin
                        case AuditType.Type of
                            Enum::HISAuditType::Contact:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if Contact."No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;

                                    if CreateAudit then
                                        AuditReference := Contact."No.";
                                end;
                            Enum::HISAuditType::Vendor:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if PurchRcptHeader."Buy-from Vendor No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;
                                    if CreateAudit then
                                        AuditReference := PurchRcptHeader."Buy-from Vendor No.";
                                end;
                            Enum::HISAuditType::Job:
                                if PurchRcptHeader."KVSPSAJob No." <> '' then begin
                                    AuditReference := PurchRcptHeader."KVSPSAJob No.";
                                    Job.Get(PurchRcptHeader."KVSPSAJob No.");
                                    if not AuditType.IgnoreJobStatus then
                                        if Job.Status <> AuditType."Job Status" then
                                            CreateAudit := false;
                                end else
                                    CreateAudit := false;
                        end; // CASE
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType,
                                               AuditReference,
                                               PurchRcptHeader."KVSPSAJob No.",
                                               AuditType."Document Type",
                                               PurchRcptHeader."No.",
                                               DateBegin,
                                               AuditHeader,
                                               ContactNo);
                    end;
                end;
            until PurchRcptHeader.Next(-1) = 0;
    end;

    local procedure FindSalesReferences(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    begin
        case AuditType."Document Type" of
            Enum::HISAuditDocumentType::"Posted Sales Invoice":
                FindSalesReferencesPostedInv(AuditHeader, AuditType, AuditSequenceSetup);
            Enum::HISAuditDocumentType::"Sales Shipment":
                FindSalesReferencesShipment(AuditHeader, AuditType, AuditSequenceSetup);
            else
                FindSalesReferencesSalesHeader(AuditHeader, AuditType, AuditSequenceSetup);
        end;
    end;

    local procedure FindSalesReferencesPostedInv(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    var
        Contact: Record Contact;
        Job: Record Job;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        CreateAudit: Boolean;
        AuditReference, ContactNo : Code[20];
        DateBegin: Date;
    begin
        DateBegin := CalculateBeginDate(AuditSequenceSetup, 0D);
        SalesInvoiceHeader.Reset();
        SalesInvoiceHeader.SetCurrentKey("Document Date");

        if AuditType."Document No. Filter" <> '' then
            SalesInvoiceHeader.SetFilter("No.", AuditType."Document No. Filter");

        if AuditType."Job No. Filter" <> '' then
            SalesInvoiceHeader.SetFilter("KVSPSAJob No.", '%1', AuditType."Job No. Filter");

        SalesInvoiceHeader.SetFilter("Document Date", GetFilterFromStartEndingDate(AuditSequenceSetup));
        if SalesInvoiceHeader.FindLast() then
            repeat
                AuditReference := '';
                ContactNo := '';
                CreateAudit := true;
                if SalesInvoiceHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType, AuditSequenceSetup) then begin

                    if CreateAudit then
                        CheckJob(SalesInvoiceHeader."KVSPSAJob No.", AuditType, AuditSequenceSetup, DateBegin, CreateAudit);

                    if Contact.Get(SalesInvoiceHeader."Sell-to Contact No.") then begin
                        GetCompanyContact(Contact);
                        ContactNo := Contact."No.";
                    end;
                    if SalesInvoiceHeader."Sell-to Contact No." = '' then
                        if not Contact.Get(FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Customer, SalesInvoiceHeader."Sell-to Customer No.")) then
                            CreateAudit := false
                        else
                            ContactNo := Contact."No.";

                    if CreateAudit then
                        if AuditType."Profile Questionnaire Code" <> '' then
                            CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", ContactNo)
                        else
                            CreateAudit := true;

                    SalesInvoiceHeader.CalcFields(Amount);
                    if SalesInvoiceHeader.Amount < AuditSequenceSetup."Min. Net Amount" then
                        CreateAudit := false;
                    if CreateAudit then
                        CreateAudit := CheckWorkPackageFilterSalesInv(SalesInvoiceHeader, AuditType.Code);

                    if CreateAudit then begin
                        case AuditType.Type of
                            Enum::HISAuditType::Contact:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if Contact."No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;

                                    if CreateAudit then
                                        AuditReference := Contact."No.";
                                end;
                            Enum::HISAuditType::Customer:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if SalesInvoiceHeader."Sell-to Customer No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;
                                    if CreateAudit then
                                        AuditReference := SalesInvoiceHeader."Sell-to Customer No.";
                                end;
                            Enum::HISAuditType::Job:
                                if SalesInvoiceHeader."KVSPSAJob No." <> '' then begin
                                    if not Job.Get(SalesInvoiceHeader."KVSPSAJob No.") then
                                        CreateAudit := false
                                    else begin
                                        AuditReference := SalesInvoiceHeader."KVSPSAJob No.";
                                        if not AuditType.IgnoreJobStatus then
                                            if Job.Status <> AuditType."Job Status" then
                                                CreateAudit := false;
                                    end;
                                end else
                                    CreateAudit := false;
                        end;
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType,
                                               AuditReference,
                                               SalesInvoiceHeader."KVSPSAJob No.",
                                               Enum::HISAuditDocumentType::"Posted Sales Invoice",
                                               SalesInvoiceHeader."No.",
                                               DateBegin,
                                               AuditHeader,
                                               ContactNo);
                    end;
                end;
            until SalesInvoiceHeader.Next(-1) = 0;
    end;

    local procedure CheckJob(JobNo: Code[20]; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup"; DateBegin: Date; var CreateAudit: Boolean)
    var
        Job: Record Job;
    begin
        if not Job.Get(JobNo) then
            exit;
        CreateAudit := CheckJobStatus(AuditType, Job."No.", AuditSequenceSetup, DateBegin);
        if CreateAudit then
            CreateAudit := CheckJobDate(AuditType, Job."No.", AuditSequenceSetup, DateBegin);
    end;

    local procedure FindSalesReferencesSalesHeader(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    var
        Contact: Record Contact;
        Job: Record Job;
        SalesHeader: Record "Sales Header";
        CreateAudit: Boolean;
        AuditReference, ContactNo : Code[20];
        DateBegin: Date;
    begin
        DateBegin := CalculateBeginDate(AuditSequenceSetup, 0D);
        SalesHeader.Reset();
        case AuditType."Document Type" of
            Enum::HISAuditDocumentType::"Sales Invoice":
                SalesHeader.SetRange("Document Type", Enum::"Sales Document Type"::Invoice);
            Enum::HISAuditDocumentType::Quote:
                SalesHeader.SetRange("Document Type", Enum::"Sales Document Type"::Quote);
        end;

        if AuditType."Document No. Filter" <> '' then
            SalesHeader.SetFilter("No.", AuditType."Document No. Filter");

        if AuditType."Job No. Filter" <> '' then
            SalesHeader.SetFilter("KVSPSAJob No.", '%1', AuditType."Job No. Filter");

        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Invoice);
        SalesHeader.SetFilter("Document Date", GetFilterFromStartEndingDate(AuditSequenceSetup));

        if SalesHeader.FindLast() then
            repeat
                AuditReference := '';
                ContactNo := '';
                CreateAudit := true;

                if CreateAudit then
                    CheckJob(SalesHeader."KVSPSAJob No.", AuditType, AuditSequenceSetup, DateBegin, CreateAudit);

                if SalesHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType, AuditSequenceSetup) then begin
                    if Contact.Get(SalesHeader."Sell-to Contact No.") then begin
                        GetCompanyContact(Contact);
                        ContactNo := Contact."No.";
                    end;
                    if SalesHeader."Sell-to Contact No." = '' then
                        if not Contact.Get(FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Customer, SalesHeader."Sell-to Customer No.")) then
                            if AuditType.Type = Enum::HISAuditType::Contact then
                                CreateAudit := false;
                    if CreateAudit then
                        if AuditType."Profile Questionnaire Code" <> '' then
                            CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", ContactNo)
                        else
                            CreateAudit := true;
                    SalesHeader.CalcFields(Amount);
                    if SalesHeader.Amount < AuditSequenceSetup."Min. Net Amount" then
                        CreateAudit := false;
                    if CreateAudit then
                        CreateAudit := CheckWorkPackageFilterSalesHeader(SalesHeader, AuditType.Code);

                    if CreateAudit then begin
                        case AuditType.Type of
                            Enum::HISAuditType::Contact:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if Contact."No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;

                                    if CreateAudit then
                                        AuditReference := Contact."No.";
                                end;
                            Enum::HISAuditType::Customer:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if SalesHeader."Sell-to Customer No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;
                                    if CreateAudit then
                                        AuditReference := SalesHeader."Sell-to Customer No.";
                                end;
                            Enum::HISAuditType::Job:
                                if SalesHeader."KVSPSAJob No." <> '' then begin
                                    if not Job.Get(SalesHeader."KVSPSAJob No.") then
                                        CreateAudit := false
                                    else begin
                                        AuditReference := SalesHeader."KVSPSAJob No.";
                                        if not AuditType.IgnoreJobStatus then
                                            if Job.Status <> AuditType."Job Status" then
                                                CreateAudit := false;
                                    end;
                                end else
                                    CreateAudit := false;
                        end;
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType,
                                               AuditReference,
                                               SalesHeader."KVSPSAJob No.",
                                               AuditType."Document Type",
                                               SalesHeader."No.",
                                               DateBegin,
                                               AuditHeader,
                                               ContactNo);
                    end;
                end;
            until SalesHeader.Next(-1) = 0;
    end;

    local procedure FindSalesReferencesShipment(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    var
        Contact: Record Contact;
        Job: Record Job;
        SalesShipmentHeader: Record "Sales Shipment Header";
        CreateAudit: Boolean;
        AuditReference, ContactNo : Code[20];
        DateBegin: Date;
    begin
        DateBegin := CalculateBeginDate(AuditSequenceSetup, 0D);
        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SetCurrentKey("Document Date");

        if AuditType."Document No. Filter" <> '' then
            SalesShipmentHeader.SetFilter("No.", AuditType."Document No. Filter");

        if AuditType."Job No. Filter" <> '' then
            SalesShipmentHeader.SetFilter("KVSPSAJob No.", '%1', AuditType."Job No. Filter");

        SalesShipmentHeader.SetFilter("Document Date", GetFilterFromStartEndingDate(AuditSequenceSetup));

        if SalesShipmentHeader.FindLast() then
            repeat
                AuditReference := '';
                ContactNo := '';
                CreateAudit := true;
                if SalesShipmentHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType, AuditSequenceSetup) then begin

                    if CreateAudit then
                        checkjob(SalesShipmentHeader."KVSPSAJob no.", AuditType, AuditSequenceSetup, DateBegin, CreateAudit);

                    if Contact.Get(SalesShipmentHeader."Sell-to Contact No.") then begin
                        GetCompanyContact(Contact);
                        ContactNo := Contact."No.";
                    end;
                    if SalesShipmentHeader."Sell-to Contact No." = '' then
                        if not Contact.Get(FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Customer, SalesShipmentHeader."Sell-to Customer No.")) then
                            CreateAudit := false
                        else
                            ContactNo := Contact."No.";

                    if CreateAudit then
                        if AuditType."Profile Questionnaire Code" <> '' then
                            CreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", ContactNo)
                        else
                            CreateAudit := true;

                    if CreateAudit then begin
                        case AuditType.Type of
                            Enum::HISAuditType::Contact:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if Contact."No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;

                                    if CreateAudit then
                                        AuditReference := Contact."No.";
                                end;
                            Enum::HISAuditType::Customer:
                                begin
                                    if AuditSequenceSetup."Audit Reference" <> '' then
                                        if SalesShipmentHeader."Sell-to Customer No." <> AuditSequenceSetup."Audit Reference" then
                                            CreateAudit := false;
                                    if CreateAudit then
                                        AuditReference := SalesShipmentHeader."Sell-to Customer No.";
                                end;
                            Enum::HISAuditType::Job:
                                if SalesShipmentHeader."KVSPSAJob No." <> '' then begin
                                    if not Job.Get(SalesShipmentHeader."KVSPSAJob No.") then
                                        CreateAudit := false
                                    else begin
                                        AuditReference := SalesShipmentHeader."KVSPSAJob No.";
                                        if not AuditType.IgnoreJobStatus then
                                            if Job.Status <> AuditType."Job Status" then
                                                CreateAudit := false;
                                    end;
                                end else
                                    CreateAudit := false;
                        end; // CASE
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType,
                                               AuditReference,
                                               SalesShipmentHeader."KVSPSAJob No.",
                                               AuditType."Document Type",
                                               SalesShipmentHeader."No.",
                                               DateBegin,
                                               AuditHeader,
                                               ContactNo);
                    end;
                end;
            until SalesShipmentHeader.Next(-1) = 0;
    end;

    local procedure GetAuditSequence(AuditType: Record "HISAudit Type"; ReferenceNo: Code[20]; var AuditSequenceSetup: Record "HISAudit Sequence Setup"): Boolean
    begin
        AuditSequenceSetup.Reset();
        AuditSequenceSetup.SetRange("Audit Type", AuditType.Type);
        AuditSequenceSetup.SetRange("Audit Type Code", AuditType.Code);
        AuditSequenceSetup.SetRange("Audit Reference", ReferenceNo);
        AuditSequenceSetup.SetFilter("Starting Date", '<=%1|%2', WorkDate(), 0D);
        AuditSequenceSetup.SetFilter("Ending Date", '>=%1|%2', WorkDate(), 0D);
        if not AuditSequenceSetup.FindLast() then begin
            AuditSequenceSetup.SetRange("Audit Reference", '');
            if AuditSequenceSetup.FindLast() then
                exit(true);
        end else
            if AuditType."Every Document" then begin
                AuditSequenceSetup.Init();
                AuditSequenceSetup."Audit Type" := AuditType.Type;
                AuditSequenceSetup."Audit Type Code" := AuditType.Code;
                AuditSequenceSetup."Audit Reference" := ReferenceNo;
                AuditSequenceSetup."Audit Period" := Enum::HISAuditPeriods::Always;
                exit(true);
            end;
        exit(false);
    end;

    local procedure GetCompanyContact(var Contact: Record Contact)
    begin
        if Contact.Type = Enum::"Contact Type"::Person then
            Contact.Get(Contact."Company No.");
    end;

    local procedure GetJobDate(Job: Record Job; AuditType: Record "HISAudit Type"): Date
    var
        MyDate: Date;
    begin
        MyDate := 0D;
        case AuditType."Job Date Reference" of
            Enum::HISAuditJobDateReference::"Creation Date":
                MyDate := Job."Creation Date";
            Enum::HISAuditJobDateReference::"Starting Date":
                MyDate := Job."Starting Date";
            Enum::HISAuditJobDateReference::"Ending Date":
                MyDate := Job."Ending Date";
            Enum::HISAuditJobDateReference::"Closing Date":
                MyDate := Job."KVSPSAClosing Date";
            Enum::HISAuditJobDateReference::"Postings Allowed Until":
                MyDate := Job."HISPostings Allowed Until";
            else
                MyDate := Job."Creation Date";
        end;
        exit(MyDate);
    end;

    local procedure InsertAuditToDo(var AuditHeader: Record "HISAudit Header"; var TempAuditToDo: Record "HISAudit To-Do" temporary)
    var
        AuditType: Record "HISAudit Type";
        Job: Record Job;
        EntryNo: Integer;
    begin
        if TempAuditToDo.FindLast() then
            EntryNo := TempAuditToDo."Entry No." + 1
        else
            EntryNo := 1;
        if AuditHeader.FindSet() then
            repeat
                AuditType.Get(AuditHeader."Audit Type Code");
                TempAuditToDo.Reset();
                TempAuditToDo.SetRange("Audit Type Code", AuditHeader."Audit Type Code");
                TempAuditToDo.SetRange("Audit Type", AuditHeader."Audit Type");
                TempAuditToDo.SetRange("Audit Reference", AuditHeader."Audit Reference");
                if AuditType."Every Document" then begin
                    TempAuditToDo.SetRange("Document Type", AuditHeader."Document Type");
                    TempAuditToDo.SetRange("Document No.", AuditHeader."Document No.");
                end;
                if AuditType."Job Audit" then
                    TempAuditToDo.SetRange("Job No.", AuditHeader."Job No.");
                if ((AuditType."Job Audit") and (AuditHeader."Job No." <> '')) or
                   (AuditType.Type = Enum::HISAuditType::Job) then
                    if Job.Get(AuditHeader."Job No.") then
                        if not AuditType.IgnoreJobStatus then
                            TempAuditToDo.SetRange("Job Status", Job.Status);
                if AuditHeader.Date <> 0D then
                    TempAuditToDo.SetFilter(Date, '>=%1', AuditHeader.Date);

                if TempAuditToDo.IsEmpty then begin
                    TempAuditToDo.Init();
                    TempAuditToDo."Entry No." := EntryNo;
                    TempAuditToDo.Validate("Audit Type Code", AuditHeader."Audit Type Code");
                    TempAuditToDo.Validate("Audit Type", AuditHeader."Audit Type");
                    TempAuditToDo.Validate("Audit Reference", AuditHeader."Audit Reference");
                    TempAuditToDo.Date := WorkDate();
                    TempAuditToDo."Date Begin" := AuditHeader.Date;
                    TempAuditToDo."Document Type" := AuditHeader."Document Type";
                    TempAuditToDo."Document No." := AuditHeader."Document No.";
                    TempAuditToDo.Description :=
                        CopyStr(
                            StrSubstNo(txtAuditDescription, AuditType.Description, Format(TempAuditToDo."Audit Type"), TempAuditToDo."Audit Reference", TempAuditToDo."Reference Name"), 1, maxstrlen(TempAuditToDo.Description));
                    TempAuditToDo.Insert(true);
                    if Job.Get(AuditHeader."Job No.") then begin
                        TempAuditToDo.Validate("Job No.", AuditHeader."Job No.");
                        TempAuditToDo.Modify();
                    end;

                    EntryNo += 1;
                end;
            until AuditHeader.Next() = 0;
        TempAuditToDo.Reset();
        AuditHeader.DeleteAll();
    end;

    local procedure InsertTempAudit(AuditType: Record "HISAudit Type"; AuditReferenceNo: Code[20]; JobNo: Code[20]; AuditDocumentType: Enum HISAuditDocumentType; DocumentNo: Code[20]; Date: Date; var TempAuditHeader: Record "HISAudit Header" temporary)
    var
        Customer: Record Customer;
        TempAuditSequenceSetup: Record "HISAudit Sequence Setup" temporary;
        Job: Record Job;
        Vendor: Record Vendor;
        EntryNo: Integer;
    begin
        if TempAuditHeader.FindLast() then
            EntryNo := TempAuditHeader."No." + 1
        else
            EntryNo := 1;
        TempAuditHeader.Init();
        TempAuditHeader."No." := EntryNo;
        TempAuditHeader.Insert();
        TempAuditHeader.Validate("Audit Type", AuditType.Type);
        TempAuditHeader."Audit Type Code" := AuditType.Code;
        TempAuditHeader.Validate("Audit Reference", AuditReferenceNo);

        case AuditType.Type of
            Enum::HISAuditType::Customer:
                if Customer.Get(AuditReferenceNo) then begin
                    Customer.CalcFields("Sales (LCY)");
                    TempAuditHeader.Amount := Customer."Sales (LCY)";
                    TempAuditHeader."Salesperson/Purchaser Code" := Customer."Salesperson Code";
                end;
            Enum::HISAuditType::Vendor:
                if Vendor.Get(AuditReferenceNo) then begin
                    Vendor.CalcFields("Purchases (LCY)");
                    TempAuditHeader.Amount := Vendor."Purchases (LCY)";
                    TempAuditHeader."Salesperson/Purchaser Code" := Vendor."Purchaser Code";
                end;
        end;
        TempAuditHeader.Validate("Document Type", AuditDocumentType);
        TempAuditHeader.Validate("Document No.", DocumentNo);

        if Job.Get(JobNo) then begin
            TempAuditHeader."Job Status" := Job.Status;
            TempAuditHeader.Validate("Job No.", JobNo);
            TempAuditSequenceSetup.Init();
            if AuditType."Job Audit" then
                TempAuditHeader."Document Date" := GetJobDate(Job, AuditType);
            TempAuditHeader.Amount := Job."HISQuote Value (LCY)";
        end;

        TempAuditHeader."Begin Date" := Date;
        TempAuditHeader.Date := WorkDate();
        TempAuditHeader.Mandatory := AuditType.Mandatory;
        TempAuditHeader."Relevant to Assessment" := AuditType."Relevant to Assessment";
        AuditType.Optional := AuditType.Optional;
        TempAuditHeader.Description := AuditType.Description + ' ' + TempAuditHeader."Reference Name";
        TempAuditHeader.Modify();
    end;

    local procedure GetFilterFromStartEndingDate(var AuditSequenceSetup: Record "HISAudit Sequence Setup") DateFilter: Text
    begin
        if (AuditSequenceSetup."Starting Date" <> 0D) and
            (AuditSequenceSetup."Ending Date" <> 0D)
        then
            exit(StrSubstNo('%1..%2', AuditSequenceSetup."Starting Date", AuditSequenceSetup."Ending Date"))
        else
            if AuditSequenceSetup."Ending Date" <> 0D then
                exit(StrSubstNo('..%1', AuditSequenceSetup."Ending Date"));
        exit(StrSubstNo('%1..', AuditSequenceSetup."Starting Date"))
    end;
}
