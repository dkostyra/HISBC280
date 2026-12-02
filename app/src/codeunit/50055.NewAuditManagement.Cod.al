codeunit 50055 "HISNew Audit Management"
{
    var

        AuditExpiredTxt: Label 'Reference Date for Audit Sequence too old.';

    internal procedure CreateAuditFct(NewAuditType: Enum HISAuditType; AuditReferenceNo: Code[20]; AuditDocumentType: Enum HISAuditDocumentType; DocumentNo: Code[20]; AuditTypeCode: Code[20]; Date: Date; NewJobNo: Code[20])
    var
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
        AuditType: Record "HISAudit Type";
        Job: Record Job;
        AuditTypes: Page "HISAudit Types";
        AuditTypeSelected: Boolean;
        dDateBegin: Date;
        KVSPSAJobBudgetStatus: Enum KVSPSAJobBudgetStatus;
        JobStatusNotAllowedErr: Label 'Job Status %1 is not allowed for audit type %2.';
        NoAuditReferenceFoundErr: Label 'No audit reference found for %1.';
        NoAuditTypeFoundInFilterErr: Label 'No Audit Type has been found with filter %1.';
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
                if NewAuditType = Enum::HISAuditType::Customer then begin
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
                if NewAuditType = Enum::HISAuditType::Vendor then begin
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
                    if NewAuditType = Enum::HISAuditType::Customer then
                        AuditReferenceNo := FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Customer, AuditReferenceNo);
                    if NewAuditType = Enum::HISAuditType::Vendor then
                        AuditReferenceNo := FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, AuditReferenceNo);
                    if NewAuditType = Enum::HISAuditType::Job then
                        AuditReferenceNo := NewJobNo;
                end;
            Enum::HISAuditType::Job:
                begin
                    Job.Get(NewJobNo);
                    KVSPSAJobBudgetStatus := Job.Status;
                    if AuditType."Job Status" <> enum::HISAuditJobStatus::NotAvail then
                        if AuditType."Job Status" = AuditType."Job Status"::Lost then
                            Job.TestField(HISLost, true)
                        else
                            if AuditType."Job Status" <> Job.Status then
                                Error(JobStatusNotAllowedErr, Job.Status, AuditType.Code);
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
            Message(AuditExpiredTxt);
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
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
        TempAuditHeader: Record "HISAudit Header" temporary;
        AuditNo: Integer;
    begin
        GetAuditSequence(AuditType, AuditReferenceNo, AuditSequenceSetup);
        AuditNo := CheckAndInsertToDo(AuditType, AuditReferenceNo, JobNo, AuditDocumentType, DocumentNo, Date, TempAuditHeader, '', AuditSequenceSetup);
        if AuditNo = 0 then
            SaveNewAuditAndShow(TempAuditHeader)
        else
            if GuiAllowed then begin
                Commit();
                AuditHeader.FilterGroup(2);
                AuditHeader.SetRange("No.", AuditNo);
                AuditHeader.FilterGroup(0);
                Page.RunModal(Page::"HISAudit Card", AuditHeader);
            end;
    end;

    internal procedure CreateMandatoryAuditToDo(AuditTypeCode: Code[20])
    var
        TempAuditHeaderPar: Record "HISAudit Header" temporary;
    begin
        CreateMandatoryTempAudit(TempAuditHeaderPar, AuditTypeCode);
        if TempAuditHeaderPar.FindSet(false) then
            repeat
                SaveNewAuditAndShow(TempAuditHeaderPar);
            until TempAuditHeaderPar.Next() = 0;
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

    internal procedure GetExistingAudit(AuditType: Record "HISAudit Type"; AuditReferenceNo: Code[20]; dDate: Date; JobNo: Code[20]; AuditDocumentType: Enum HISAuditDocumentType; DocumentNo: Code[20]; var AuditHeader: Record "HISAudit Header" temporary; AuditSequenceSetup: Record "HISAudit Sequence Setup"): Integer
    var
        SequenceAvailable: Boolean;
    begin
        SequenceAvailable := AuditSequenceSetup."Audit Type Code" <> '';
        if SequenceAvailable then
            if AuditSequenceSetup."Audit Period" = Enum::HISAuditPeriod::Always then
                exit(0);
        AuditHeader.Reset();
        AuditHeader.SetRange("Audit Type", AuditType.Type);
        AuditHeader.SetRange("Audit Type Code", AuditType.Code);
        AuditHeader.SetRange("Audit Reference", AuditReferenceNo);
        if AuditType."By Responsibility Center" then
            if SequenceAvailable then
                if AuditSequenceSetup."Responsibility Center" <> '' then
                    AuditHeader.SetRange("Responsibility Center", AuditSequenceSetup."Responsibility Center");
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
            if dDate <> 0D then
                AuditHeader.SetFilter(Date, '>=%1', dDate);

        if AuditHeader.FindLast() then
            exit(AuditHeader."No.")
        else
            exit(0);
    end;

    internal procedure SaveNewAuditAndShow(NewAuditHeader: Record "HISAudit Header")
    var
        AuditHeader: Record "HISAudit Header";
        ConfirmLabel: Label 'Do you want to see the List of created Audits?';
    begin
        AuditHeader.Init();
        AuditHeader.TransferFields(NewAuditHeader, false);
        AuditHeader.Insert(true);
        AuditHeader.Validate("Audit Type Code");
        AuditHeader.Modify();
        if GuiAllowed then begin
            Commit();
            if Confirm(ConfirmLabel, false) then begin

                AuditHeader.FilterGroup(2);
                AuditHeader.SetRange("No.", AuditHeader."No.");
                AuditHeader.FilterGroup(0);
                Page.RunModal(Page::"HISAudit List", AuditHeader)
            end;
        end;
    end;

    local procedure CalculateBeginDate(AuditSequenceSetup: Record "HISAudit Sequence Setup"; ParameterDate: Date): Date
    var
        Date: Record Date;
        AuditType: Record "HISAudit Type";
        DateBegin: Date;
    begin
        AuditType.Get(AuditSequenceSetup."Audit Type Code");
        if AuditType."Audit Period in Sequence Date" then
            ParameterDate := AuditSequenceSetup."Starting Date";
        if ParameterDate = 0D then
            ParameterDate := WorkDate();
        case AuditSequenceSetup."Audit Period" of
            Enum::HISAuditPeriod::Year:
                DateBegin := DMY2Date(1, 1, Date2DMY(ParameterDate, 3));
            Enum::HISAuditPeriod::Month:
                DateBegin := DMY2Date(1, Date2DMY(ParameterDate, 2), Date2DMY(ParameterDate, 3));
            Enum::HISAuditPeriod::Week:
                begin
                    Date.SetRange("Period Type", Date."Period Type"::Week);
                    Date.SetFilter("Period Start", '<=%1', ParameterDate);
                    Date.FindLast();
                    DateBegin := Date."Period Start";
                end;
            Enum::HISAuditPeriod::Always:
                DateBegin := AuditSequenceSetup."Starting Date";
            Enum::HISAuditPeriod::Quarter:
                begin
                    Date.SetRange("Period Type", Date."Period Type"::Quarter);
                    Date.SetFilter("Period Start", '<=%1', ParameterDate);
                    Date.FindLast();
                    DateBegin := Date."Period Start";
                end;
            Enum::HISAuditPeriod::Once:
                DateBegin := AuditSequenceSetup."Starting Date";
        end; //CASE

        exit(DateBegin);
    end;

    local procedure CalculateDocDate(pDate: Date; prAuditType: Record "HISAudit Type"): Date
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
            Enum::HISAuditPeriod::Year:

                dDateEnd := DMY2Date(31, 12, Date2DMY(pDate, 3));
            Enum::HISAuditPeriod::Month:

                dDateEnd := DMY2Date(1, Date2DMY(pDate, 2), Date2DMY(pDate, 3));
            Enum::HISAuditPeriod::Week:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Week);
                    rCalendar.SetFilter("Period Start", '<=%1', pDate);
                    rCalendar.FindLast();
                    dDateEnd := rCalendar."Period End";
                end;
            Enum::HISAuditPeriod::Always:

                dDateEnd := prAuditSeq."Ending Date";
            Enum::HISAuditPeriod::Quarter:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Quarter);
                    rCalendar.SetFilter("Period Start", '<=%1', pDate);
                    rCalendar.FindLast();
                    dDateEnd := rCalendar."Period End";
                end;
            Enum::HISAuditPeriod::Once:

                dDateEnd := prAuditSeq."Ending Date";
        end; //CASE
        if dDateEnd = 0D then
            dDateEnd := CalcDate('<1M>', WorkDate());
        exit(dDateEnd);
    end;

    local procedure CheckAndInsertToDo(prAuditType: Record "HISAudit Type"; pcAuditReference: Code[20]; pcJobNo: Code[20]; poDocumentType: Enum HISAuditDocumentType; pcDocumentNo: Code[20]; pDate: Date; var prTempAudit: Record "HISAudit Header"; ContNo: Code[20]; AuditSequenceSetup: Record "HISAudit Sequence Setup"): Integer
    var
        AuditHeader: Record "HISAudit Header";
        ExDocNo: Integer;
    begin
        if pcAuditReference = '' then
            exit(-1);

        ExDocNo := GetExistingAudit(prAuditType,
                                pcAuditReference,
                                pDate,
                                pcJobNo,
                                poDocumentType,
                                pcDocumentNo,
                                AuditHeader,
                                AuditSequenceSetup);

        if ExDocNo = 0 then
            ExDocNo := GetExistingAudit(prAuditType,
                                  pcAuditReference,
                                  pDate,
                                  pcJobNo,
                                  poDocumentType,
                                  pcDocumentNo,
                                  prTempAudit,
                                  AuditSequenceSetup);
        prTempAudit.Reset();
        if ExDocNo = 0 then
            InsertTempAudit(prAuditType,
                            pcAuditReference,
                            pcJobNo,
                            poDocumentType, //  ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
                            pcDocumentNo,
                            pDate,
                            prTempAudit,
                            ContNo,
                                  AuditSequenceSetup);
        exit(ExDocNo);
    end;

    local procedure CheckJob(JobNo: Code[20]; AuditType: Record "HISAudit Type"; CheckAuditypeSetting: Boolean; AuditSequenceSetup: Record "HISAudit Sequence Setup"; var AuditCreation: Boolean)
    var
        Job: Record Job;
    begin
        if not Job.Get(JobNo) then begin
            if AuditType."Job Audit" then
                AuditCreation := false
            else
                AuditCreation := true;
            exit;
        end;
        AuditCreation := CheckJobStatus(AuditType, Job."No.");
        if AuditCreation then
            if AuditType."Job Type Filter" <> '' then
                AuditCreation := Job."KVSPSAJob Type" = AuditType."Job Type Filter";
        if AuditCreation then
            if (CheckAuditypeSetting and AuditType."Job Audit") or
                not CheckAuditypeSetting
            then
                AuditCreation := CheckJobDate(AuditType, Job."No.", AuditSequenceSetup);
    end;

    local procedure CheckJobDate(prAuditType: Record "HISAudit Type"; pJobNo: Code[20]; prAuditSeq: Record "HISAudit Sequence Setup"): Boolean
    var
        rJob: Record Job;
        dJobDate: Date;
    begin
        if prAuditType."Job Date Reference" = Enum::HISAuditJobDateReference::" " then
            exit(true);
        if not rJob.Get(pJobNo) then
            exit(false);

        dJobDate := CalculateDocDate(GetJobDate(rJob, prAuditType), prAuditType);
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

    local procedure CheckJobStatus(AuditType: Record "HISAudit Type"; JobNo: Code[20]): Boolean
    var
        Job: Record Job;
        lCreateAudit: Boolean;
    begin
        if JobNo = '' then
            exit(false);
        if not Job.Get(JobNo) then
            exit(false);

        if (AuditType.IgnoreJobStatus) or (AuditType."Job Status" = Enum::HISAuditJobStatus::NotAvail) then
            exit(true);

        if AuditType."Job Status" = enum::HISAuditJobStatus::Lost then
            if (Job.Status = enum::"Job Status"::Completed) and (job.HISLost) then
                exit(true)
            else
                exit(false);

        if AuditType."Job Status" in [enum::HISAuditJobStatus::Planning, enum::HISAuditJobStatus::Quote, enum::HISAuditJobStatus::Open, enum::HISAuditJobStatus::Completed] then begin

            lCreateAudit := true;
            if AuditType."Job Status" <> Job.Status then
                lCreateAudit := false;
        end;

        exit(lCreateAudit);
    end;

    local procedure SetJobStatusFilter(AuditType: Record "HISAudit Type"; var Job: Record Job)
    begin
        if (AuditType.IgnoreJobStatus) or (AuditType."Job Status" = Enum::HISAuditJobStatus::NotAvail) then
            exit;

        if AuditType."Job Status" = enum::HISAuditJobStatus::Lost then begin
            Job.SetRange(Status, enum::"Job Status"::Completed);
            Job.SetRange(HISLost, true);
            exit;
        end;

        if AuditType."Job Status" in [enum::HISAuditJobStatus::Planning, enum::HISAuditJobStatus::Quote, enum::HISAuditJobStatus::Open, enum::HISAuditJobStatus::Completed] then
            Job.SetRange(Status, AuditType."Job Status");

    end;

    local procedure CheckProfileQuest(QuestionnaireCode: Code[20]; ContactNo: Code[20]): Boolean
    var
        ContactProfileAnswer: Record "Contact Profile Answer";
        ProfileQuestionnaireLine: Record "Profile Questionnaire Line";
        lCreateAudit: Boolean;
    begin
        lCreateAudit := false;
        ProfileQuestionnaireLine.Reset();
        ProfileQuestionnaireLine.SetRange("Profile Questionnaire Code", QuestionnaireCode);
        ProfileQuestionnaireLine.SetRange("HISAudit mandatory", true);
        if ProfileQuestionnaireLine.FindSet() then
            repeat
                ContactProfileAnswer.Reset();
                ContactProfileAnswer.SetRange("Contact No.", ContactNo);
                ContactProfileAnswer.SetRange("Profile Questionnaire Code", ProfileQuestionnaireLine."Profile Questionnaire Code");
                ContactProfileAnswer.SetRange("Line No.", ProfileQuestionnaireLine."Line No.");
                if not ContactProfileAnswer.IsEmpty then
                    lCreateAudit := true;
            until ProfileQuestionnaireLine.Next() = 0;
        exit(lCreateAudit);
    end;

    local procedure CheckWorkPackageFilter(AuditDocumentType: Enum HISAuditDocumentType; DocumentNo: Code[20]; AuditType: Code[20]): Boolean
    var
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        case AuditDocumentType of
            Enum::HISAuditDocumentType::"Purchase Order":
                begin
                    PurchaseHeader.Get(Enum::"Purchase Document Type"::Order, DocumentNo);
                    if not CheckWorkPackageFilterPurchHeader(PurchaseHeader, AuditType) then
                        exit(false);
                end;
            Enum::HISAuditDocumentType::"Purchase Invoice":
                begin
                    PurchaseHeader.Get(Enum::"Purchase Document Type"::Invoice, DocumentNo);
                    if not CheckWorkPackageFilterPurchHeader(PurchaseHeader, AuditType) then
                        exit(false);
                end;
            Enum::HISAuditDocumentType::Quote:
                begin
                    PurchaseHeader.Get(Enum::"Purchase Document Type"::Quote, DocumentNo);
                    if not CheckWorkPackageFilterPurchHeader(PurchaseHeader, AuditType) then
                        exit(false);
                end;
            Enum::HISAuditDocumentType::"Posted Purch. Invoice":
                begin
                    PurchInvHeader.Get(DocumentNo);
                    if not CheckWorkPackageFilterPurchInv(PurchInvHeader, AuditType) then
                        exit(false);
                end;
            Enum::HISAuditDocumentType::"Sales Invoice":
                begin
                    SalesHeader.Get(Enum::"Sales Document Type"::Invoice, DocumentNo);
                    if not CheckWorkPackageFilterSalesHeader(SalesHeader, AuditType) then
                        exit(false);
                end;
            Enum::HISAuditDocumentType::"Posted Sales Invoice":
                begin
                    SalesInvoiceHeader.Get(DocumentNo);
                    if not CheckWorkPackageFilterSalesInv(SalesInvoiceHeader, AuditType) then
                        exit(false);
                end;
        end; //CASE

        exit(true);
    end;

    local procedure CheckWorkPackageFilterPurchHeader(PurchaseHeader: Record "Purchase Header"; AuditType: Code[20]): Boolean
    var
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        PurchaseLine: Record "Purchase Line";
    begin
        WorkPackageFilter.SetRange("Audit Code", AuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet() then
            exit(true);

        PurchaseHeader.CalcFields(Amount);
        repeat
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            PurchaseLine.SetFilter(Type, '<>%1', 0);
            PurchaseLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
            if not PurchaseLine.IsEmpty then
                if PurchaseHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                    exit(true);
        until WorkPackageFilter.Next() = 0;
        exit(false);
    end;

    local procedure CheckWorkPackageFilterPurchInv(PurchInvHeader: Record "Purch. Inv. Header"; AuditType: Code[20]): Boolean
    var
        WorkPackageFilter: Record "HISAudit Work Package Filter";
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        WorkPackageFilter.SetRange("Audit Code", AuditType);
        WorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not WorkPackageFilter.FindSet() then
            exit(true);

        PurchInvHeader.CalcFields(Amount);
        repeat
            PurchInvLine.SetRange("Document No.", PurchInvHeader."No.");
            PurchInvLine.SetFilter(Type, '<>%1', 0);
            PurchInvLine.SetRange("KVSPSAWork Package Code", WorkPackageFilter."Work Package Code");
            if not PurchInvLine.IsEmpty then
                if PurchInvHeader.Amount >= WorkPackageFilter."Min. Net Amount" then
                    exit(true)
        until WorkPackageFilter.Next() = 0;
        exit(false);
    end;

    local procedure CheckWorkPackageFilterSalesHeader(SalesHeader: Record "Sales Header"; AuditType: Code[20]): Boolean
    var
        AuditWorkPackageFilter: Record "HISAudit Work Package Filter";
        SalesLine: Record "Purchase Line";
    begin
        AuditWorkPackageFilter.SetRange("Audit Code", AuditType);
        AuditWorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not AuditWorkPackageFilter.FindSet() then
            exit(true)
        else begin
            SalesHeader.CalcFields(Amount);
            repeat
                SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                SalesLine.SetRange("Document No.", SalesHeader."No.");
                SalesLine.SetFilter(Type, '<>%1', 0);
                SalesLine.SetRange("KVSPSAWork Package Code", AuditWorkPackageFilter."Work Package Code");
                if not SalesLine.IsEmpty then
                    if SalesHeader.Amount >= AuditWorkPackageFilter."Min. Net Amount" then
                        exit(true)
            until AuditWorkPackageFilter.Next() = 0;
        end;
        exit(false);
    end;

    local procedure CheckWorkPackageFilterSalesInv(SalesInvoiceHeader: Record "Sales Invoice Header"; AuditType: Code[20]): Boolean
    var
        AuditWorkPackageFilter: Record "HISAudit Work Package Filter";
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        AuditWorkPackageFilter.SetRange("Audit Code", AuditType);
        AuditWorkPackageFilter.SetFilter("Work Package Code", '<>%1', '');
        if not AuditWorkPackageFilter.FindSet() then
            exit(true)
        else begin
            SalesInvoiceHeader.CalcFields(Amount);
            repeat
                SalesInvoiceLine.SetRange("Document No.", SalesInvoiceHeader."No.");
                SalesInvoiceLine.SetFilter(Type, '<>%1', Enum::"Sales Line Type"::" ");
                SalesInvoiceLine.SetRange("KVSPSAWork Package Code", AuditWorkPackageFilter."Work Package Code");
                if not SalesInvoiceLine.IsEmpty then
                    if SalesInvoiceHeader.Amount >= AuditWorkPackageFilter."Min. Net Amount" then
                        exit(true);
            until AuditWorkPackageFilter.Next() = 0;
        end;
        exit(false);
    end;

    local procedure CreateMandatoryTempAudit(var TempAuditHeader: Record "HISAudit Header" temporary; AuditTypeCode: Code[20])
    var
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
        AuditType: Record "HISAudit Type";
    begin
        TempAuditHeader.DeleteAll();

        AuditType.Reset();
        AuditType.SetRange(Mandatory, true);
        if AuditTypeCode <> '' then
            AuditType.SetRange(Code, AuditTypeCode);
        if AuditType.FindSet() then
            repeat
                AuditSequenceSetup.Reset();
                AuditSequenceSetup.SetCurrentKey("Starting Date");
                AuditSequenceSetup.SetRange("Audit Type", AuditType.Type);
                AuditSequenceSetup.SetRange("Audit Type Code", AuditType.Code);
                AuditSequenceSetup.SetRange("Audit Reference", '');
                AuditSequenceSetup.SetFilter("Starting Date", '<=%1|%2', WorkDate(), 0D);
                AuditSequenceSetup.SetFilter("Ending Date", '>=%1|%2', WorkDate(), 0D);
                if AuditSequenceSetup.FindLast() then
                    CreateTempAuditForAuditType(TempAuditHeader, AuditType, AuditSequenceSetup)
                else begin
                    AuditSequenceSetup.SetFilter("Audit Reference", '<>%1', '');
                    if AuditSequenceSetup.FindSet() then
                        repeat
                            CreateTempAuditForAuditType(TempAuditHeader, AuditType, AuditSequenceSetup);
                        until AuditSequenceSetup.Next() = 0
                    else begin
                        AuditSequenceSetup.SetRange("Audit Reference");
                        AuditSequenceSetup.Init();
                        AuditSequenceSetup."Audit Type" := AuditType.Type;
                        AuditSequenceSetup."Audit Type Code" := AuditType.Code;
                        AuditSequenceSetup."Audit Reference" := '';
                        AuditSequenceSetup."Audit Period" := Enum::HISAuditPeriod::Always;
                        CreateTempAuditForAuditType(TempAuditHeader, AuditType, AuditSequenceSetup);
                    end;
                end;
            until AuditType.Next() = 0;
    end;

    local procedure CreateTempAuditForAuditType(AuditType: Record "HISAudit Type"; var TempAuditHeader: Record "HISAudit Header" temporary)
    var
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
    begin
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
        lCreateAudit: Boolean;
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
                            lCreateAudit := true;
                            if AuditType."Profile Questionnaire Code" <> '' then
                                lCreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", Contact."No.")
                            else
                                lCreateAudit := true;
                            if DateBegin > WorkDate() then
                                lCreateAudit := false;
                            if lCreateAudit then
                                CheckAndInsertToDo(AuditType, Contact."No.", '', Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, Contact."No.", AuditSequenceSetup);
                        until Contact.Next() = 0;
                end;
            Enum::HISAuditType::Customer:
                begin
                    if AuditSequenceSetup."Audit Reference" <> '' then
                        Customer.SetRange("No.", AuditSequenceSetup."Audit Reference");
                    if Customer.FindSet() then
                        repeat
                            lCreateAudit := true;

                            if DateBegin > WorkDate() then
                                lCreateAudit := false;
                            if DateBegin <> 0D then
                                Customer.SetFilter("Date Filter", '%1..', DateBegin);
                            Customer.CalcFields("Sales (LCY)");
                            if Customer."Sales (LCY)" < AuditSequenceSetup."Min. Net Amount" then
                                lCreateAudit := false;

                            if lCreateAudit then
                                CheckAndInsertToDo(AuditType, Customer."No.", '', Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Customer, Customer."Primary Contact No."), AuditSequenceSetup);
                        until Customer.Next() = 0;
                end;
            Enum::HISAuditType::Job:
                begin
                    if AuditSequenceSetup."Audit Reference" <> '' then
                        Job.SetRange("No.", AuditSequenceSetup."Audit Reference");
                    if Job.FindSet() then
                        repeat
                            lCreateAudit := true;
                            JobDate := GetJobDate(Job, AuditType);
                            if (JobDate = 0D) or (JobDate < CalculateDocDate(DateBegin, AuditType)) then
                                lCreateAudit := false;
                            if AuditSequenceSetup."Min. Net Amount" > Job."HISQuote Value (LCY)" then
                                lCreateAudit := false;
                            if lCreateAudit then
                                CheckAndInsertToDo(AuditType, Job."No.", '', Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, Job.KVSPSASellToContactNoCust, AuditSequenceSetup);
                        until Job.Next() = 0;
                end;
            Enum::HISAuditType::Vendor:
                begin
                    if AuditSequenceSetup."Audit Reference" <> '' then
                        Vendor.SetRange("No.", AuditSequenceSetup."Audit Reference");
                    if Vendor.FindSet() then
                        repeat
                            lCreateAudit := true;
                            if DateBegin > WorkDate() then
                                lCreateAudit := false;
                            if DateBegin <> 0D then
                                Vendor.SetFilter("Date Filter", '%1..', DateBegin);
                            Vendor.CalcFields("Purchases (LCY)");
                            if Vendor."Purchases (LCY)" < AuditSequenceSetup."Min. Net Amount" then
                                lCreateAudit := false;
                            if lCreateAudit then
                                CheckAndInsertToDo(AuditType, Vendor."No.", '', Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, Vendor."Primary Contact No."), AuditSequenceSetup);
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
        lCreateAudit: Boolean;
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
            SetJobStatusFilter(AuditType, Job);

        if AuditType."Job No. Filter" <> '' then
            Job.SetFilter("No.", '%1', AuditType."Job No. Filter");

        if AuditSequenceSetup."Audit Reference" <> '' then
            Job.SetRange("No.", AuditSequenceSetup."Audit Reference");

        if AuditType."Job Type Filter" <> '' then
            Job.SETRANGE("KVSPSAJob Type", AuditType."Job Type Filter");

        if Job.FindSet() then
            repeat
                lCreateAudit := false;
                JobDate := GetJobDate(Job, AuditType);
                if JobDate <> 0D then begin
                    if (JobDate <> 0D) and (DateBegin < CalculateDocDate(JobDate, AuditType)) then
                        lCreateAudit := true;
                    if (JobDate <> 0D) and (DateEnd < CalculateDocDate(JobDate, AuditType)) then
                        lCreateAudit := false;
                end;
                if lCreateAudit then
                    case AuditType.Type of
                        Enum::HISAuditType::Contact:
                            begin
                                if AuditType."Job Contacts" then begin
                                    KVSPSAJobContact.Reset();
                                    KVSPSAJobContact.SetRange("Job No.", Job."No.");
                                    if KVSPSAJobContact.FindSet() then
                                        repeat
                                            lCreateAudit := false;
                                            if Contact.Get(KVSPSAJobContact."Contact No.") then
                                                if Contact.Type = Contact.Type::Company then
                                                    if AuditType."Profile Questionnaire Code" <> '' then
                                                        lCreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", Contact."No.")
                                                    else
                                                        lCreateAudit := true;

                                            if lCreateAudit then begin
                                                AuditReferenceNo := Contact."No.";
                                                ContactNo := Contact."No.";
                                                CheckAndInsertToDo(AuditType, AuditReferenceNo, Job."No.", Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, ContactNo, AuditSequenceSetup);
                                            end;

                                        until KVSPSAJobContact.Next() = 0;

                                end else
                                    if Contact.get(job.KVSPSASellToContactNoCust) then
                                        if contact.Type = contact.type::Company then
                                            if AuditType."Profile Questionnaire Code" <> '' then
                                                lCreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", contact."No.")
                                            else
                                                lCreateAudit := true;
                                if lCreateAudit then begin
                                    AuditReferenceNo := contact."No.";
                                    ContactNo := contact."No.";
                                    CheckAndInsertToDo(AuditType, AuditReferenceNo, Job."No.", Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, ContactNo, AuditSequenceSetup);

                                end;


                            end;
                        Enum::HISAuditType::Customer:
                            begin
                                if Contact.Get(Job.KVSPSASellToContactNoCust) then begin
                                    ContactNo := Contact."No.";
                                    if Contact.Type = Contact.Type::Company then
                                        if AuditType."Profile Questionnaire Code" <> '' then
                                            lCreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", Contact."No.")
                                        else
                                            lCreateAudit := true;
                                end;
                                if lCreateAudit then begin
                                    AuditReferenceNo := Job."Sell-to Customer No.";
                                    CheckAndInsertToDo(AuditType, AuditReferenceNo, Job."No.", Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, ContactNo, AuditSequenceSetup);
                                end;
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
                                                    lCreateAudit := CheckProfileQuest(AuditType."Profile Questionnaire Code", Contact."No.")
                                                else
                                                    lCreateAudit := true;
                                        end;
                                        if lCreateAudit then begin
                                            AuditReferenceNo := PurchInvHeader."Buy-from Vendor No.";
                                            CheckAndInsertToDo(AuditType, AuditReferenceNo, Job."No.", Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, ContactNo, AuditSequenceSetup);
                                        end;
                                    until PurchInvHeader.Next() = 0;
                            end;
                        Enum::HISAuditType::Job:
                            begin
                                AuditReferenceNo := Job."No.";
                                if Contact.Get(Job.KVSPSASellToContactNoCust) then begin
                                    ContactNo := Contact."No.";
                                    CheckAndInsertToDo(AuditType, AuditReferenceNo, Job."No.", Enum::HISAuditDocumentType::Empty, '', DateBegin, TempAuditHeader, ContactNo, AuditSequenceSetup);
                                end;
                            end;
                    end;  //CASE
            until Job.Next() = 0;
    end;

    local procedure FindPurchaseReferences(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    begin
        case AuditType."Document Type" of
            Enum::HISAuditDocumentType::"Posted Purch. Invoice":
                if not AuditType."By Responsibility Center" then
                    FindPurchaseReferencesPostedInv(AuditHeader, AuditType, AuditSequenceSetup)
                else
                    FindPurchaseReferencesPostedInvTop20(AuditHeader, AuditType, AuditSequenceSetup);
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

        if AuditType."By Responsibility Center" then
            if AuditSequenceSetup."Responsibility Center" <> '' then
                PurchInvHeader.SetRange("Responsibility Center", AuditSequenceSetup."Responsibility Center");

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
                CreateAudit := true;
                AuditReference := '';
                ContactNo := '';
                if PurchInvHeader."KVSPSAJob No." = '' then
                    PurchInvHeader."KVSPSAJob No." := PurchInvHeader."HISaWF - Project No.";
                if AuditType."Job Date Reference" = Enum::HISAuditJobDateReference::" " then
                    CreateAudit := PurchInvHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType);

                if CreateAudit then
                    CheckJob(PurchInvHeader."KVSPSAJob No.", AuditType, true, AuditSequenceSetup, CreateAudit);
                if CreateAudit then begin
                    if not Contact.Get(PurchInvHeader."HISCompany Contact No.") then
                        if not Contact.Get(PurchInvHeader."Buy-from Contact No.") then begin
                            if not Contact.Get(FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, PurchInvHeader."Buy-from Vendor No.")) then
                                if AuditType.Type = Enum::HISAuditType::Contact then
                                    CreateAudit := false;
                        end else
                            GetCompanyContact(Contact);
                    ContactNo := Contact."No.";
                    PurchInvHeader."HISCompany Contact No." := Contact."No.";
                end;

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
                                if (not AuditType.IgnoreJobStatus) or (AuditType."Job Status" <> enum::HISAuditJobStatus::NotAvail) then begin
                                    if AuditType."Job Status" = enum::HISAuditJobStatus::Lost then
                                        if not Job.HISLost then
                                            CreateAudit := false;
                                    if CreateAudit then
                                        if Job.Status <> AuditType."Job Status" then
                                            CreateAudit := false;
                                end;
                            end else
                                CreateAudit := false;
                    end;
                    if CreateAudit then
                        CheckAndInsertToDo(AuditType, AuditReference, PurchInvHeader."KVSPSAJob No.", Enum::HISAuditDocumentType::"Posted Purch. Invoice", PurchInvHeader."No.", DateBegin, AuditHeader, ContactNo, AuditSequenceSetup);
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

        if AuditType."By Responsibility Center" then
            if AuditSequenceSetup."Responsibility Center" <> '' then
                PurchaseHeader.SetRange("Responsibility Center", AuditSequenceSetup."Responsibility Center");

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
                    CreateAudit := PurchaseHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType);

                if PurchaseHeader."KVSPSAJob No." = '' then
                    PurchaseHeader."KVSPSAJob No." := PurchaseHeader."HISaWF - Project No.";

                if CreateAudit then
                    CheckJob(PurchaseHeader."KVSPSAJob No.", AuditType, true, AuditSequenceSetup, CreateAudit);
                if CreateAudit then begin
                    if not Contact.Get(PurchaseHeader."HISCompany Contact No.") then
                        if not Contact.Get(PurchaseHeader."Buy-from Contact No.") then begin
                            if not Contact.Get(FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, PurchaseHeader."Buy-from Vendor No.")) then
                                if AuditType.Type = Enum::HISAuditType::Contact then
                                    CreateAudit := false;
                        end else
                            GetCompanyContact(Contact);
                    ContactNo := Contact."No.";
                    PurchaseHeader."HISCompany Contact No." := Contact."No.";
                end;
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
                                if (not AuditType.IgnoreJobStatus) or (AuditType."Job Status" <> enum::HISAuditJobStatus::NotAvail) then begin
                                    if AuditType."Job Status" = enum::HISAuditJobStatus::Lost then
                                        if not Job.HISLost then
                                            CreateAudit := false;
                                    if CreateAudit then
                                        if Job.Status <> AuditType."Job Status" then
                                            CreateAudit := false;
                                end;
                            end else
                                CreateAudit := false;
                    end;
                    if CreateAudit then
                        CheckAndInsertToDo(AuditType, AuditReference, PurchaseHeader."KVSPSAJob No.", AuditType."Document Type", PurchaseHeader."No.", DateBegin, AuditHeader, ContactNo, AuditSequenceSetup);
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

        if AuditType."By Responsibility Center" then
            if AuditSequenceSetup."Responsibility Center" <> '' then
                PurchRcptHeader.SetRange("Responsibility Center", AuditSequenceSetup."Responsibility Center");

        if AuditType."Purchase Order Type" <> '' then
            PurchRcptHeader.SetRange(KVSKBAPurchaseOrderType, AuditType."Purchase Order Type");

        if AuditType."Document No. Filter" <> '' then
            PurchRcptHeader.SetFilter("No.", AuditType."Document No. Filter");

        if AuditType."Job No. Filter" <> '' then
            PurchRcptHeader.SetFilter("KVSPSAJob No.", '%1', AuditType."Job No. Filter");

        PurchRcptHeader.SetFilter("Document Date", GetFilterFromStartEndingDate(AuditSequenceSetup));
