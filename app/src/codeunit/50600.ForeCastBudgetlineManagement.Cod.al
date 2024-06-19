#pragma warning disable AL0432 // RollingPlanning
codeunit 50600 "ForeCast Budgetline Management"
#pragma warning restore AL0432
{
    var
        C_KVS_ForecastsExistErr: Label 'Budget Line %1 is linked with forecasts, this line must not be deleted.';
        C_KVS_NoActivePSPMsg: Label 'There is no active PSP for job %1.';

#pragma warning disable AL0432 // RollingPlanning
    local procedure CheckLevelOfCalculationInJobForecastLine(var KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line"; CurrFieldNumber: Integer)
#pragma warning restore AL0432
    var
        Field: Record "Field";
        JobForecastDetailLine: Record HISJobForecastDetailLine;
        NoUpdateDetailLineMsg: Label 'There exists related forecast detail lines, which will not be updated manually on change of field %1. Please check manually.';
    begin
        if CurrFieldNumber = 0 then
            exit;

        JobForecastDetailLine.Reset();
        JobForecastDetailLine.SetRange("Job Forecast No.", KVSPSAJobForecastLine."Job Forecast No.");
        JobForecastDetailLine.SetRange("Job Forecast Line No.", KVSPSAJobForecastLine."Line No.");
        if JobForecastDetailLine.IsEmpty then
            exit;

#pragma warning disable AL0432 // RollingPlanning
        Field.Get(Database::"KVSPSAJob Forecast Line", CurrFieldNumber);
#pragma warning restore AL0432
        Message(NoUpdateDetailLineMsg, Field."Field Caption");
    end;

    local procedure CheckNegativeValue()
    var
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        JobsSetup.TestField("HISAllowNegValues in Forecast", true);
    end;

    local procedure ExistsActiveJobPSP(JobNo: Code[20]): Boolean
    var
        KVSPSAJobPSPHeader: Record KVSPSAJobPSPHeader;
    begin
        if JobNo = '' then
            exit(false);
        KVSPSAJobPSPHeader.Reset();
        KVSPSAJobPSPHeader.SetRange("Job No.", JobNo);
        KVSPSAJobPSPHeader.SetRange(Active, true);
        exit(not KVSPSAJobPSPHeader.IsEmpty);
    end;

#pragma warning disable AL0432 // RollingPlanning
    local procedure FindPSPLineForForeCastLine(KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line"; var KVSPSAJobPSPLine: Record KVSPSAJobPSPLine): Boolean
#pragma warning restore AL0432
    begin
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetAutoCalcFields(KVSPSAJobPSPLine."Usage Total Cost (LCY)");
        KVSPSAJobPSPLine.SetRange("Job No.", KVSPSAJobForecastLine."Job No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange(Type, KVSPSAJobPSPLine.Type::"Work Package");
        KVSPSAJobPSPLine.SetRange("No.", KVSPSAJobForecastLine."Work Package Code");
        KVSPSAJobPSPLine.SetRange("Phase Code", KVSPSAJobForecastLine."Phase Code");
        KVSPSAJobPSPLine.SetRange("Task Code", KVSPSAJobForecastLine."Task Code");
        KVSPSAJobPSPLine.SetRange("Step Code", KVSPSAJobForecastLine."Step Code");
        exit(KVSPSAJobPSPLine.FindFirst());
    end;

#pragma warning disable AL0432 // RollingPlanning
    local procedure UpdatePSPLineFromReleasedForecastLine(KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432    
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
        NoPSPLineFoundMsg: Label 'For Work Package %1, Phase Code %2, Task Code %3, Step Code %4 no active pspline could be found.';
    begin
        if not FindPSPLineForForeCastLine(KVSPSAJobForecastLine, KVSPSAJobPSPLine) then begin
            Message(NoPSPLineFoundMsg, KVSPSAJobForecastLine."Work Package Code", KVSPSAJobForecastLine."Phase Code", KVSPSAJobForecastLine."Task Code", KVSPSAJobForecastLine."Step Code");
            exit;
        end;

        KVSPSAJobPSPLine.HISQuantityFC := KVSPSAJobForecastLine."H EAC";
        KVSPSAJobPSPLine.HISTotalCostLCYFC := KVSPSAJobForecastLine."Total EAC";
        KVSPSAJobPSPLine.HISTotalPriceLCYFC := KVSPSAJobForecastLine."Sales Profit EAC";
        if KVSPSAJobPSPLine.HISTotalCostLCYFC = 0 then
            KVSPSAJobPSPLine."Job Progress %" := 0
        else
            KVSPSAJobPSPLine."Job Progress %" := Round(KVSPSAJobPSPLine."Usage Total Cost (LCY)" / KVSPSAJobPSPLine.HISTotalCostLCYFC * 100, 0.01);
#pragma warning disable AL0432 // RollingPlanning
        KVSPSAJobPSPLine.HISFCOverheadLevel1LCY := KVSPSAJobForecastLine.HISFCOverheadLevel1LCY;
        KVSPSAJobPSPLine.HISFCOverheadLevel2LCY := KVSPSAJobForecastLine.HISFCOverheadLevel2LCY;
        KVSPSAJobPSPLine.HISFCAdministrationOhLCY := KVSPSAJobForecastLine.HISFCAdministrationOhLCY;
        KVSPSAJobPSPLine.HISFCSalesOverheadLCY := KVSPSAJobForecastLine.HISFCSalesOverheadLCY;
        KVSPSAJobPSPLine.HISFCRiskOverheadLCY := KVSPSAJobForecastLine.HISFCRiskOverheadLCY;
        KVSPSAJobPSPLine.HISFCInterestOverheadLCY := KVSPSAJobForecastLine.HISFCInterestOverheadLCY;
        KVSPSAJobPSPLine.HISFCTotalCostWithOverheadLCY := KVSPSAJobForecastLine.HISFCTotalCostWithOhLCY;
#pragma warning restore AL0432
        KVSPSAJobPSPLine.Modify(false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", OnBeforeDeleteEvent, '', false, false)]
    local procedure CheckExistingJobForecastDetailLinesBeforeDeleteBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    var
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
    begin
        if RunTrigger then begin
            JobForecastDetailLineLoc.Reset();
            JobForecastDetailLineLoc.SetRange("Job No.", Rec."Job No.");
            JobForecastDetailLineLoc.SetRange("Job Budget Name", Rec."Job Budget Name");
            JobForecastDetailLineLoc.SetRange("PSP Version No.", Rec."Version No.");
            JobForecastDetailLineLoc.SetRange("PSP Line No.", Rec."PSP Line No.");
            JobForecastDetailLineLoc.SetRange("Budget Line No.", Rec."Line No.");
            if not JobForecastDetailLineLoc.IsEmpty then
                Error(C_KVS_ForecastsExistErr, Rec.GetLineNoAndUniquePos());
        end;
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeValidateEvent, "H Forecast", false, false)]
    local procedure CheckLevelOfCalculationBeforeValidateHForecastInJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; CurrFieldNo: Integer)
#pragma warning restore AL0432    
    begin
        CheckLevelOfCalculationInJobForecastLine(Rec, CurrFieldNo);
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeValidateEvent, "MC Forecast", false, false)]
    local procedure CheckLevelOfCalculationBeforeValidateMCForecastInJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; CurrFieldNo: Integer)
