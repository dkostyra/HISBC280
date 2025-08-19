codeunit 50095 HISCopyPSPTemplateMgmt
{
    local procedure JobHasValidStatusForPosting(Job: Record Job): Boolean
    begin
        if Job."HISJob Posting in Quote" then
            exit(Job.Status in [Job.Status::Quote, Job.Status::Open]);

        exit(Job.Status = Job.Status::Open);
    end;

    local procedure SetSalesBudgetBlocked(WorkPackageCode: Code[20]): Boolean;
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        if not WorkPackage.Get(WorkPackageCode) then
            exit(false);
        exit(WorkPackage."HISSales Budget Blocked");
    end;

    local procedure TransferHandymanFields(var ToJobPSPLine: Record KVSPSAJobPSPLine)
    var
        Step: Record KVSPSAStep;
        HandymanSingleInstanceMgt: Codeunit HISHandymanSingleInstanceMgt;
    begin
        if HandymanSingleInstanceMgt.GetHandymanLocation() = '' then
            exit;
        if HandymanSingleInstanceMgt.GetHSID() = 0 then
            exit;

        ToJobPSPLine."Step Code" := HandymanSingleInstanceMgt.GetHandymanLocation();
        ToJobPSPLine.HISHandymanOrderNo := HandymanSingleInstanceMgt.GetHSID();

        Step.SetRange("Job No.", ToJobPSPLine."Job No.");
        Step.SetRange(Code, ToJobPSPLine."Step Code");
        if not Step.FindFirst() then begin
            Step.Init();
            Step."Job No." := ToJobPSPLine."Job No.";
            Step.Code := ToJobPSPLine."Step Code";
            Step.Insert(true);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSACopyPSPTemplateMgmt, KVSPSAOnAfterCopyPSPLineFieldsFromTemplate, '', false, false)]
    local procedure ChangeDatesOnAfterCopyPSPLineFieldsFromTemplate(var ToJobPSPLine: Record KVSPSAJobPSPLine; var FromJobPSPLineTemplate: Record "KVSPSA Job PSP Line Template")
    var
        Job: Record Job;
        HISExtPSAJobPSPLine: Codeunit HISExtPSAJobPSPLine;
        NewEndingDate, NewStartingDate : Date;
    begin
        TransferHandymanFields(ToJobPSPLine);

        ToJobPSPLine."HISPrint Order No. Addition" := FromJobPSPLineTemplate."HISPrint Order No. Addition";
        ToJobPSPLine."HISDiffer. Budget Calculation" := FromJobPSPLineTemplate."HISDiffer. Budget Calculation";
        ToJobPSPLine."Subproject Manager" := FromJobPSPLineTemplate."HISSub-Project Manager";

        if Job.Get(ToJobPSPLine."Job No.") then
            if not JobHasValidStatusForPosting(Job) and (ToJobPSPLine."Work Status" = ToJobPSPLine."Work Status"::"in progress") then
                ToJobPSPLine."Work Status" := ToJobPSPLine."Work Status"::" ";

        ToJobPSPLine.Validate(HISOutlineAgreementPerformance, FromJobPSPLineTemplate.HISOutlineAgreementPerform);

        ToJobPSPLine."Work Status" := FromJobPSPLineTemplate."Work Status";

        if ToJobPSPLine.Type <> ToJobPSPLine.Type::"Work Package" then
            exit;
        NewStartingDate := HISExtPSAJobPSPLine.GetStartingDate(ToJobPSPLine);
        NewEndingDate := HISExtPSAJobPSPLine.GetEndingDate(ToJobPSPLine);
        if (NewStartingDate = ToJobPSPLine."Starting Date") and
            (NewEndingDate = ToJobPSPLine."Ending Date")
        then
            exit;

        ToJobPSPLine."Starting Date" := NewStartingDate;
        ToJobPSPLine."Ending Date" := NewEndingDate;
        ToJobPSPLine.Validate("Ending Date");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSACopyPSPTemplateMgmt, KVSPSAOnAfterCopyBudgetLineFieldsFromTemplate, '', false, false)]
    local procedure SetAdditionalFieldsOnAfterCopyBudgetLineFieldsFromTemplate(var FromJobBudgetLineTemplate: Record "KVSPSA Job BudgetLine Template"; var ToJobBudgetLine: Record "KVSPSA Job Budget Line")
    begin
        ToJobBudgetLine."HISBudget Calculation" := FromJobBudgetLineTemplate."HISBudget Calculation";
        if FromJobBudgetLineTemplate.HISEffortTypeCode <> '' then
            ToJobBudgetLine.Validate(HISEffortTypeCode, FromJobBudgetLineTemplate.HISEffortTypeCode);
        if FromJobBudgetLineTemplate."HISPurchase By Vendor" <> '' then
            ToJobBudgetLine.Validate("Purchase By Vendor", FromJobBudgetLineTemplate."HISPurchase By Vendor");
        if FromJobBudgetLineTemplate."HISDirect Unit Cost (LCY)" <> 0 then
            ToJobBudgetLine.Validate("Direct Unit Cost (LCY)", FromJobBudgetLineTemplate."HISDirect Unit Cost (LCY)");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSACopyPSPTemplateMgmt, KVSPSAOnAfterCopyPSPLineFromTemplate, '', false, false)]
    local procedure SetSalesBudgetBlockedOnAfterCopyPSPLineFromTemplate(var NewJobPSPLine: Record KVSPSAJobPSPLine; var JobPSPLineTemplate: Record "KVSPSA Job PSP Line Template")
    var
    begin
        if NewJobPSPLine."Budget calculation" or
            (NewJobPSPLine.Type <> NewJobPSPLine.Type::"Work Package")
        then
            exit;

        NewJobPSPLine."Sales Budget Blocked" := SetSalesBudgetBlocked(NewJobPSPLine."No.");
        NewJobPSPLine.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSACopyPSPTemplateMgmt, KVSPSAOnBeforeCreatePSP, '', false, false)]
    local procedure SkipCreationOnBeforeCreatePSP(var Job: Record Job; var IsHandled: Boolean; var ShouldBeCreated: Boolean)
    var
        KVSPSAJobBudgetName: Record "KVSPSA Job Budget Name";
        KVSPSAJobPSPHeader: Record KVSPSAJobPSPHeader;
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        if IsHandled and (not ShouldBeCreated) then
            exit;
        KVSPSAJobBudgetName.Get(KVSPSAJobPSPHeader.FindStandardBudget());

        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", Job."No.");
        KVSPSAJobPSPLine.SetRange("Job Budget Name", KVSPSAJobBudgetName.Name);
        KVSPSAJobPSPLine.SetRange("Version No.", '001');
        if not KVSPSAJobPSPLine.IsEmpty then begin
            IsHandled := true;
            ShouldBeCreated := false;
        end;
    end;
}