#pragma warning disable AA0233
        if PurchRcptHeader.FindLast() then
#pragma warning restore
            repeat
                AuditReference := '';
                ContactNo := '';
                CreateAudit := true;
                if PurchRcptHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType) then begin
                    if CreateAudit then
                        CheckJob(PurchRcptHeader."KVSPSAJob No.", AuditType, false, AuditSequenceSetup, CreateAudit);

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
                                    if (not AuditType.IgnoreJobStatus) or (AuditType."Job Status" <> enum::HISAuditJobStatus::NotAvail) then begin
                                        if AuditType."Job Status" = enum::HISAuditJobStatus::Lost then
                                            if not Job.HISLost then
                                                CreateAudit := false;
                                        if CreateAudit then
                                            if Job.Status <> AuditType."Job Status" then
                                                CreateAudit := false;
                                    end;
                                end else
                                    CreateAudit := false;
                        end; // CASE
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType, AuditReference, PurchRcptHeader."KVSPSAJob No.", AuditType."Document Type", PurchRcptHeader."No.", DateBegin, AuditHeader, ContactNo, AuditSequenceSetup);
                    end;
                end;
#pragma warning disable AA0181
            until PurchRcptHeader.Next(-1) = 0;
#pragma warning restore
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

        if AuditType."By Responsibility Center" then
            if AuditSequenceSetup."Responsibility Center" <> '' then
                SalesInvoiceHeader.SetRange("Responsibility Center", AuditSequenceSetup."Responsibility Center");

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
                if SalesInvoiceHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType) then begin

                    if CreateAudit then
                        CheckJob(SalesInvoiceHeader."KVSPSAJob No.", AuditType, false, AuditSequenceSetup, CreateAudit);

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
                                        if (not AuditType.IgnoreJobStatus) or (AuditType."Job Status" <> enum::HISAuditJobStatus::NotAvail) then begin
                                            if AuditType."Job Status" = enum::HISAuditJobStatus::Lost then
                                                if not Job.HISLost then
                                                    CreateAudit := false;
                                            if CreateAudit then
                                                if Job.Status <> AuditType."Job Status" then
                                                    CreateAudit := false;
                                        end;
                                    end;
                                end else
                                    CreateAudit := false;
                        end;
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType, AuditReference, SalesInvoiceHeader."KVSPSAJob No.", Enum::HISAuditDocumentType::"Posted Sales Invoice", SalesInvoiceHeader."No.", DateBegin, AuditHeader, ContactNo, AuditSequenceSetup);
                    end;
                end;
            until SalesInvoiceHeader.Next(-1) = 0;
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

        if AuditType."By Responsibility Center" then
            if AuditSequenceSetup."Responsibility Center" <> '' then
                SalesHeader.SetRange("Responsibility Center", AuditSequenceSetup."Responsibility Center");

        if AuditType."Document No. Filter" <> '' then
            SalesHeader.SetFilter("No.", AuditType."Document No. Filter");

        if AuditType."Job No. Filter" <> '' then
            SalesHeader.SetFilter("KVSPSAJob No.", '%1', AuditType."Job No. Filter");

        SalesHeader.SetRange("Document Type", Enum::"Sales Document Type"::Invoice);
        SalesHeader.SetFilter("Document Date", GetFilterFromStartEndingDate(AuditSequenceSetup));

        if SalesHeader.FindLast() then
            repeat
                AuditReference := '';
                ContactNo := '';
                CreateAudit := true;

                if CreateAudit then
                    CheckJob(SalesHeader."KVSPSAJob No.", AuditType, false, AuditSequenceSetup, CreateAudit);

                if SalesHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType) then begin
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
                                        if (not AuditType.IgnoreJobStatus) or (AuditType."Job Status" <> enum::HISAuditJobStatus::NotAvail) then begin
                                            if AuditType."Job Status" = enum::HISAuditJobStatus::Lost then
                                                if not Job.HISLost then
                                                    CreateAudit := false;
                                            if CreateAudit then
                                                if Job.Status <> AuditType."Job Status" then
                                                    CreateAudit := false;
                                        end;
                                    end;
                                end else
                                    CreateAudit := false;
                        end;
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType, AuditReference, SalesHeader."KVSPSAJob No.", AuditType."Document Type", SalesHeader."No.", DateBegin, AuditHeader, ContactNo, AuditSequenceSetup);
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

        if AuditType."By Responsibility Center" then
            if AuditSequenceSetup."Responsibility Center" <> '' then
                SalesShipmentHeader.SetRange("Responsibility Center", AuditSequenceSetup."Responsibility Center");

        if AuditType."Document No. Filter" <> '' then
            SalesShipmentHeader.SetFilter("No.", AuditType."Document No. Filter");

        if AuditType."Job No. Filter" <> '' then
            SalesShipmentHeader.SetFilter("KVSPSAJob No.", '%1', AuditType."Job No. Filter");

        SalesShipmentHeader.SetFilter("Document Date", GetFilterFromStartEndingDate(AuditSequenceSetup));