#pragma warning restore AL0432
    begin
        CheckLevelOfCalculationInJobForecastLine(Rec, CurrFieldNo);
    end;
#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeValidateEvent, "Sales Profit Forecast", false, false)]
    local procedure CheckLevelOfCalculationBeforeValidateSalesProfitForecastInJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; CurrFieldNo: Integer)
#pragma warning restore AL0432
    begin
        CheckLevelOfCalculationInJobForecastLine(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::HISJobForecastDetailLine, OnBeforeValidateEvent, "H Forecast", false, false)]
    local procedure CheckNegValueOnBeforeValidateHForecast(var Rec: Record HISJobForecastDetailLine; var xRec: Record HISJobForecastDetailLine; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then
            exit;
        if Rec."H Forecast" < 0 then
            CheckNegativeValue();
    end;

    [EventSubscriber(ObjectType::Table, Database::HISJobForecastDetailLine, OnBeforeValidateEvent, "MC Forecast", false, false)]
    local procedure CheckNegValueOnBeforeValidateMCForecast(var Rec: Record HISJobForecastDetailLine; var xRec: Record HISJobForecastDetailLine; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then
            exit;
        if Rec."MC Forecast" < 0 then
            CheckNegativeValue();
    end;

    [EventSubscriber(ObjectType::Table, Database::HISJobForecastDetailLine, OnBeforeValidateEvent, "Sales Profit Forecast", false, false)]
    local procedure CheckNegValueOnBeforeValidateSalesProfitForecast(var Rec: Record HISJobForecastDetailLine; var xRec: Record HISJobForecastDetailLine; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then
            exit;
        if Rec."Sales Profit Forecast" < 0 then
            CheckNegativeValue();
    end;
#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Header", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteJobForecastDetailLinesAfterDeleteJobForecastHeader(var Rec: Record "KVSPSAJob Forecast Header"; RunTrigger: Boolean)
#pragma warning restore AL0432
    var
        JobForecastDetailLine: Record HISJobForecastDetailLine;
    begin
        if Rec.IsTemporary or
           not RunTrigger
        then
            exit;

        JobForecastDetailLine.Reset();
        JobForecastDetailLine.SetRange("Job Forecast No.", Rec."No.");
        JobForecastDetailLine.DeleteAll(true);
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteJobForecastDetailLinesAfterDeleteJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
#pragma warning restore AL0432
    var
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
    begin
        if Rec.IsTemporary then
            exit;

        JobForecastDetailLineLoc.Reset();
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", Rec."Job Forecast No.");
        JobForecastDetailLineLoc.SetRange("Job Forecast Line No.", Rec."Line No.");
        JobForecastDetailLineLoc.DeleteAll(true);
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeInsertJobForecastLineFromPSPLine, '', false, false)]
    local procedure FillDimensionsBeforeInsertJobForecastLineFromPSPLine(var JobForecastLine: Record "KVSPSAJob Forecast Line"; var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobForecastLine."HISShortcut Dimension 1 Code" := JobPSPLine."Shortcut Dimension 1 Code";
        JobForecastLine."HISShortcut Dimension 2 Code" := JobPSPLine."Shortcut Dimension 2 Code";
    end;
#pragma warning restore AL0432

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Header", OnAfterValidateEvent, "Job No.", false, false)]
    local procedure FillJobInfosInForecastHeaderOnValidateJobNo(var Rec: Record "KVSPSAJob Forecast Header"; var xRec: Record "KVSPSAJob Forecast Header"; CurrFieldNo: Integer)
    var
        Job: Record Job;
    begin
        if Rec."Job No." = '' then begin
            Rec.HISJobResponsibilityCenter := '';
            Rec.HISJobPersonResponsible := '';
            Rec.HISJobPersonResponsibleSubst := '';
        end else begin
            Job.Get(Rec."Job No.");
            Rec.HISJobResponsibilityCenter := Job."KVSPSAResponsibility Center";
            Rec.HISJobPersonResponsible := Job."Person Responsible";
            Rec.HISJobPersonResponsibleSubst := Job.KVSPSAPersonResponsibleSubstit;
        end;
        Rec.CalcFields(Rec.HISJobResponsibleName, Rec."HISJob Responsible Subst. Name");
    end;
#pragma warning restore AL0432

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterReOpenedForecast, '', false, false)]
    local procedure UpdateLastVersionPSPLinesOnReopen(var JobForecastHeader: Record "KVSPSAJob Forecast Header")
    var
        LastReleasedVersionKVSPSAJobForecastHeader: Record "KVSPSAJob Forecast Header";
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432 
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        if not ExistsActiveJobPSP(JobForecastHeader."Job No.") then begin
            Message(C_KVS_NoActivePSPMsg, JobForecastHeader."Job No.");
            exit;
        end;

        LastReleasedVersionKVSPSAJobForecastHeader.Reset();
        LastReleasedVersionKVSPSAJobForecastHeader.SetCurrentKey("Job No.", "Forecast Status", "Release Date");
        LastReleasedVersionKVSPSAJobForecastHeader.SetRange("Job No.", JobForecastHeader."Job No.");
        LastReleasedVersionKVSPSAJobForecastHeader.SetRange("Forecast Status", LastReleasedVersionKVSPSAJobForecastHeader."Forecast Status"::Released);
        if LastReleasedVersionKVSPSAJobForecastHeader.FindLast() then begin
            KVSPSAJobForecastLine.Reset();
            KVSPSAJobForecastLine.SetRange("Job Forecast No.", LastReleasedVersionKVSPSAJobForecastHeader."No.");
            KVSPSAJobForecastLine.SetRange(Type, KVSPSAJobForecastLine.Type::"Work Package");
            if not KVSPSAJobForecastLine.FindSet(false) then
                exit;

            repeat
                UpdatePSPLineFromReleasedForecastLine(KVSPSAJobForecastLine);
            until KVSPSAJobForecastLine.Next() = 0;
        end else begin
            KVSPSAJobPSPLine.Reset();
            KVSPSAJobPSPLine.SetRange("Job No.", JobForecastHeader."Job No.");
            KVSPSAJobPSPLine.SetRange(Active, true);
            if KVSPSAJobPSPLine.FindSet(false) then
                repeat
                    KVSPSAJobPSPLine.HISQuantityFC := 0;
                    KVSPSAJobPSPLine.HISTotalCostLCYFC := 0;
                    KVSPSAJobPSPLine.HISTotalPriceLCYFC := 0;
                    KVSPSAJobPSPLine."Job Progress %" := 0;
                    KVSPSAJobPSPLine.HISFCOverheadLevel1LCY := 0;
                    KVSPSAJobPSPLine.HISFCOverheadLevel2LCY := 0;
                    KVSPSAJobPSPLine.HISFCAdministrationOhLCY := 0;
                    KVSPSAJobPSPLine.HISFCSalesOverheadLCY := 0;
                    KVSPSAJobPSPLine.HISFCRiskOverheadLCY := 0;
                    KVSPSAJobPSPLine.HISFCInterestOverheadLCY := 0;
                    KVSPSAJobPSPLine.HISFCTotalCostWithOverheadLCY := 0;
                    KVSPSAJobPSPLine.Modify(false);
                until KVSPSAJobPSPLine.Next() = 0;
        end;
    end;

#pragma warning disable AL0432 // RollingPlanning
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterReleasedForecast, '', false, false)]
    local procedure UpdatePSPLinesOnRelease(var JobForecastHeader: Record "KVSPSAJob Forecast Header")
    var
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        if not ExistsActiveJobPSP(JobForecastHeader."Job No.") then begin
            Message(C_KVS_NoActivePSPMsg, JobForecastHeader."Job No.");
            exit;
        end;

        KVSPSAJobForecastLine.Reset();
        KVSPSAJobForecastLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
        KVSPSAJobForecastLine.SetRange(Type, KVSPSAJobForecastLine.Type::"Work Package");
        if not KVSPSAJobForecastLine.FindSet(false) then
            exit;

        repeat
            UpdatePSPLineFromReleasedForecastLine(KVSPSAJobForecastLine);
        until KVSPSAJobForecastLine.Next() = 0;
    end;
}