#pragma warning disable AA0233
        if SalesShipmentHeader.FindLast() then
#pragma warning restore
            repeat
                AuditReference := '';
                ContactNo := '';
                CreateAudit := true;
                if SalesShipmentHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType) then begin

                    if CreateAudit then
                        CheckJob(SalesShipmentHeader."KVSPSAJob No.", AuditType, false, AuditSequenceSetup, CreateAudit);

                    if CreateAudit then
                        if Contact.Get(SalesShipmentHeader."Sell-to Contact No.") then begin
                            GetCompanyContact(Contact);
                            ContactNo := Contact."No.";
                        end;
                    if CreateAudit then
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
                                        if (not AuditType.IgnoreJobStatus) or (AuditType."Job Status" <> enum::HISAuditJobStatus::NotAvail) then begin
                                            if AuditType."Job Status" = enum::HISAuditJobStatus::Lost then
                                                if not Job.HISLost then
                                                    CreateAudit := false;
                                            if CreateAudit then
                                                if Job.Status <> AuditType."Job Status" then
                                                    CreateAudit := false;
                                        end;
                                    end;
                                end else
                                    CreateAudit := false;
                        end; // CASE
                        if CreateAudit then
                            CheckAndInsertToDo(AuditType, AuditReference, SalesShipmentHeader."KVSPSAJob No.", AuditType."Document Type", SalesShipmentHeader."No.", DateBegin, AuditHeader, ContactNo, AuditSequenceSetup);
                    end;
                end;
#pragma warning disable AA0181
            until SalesShipmentHeader.Next(-1) = 0;
#pragma warning restore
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
                AuditSequenceSetup."Audit Period" := Enum::HISAuditPeriod::Always;
                exit(true);
            end;
        exit(false);
    end;

    local procedure GetCompanyContact(var Contact: Record Contact)
    begin
        if Contact.Type = Enum::"Contact Type"::Person then
            Contact.Get(Contact."Company No.");
    end;

    local procedure GetFilterFromStartEndingDate(var AuditSequenceSetup: Record "HISAudit Sequence Setup"): Text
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
            Enum::HISAuditJobDateReference::"Prepayment Closing Date":
                MyDate := Job.HISPrepaymentClosingDate;
            else
                MyDate := Job."Creation Date";
        end;
        exit(MyDate);
    end;

    local procedure InsertTempAudit(AuditType: Record "HISAudit Type"; AuditReferenceNo: Code[20]; JobNo: Code[20]; AuditDocumentType: Enum HISAuditDocumentType; DocumentNo: Code[20]; Date: Date; var TempAuditHeader: Record "HISAudit Header" temporary; ContNo: Code[20]; AuditSequenceSetup: Record "HISAudit Sequence Setup")
    var
        Customer: Record Customer;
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
        TempAuditHeader.Validate("Contact No.", ContNo);
        TempAuditHeader."Responsibility Center" := AuditSequenceSetup."Responsibility Center";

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
            if Job.HISLost then
                TempAuditHeader."Job Status" := enum::HISAuditJobStatus::Lost;
            TempAuditHeader.Validate("Job No.", JobNo);
            if AuditType."Job Audit" then begin
                TempAuditHeader."Document Date" := GetJobDate(Job, AuditType);
                TempAuditHeader.Amount := Job."HISQuote Value (LCY)";
            end;
        end;

        TempAuditHeader."Begin Date" := Date;
        TempAuditHeader.Date := WorkDate();
        TempAuditHeader.Mandatory := AuditType.Mandatory;
        TempAuditHeader."Relevant to Assessment" := AuditType."Relevant to Assessment";
        AuditType.Optional := AuditType.Optional;
        TempAuditHeader.Description := AuditType.Description + ' ' + TempAuditHeader."Reference Name";
        TempAuditHeader.Modify();
    end;

    internal procedure GetTop20VendorsByResponsibility(var TempVendor: Record Vendor temporary)
    var
        ResponsibilityCenter: Record "Responsibility Center";
        Vendor: Record Vendor;
        PurchInvHeader: Record "Purch. Inv. Header";
        TempVendorAmount: Record Vendor temporary;
        Counter: Integer;
        StartDate: DateTime;
        HalfYearStartDate: Date;
        Dialog: Dialog;
        DialogLabel1: Label 'Responsibility Center #########1 Vendor ###############2';
        DialogLabel2: Label 'Sorting Vendor #############1';
    begin
        TempVendor.Reset();
        TempVendor.DeleteAll();
        HalfYearStartDate := CalcDate('<-6M>', WorkDate());

        if ResponsibilityCenter.FindSet() then
            repeat
                TempVendorAmount.Reset();
                TempVendorAmount.DeleteAll();
                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("Responsibility Center", ResponsibilityCenter.Code);
                PurchInvHeader.SetFilter("Posting Date", '%1..', HalfYearStartDate);
                if PurchInvHeader.FindSet() then begin
                    Dialog.Open(DialogLabel1);
                    repeat
                        Dialog.Update(1, ResponsibilityCenter.Code);
                        Dialog.Update(2, PurchInvHeader."Buy-from Vendor No.");
                        PurchInvHeader.CalcFields("Amount Including VAT");
                        if TempVendorAmount.Get(PurchInvHeader."Buy-from Vendor No.") then begin
                            TempVendorAmount."HISTemp Purchases Amount" += PurchInvHeader."Amount Including VAT";
                            TempVendorAmount.Modify();
                        end else
                            if Vendor.Get(PurchInvHeader."Buy-from Vendor No.") then begin
                                TempVendorAmount := Vendor;
                                TempVendorAmount."HISTemp Purchases Amount" := PurchInvHeader."Amount Including VAT";
                                TempVendorAmount.Insert();
                            end;
                    until PurchInvHeader.Next() = 0;
                    Dialog.Close();
                end;
                TempVendorAmount.Reset();
                TempVendorAmount.SetCurrentKey("HISTemp Purchases Amount");
                TempVendorAmount.Ascending(false);
                Counter := 0;
                if TempVendorAmount.FindSet() then begin
                    Dialog.Open(DialogLabel2);
                    repeat
                        Dialog.Update(1, TempVendorAmount."No.");
                        Counter += 1;
                        if Counter <= 20 then
                            if not TempVendor.Get(TempVendorAmount."No.") then begin
                                TempVendor := TempVendorAmount;
                                TempVendor.Insert();
                            end;
                    until (TempVendorAmount.Next() = 0) or (Counter >= 20);
                    Dialog.Close();
                end;
            until ResponsibilityCenter.Next() = 0;

        if Confirm('Strategisch relevante Kreditoren hinzufügen?', true) then begin
            Vendor.Reset();
            Vendor.SetRange("HISstrategically relevant", true);
            Vendor.SetRange("HISSkip Audit", false);
            if Vendor.FindSet() then
                repeat
                    if not TempVendor.Get(Vendor."No.") then begin
                        TempVendor := Vendor;
                        TempVendor.Insert();
                    end;
                until Vendor.Next() = 0;
        end;

        if Confirm('Neu angelegte Kreditoren (aktuelles Halbjahr) hinzufügen?', true) then begin
            if Date2DMY(WorkDate(), 2) <= 6 then
                StartDate := CreateDateTime(DMY2Date(1, 1, Date2DMY(WorkDate(), 3)), 0T)
            else
                StartDate := CreateDateTime(DMY2Date(1, 7, Date2DMY(WorkDate(), 3)), 0T);
            Vendor.Reset();
            Vendor.SetRange("HISSkip Audit", false);
            Vendor.SetFilter(SystemCreatedAt, '%1..', StartDate);
            if Vendor.FindSet() then
                repeat
                    if not TempVendor.Get(Vendor."No.") then begin
                        TempVendor := Vendor;
                        TempVendor.Insert();
                    end;
                until Vendor.Next() = 0;
        end;
    end;

    internal procedure CreateTop20VendorSequences(AuditTypeCode: Code[20])
    var
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
        AuditType: Record "HISAudit Type";
        ResponsibilityCenter: Record "Responsibility Center";
        TempVendor: Record Vendor temporary;
        TempVendorByResp: Record Vendor temporary;
        ConfirmDeleteQst: Label 'Vorhandene Audit-Sequenzen für Audit-Typ %1 löschen?';
        StartDate: Date;
        EndDate: Date;
    begin
        if not AuditType.Get(AuditTypeCode) then
            exit;
        AuditSequenceSetup.SetRange("Audit Type", AuditType.Type);
        AuditSequenceSetup.SetRange("Audit Type Code", AuditTypeCode);
        if not AuditSequenceSetup.IsEmpty then
            if Confirm(ConfirmDeleteQst, false, AuditTypeCode) then
                AuditSequenceSetup.DeleteAll();
        if Date2DMY(WorkDate(), 2) <= 6 then begin
            StartDate := DMY2Date(1, 1, Date2DMY(WorkDate(), 3));
            EndDate := DMY2Date(30, 6, Date2DMY(WorkDate(), 3));
        end else begin
            StartDate := DMY2Date(1, 7, Date2DMY(WorkDate(), 3));
            EndDate := DMY2Date(31, 12, Date2DMY(WorkDate(), 3));
        end;
        GetTop20VendorsByResponsibility(TempVendor);

        // Erstelle Sequenzen pro Kreditor und Responsibility Center
        if ResponsibilityCenter.FindSet() then
            repeat
                TempVendorByResp.Reset();
                TempVendorByResp.DeleteAll();
                GetTop20VendorsForResponsibility(ResponsibilityCenter.Code, TempVendorByResp);
                if TempVendorByResp.FindSet() then
                    repeat
                        AuditSequenceSetup.Init();
                        AuditSequenceSetup."Audit Type" := AuditType.Type;
                        AuditSequenceSetup."Audit Type Code" := AuditTypeCode;
                        AuditSequenceSetup."Audit Reference" := TempVendorByResp."No.";
                        AuditSequenceSetup."Responsibility Center" := ResponsibilityCenter.Code;
                        AuditSequenceSetup.Validate("Audit Reference");
                        AuditSequenceSetup."Calculated Purchase Amount" := TempVendorByResp."HISTemp Purchases Amount";
                        AuditSequenceSetup."Starting Date" := StartDate;
                        AuditSequenceSetup."Ending Date" := EndDate;
                        AuditSequenceSetup."Min. Net Amount" := 1000;
                        AuditSequenceSetup.Insert();
                    until TempVendorByResp.Next() = 0;
            until ResponsibilityCenter.Next() = 0;
    end;

    local procedure GetTop20VendorsForResponsibility(ResponsibilityCenterCode: Code[10]; var TempVendor: Record Vendor temporary)
    var
        Vendor: Record Vendor;
        PurchInvHeader: Record "Purch. Inv. Header";
        TempVendorAmount: Record Vendor temporary;
        Counter: Integer;
        HalfYearStartDate: Date;
    begin
        TempVendor.Reset();
        TempVendor.DeleteAll();
        HalfYearStartDate := CalcDate('<-6M>', WorkDate());

        TempVendorAmount.Reset();
        TempVendorAmount.DeleteAll();
        PurchInvHeader.Reset();
        PurchInvHeader.SetRange("Responsibility Center", ResponsibilityCenterCode);
        PurchInvHeader.SetFilter("Posting Date", '%1..', HalfYearStartDate);
        if PurchInvHeader.FindSet() then
            repeat
                PurchInvHeader.CalcFields("Amount Including VAT");
                if TempVendorAmount.Get(PurchInvHeader."Buy-from Vendor No.") then begin
                    TempVendorAmount."HISTemp Purchases Amount" += PurchInvHeader."Amount Including VAT";
                    TempVendorAmount.Modify();
                end else
                    if Vendor.Get(PurchInvHeader."Buy-from Vendor No.") then begin
                        if not Vendor."HISSkip Audit" then begin

                            TempVendorAmount := Vendor;
                            TempVendorAmount."HISTemp Purchases Amount" := PurchInvHeader."Amount Including VAT";
                            TempVendorAmount.Insert();
                        end;
                    end;
            until PurchInvHeader.Next() = 0;

        TempVendorAmount.Reset();
        TempVendorAmount.SetCurrentKey("HISTemp Purchases Amount");
        TempVendorAmount.Ascending(false);
        Counter := 0;
        if TempVendorAmount.FindSet() then
            repeat
                Counter += 1;
                if Counter <= 20 then begin
                    TempVendor := TempVendorAmount;
                    TempVendor.Insert();
                end;
            until (TempVendorAmount.Next() = 0) or (Counter >= 20);
    end;

    local procedure FindPurchaseReferencesPostedInvTop20(var AuditHeader: Record "HISAudit Header" temporary; AuditType: Record "HISAudit Type"; AuditSequenceSetup: Record "HISAudit Sequence Setup")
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

        if AuditType."By Responsibility Center" then
            if AuditSequenceSetup."Responsibility Center" <> '' then
                PurchInvHeader.SetRange("Responsibility Center", AuditSequenceSetup."Responsibility Center");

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
                CreateAudit := true;
                AuditReference := '';
                ContactNo := '';
                if PurchInvHeader."KVSPSAJob No." = '' then
                    PurchInvHeader."KVSPSAJob No." := PurchInvHeader."HISaWF - Project No.";
                if AuditType."Job Date Reference" = Enum::HISAuditJobDateReference::" " then
                    CreateAudit := PurchInvHeader."Document Date" >= CalculateDocDate(DateBegin, AuditType);
                if CreateAudit then
                    CheckJob(PurchInvHeader."KVSPSAJob No.", AuditType, true, AuditSequenceSetup, CreateAudit);
                if CreateAudit then begin
                    if not Contact.Get(PurchInvHeader."HISCompany Contact No.") then
                        if not Contact.Get(PurchInvHeader."Buy-from Contact No.") then begin
                            if not Contact.Get(FindContactByBusinessRelation(Enum::"Contact Business Relation Link To Table"::Vendor, PurchInvHeader."Buy-from Vendor No.")) then
                                if AuditType.Type = Enum::HISAuditType::Contact then
                                    CreateAudit := false;
                        end else
                            GetCompanyContact(Contact);
                    ContactNo := Contact."No.";
                    PurchInvHeader."HISCompany Contact No." := Contact."No.";
                end;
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
                                if (not AuditType.IgnoreJobStatus) or (AuditType."Job Status" <> enum::HISAuditJobStatus::NotAvail) then begin
                                    if AuditType."Job Status" = enum::HISAuditJobStatus::Lost then
                                        if not Job.HISLost then
                                            CreateAudit := false;
                                    if CreateAudit then
                                        if Job.Status <> AuditType."Job Status" then
                                            CreateAudit := false;
                                end;
                            end else
                                CreateAudit := false;
                    end;
                    if CreateAudit then
                        CheckAndInsertToDo(AuditType, AuditReference, PurchInvHeader."KVSPSAJob No.", Enum::HISAuditDocumentType::"Posted Purch. Invoice", PurchInvHeader."No.", DateBegin, AuditHeader, ContactNo, AuditSequenceSetup);
                end;
            until PurchInvHeader.Next(-1) = 0;
    end;

}