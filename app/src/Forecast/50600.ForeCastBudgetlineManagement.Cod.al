#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
codeunit 50600 "ForeCast Budgetline Management"
{
    var
        C_KVS_ForecastsExistErr: Label 'Budget Line %1 is linked with forecasts, this line must not be deleted.';
        C_KVS_NoActivePSPMsg: Label 'There is no active PSP for job %1.';
        C_KVS_NoPSPLineFoundMsg: Label 'For Work Package %1, Phase Code %2, Task Code %3, Step Code %4 no active pspline could be found.';
        C_KVS_NoUpdateDetailLine: Label 'There exists related forecast detail lines, which will not be updated manually on change of field %1. Please check manually.';

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Header", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteJobForecastDetailLinesAfterDeleteJobForecastHeader(var Rec: Record "KVSPSAJob Forecast Header"; RunTrigger: Boolean)
    var
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
    begin
        if Rec.IsTemporary or
           not RunTrigger
        then
            exit;

        JobForecastDetailLineLoc.Reset();
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", Rec."No.");
        JobForecastDetailLineLoc.DeleteAll(true);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteJobForecastDetailLinesAfterDeleteJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
    var
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
    begin
        if Rec.IsTemporary then
            exit;

        JobForecastDetailLineLoc.Reset();
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", Rec."Job Forecast No.");
        JobForecastDetailLineLoc.SetRange("Job Forecast Line No.", Rec."Line No.");
        JobForecastDetailLineLoc.DeleteAll(true);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", OnBeforeDeleteEvent, '', false, false)]
    local procedure CheckExistingJobForecastDetailLinesBeforeDeleteBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    var
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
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

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeValidateEvent, "H Forecast", false, false)]
    local procedure CheckLevelOfCalculationBeforeValidateHForecastInJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; CurrFieldNo: Integer)
    begin
        CheckLevelOfCalculationInJobForecastLine(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeValidateEvent, "MC Forecast", false, false)]
    local procedure CheckLevelOfCalculationBeforeValidateMCForecastInJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; CurrFieldNo: Integer)
    begin
        CheckLevelOfCalculationInJobForecastLine(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeValidateEvent, "Sales Profit Forecast", false, false)]
    local procedure CheckLevelOfCalculationBeforeValidateSalesProfitForecastInJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; CurrFieldNo: Integer)
    begin
        CheckLevelOfCalculationInJobForecastLine(Rec, CurrFieldNo);
    end;

    local procedure CheckLevelOfCalculationInJobForecastLine(var JobForecastLineVar: Record "KVSPSAJob Forecast Line"; CurrFieldNoPar: Integer)
    var
        FieldLoc: Record "Field";
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
    begin
        if CurrFieldNoPar = 0 then
            exit;

        JobForecastDetailLineLoc.Reset();
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", JobForecastLineVar."Job Forecast No.");
        JobForecastDetailLineLoc.SetRange("Job Forecast Line No.", JobForecastLineVar."Line No.");
        if JobForecastDetailLineLoc.IsEmpty then
            exit;

        FieldLoc.Get(Database::"KVSPSAJob Forecast Line", CurrFieldNoPar);

        Message(C_KVS_NoUpdateDetailLine, FieldLoc."Field Caption");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterReleasedForecast, '', false, false)]
    local procedure UpdatePSPLinesOnRelease(var JobForecastHeader: Record "KVSPSAJob Forecast Header")
    var
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
    begin
        if not ExistsActiveJobPSP(JobForecastHeader."Job No.") then begin
            Message(C_KVS_NoActivePSPMsg, JobForecastHeader."Job No.");
            exit;
        end;

        JobForecastLineLoc.Reset();
        JobForecastLineLoc.SetRange("Job Forecast No.", JobForecastHeader."No.");
        JobForecastLineLoc.SetRange(Type, JobForecastLineLoc.Type::"Work Package");
        if not JobForecastLineLoc.FindSet(false) then
            exit;

        repeat
            UpdatePSPLineFromReleasedForecastLine(JobForecastLineLoc);
        until JobForecastLineLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterReOpenedForecast, '', false, false)]
    local procedure UpdateLastVersionPSPLinesOnReopen(var JobForecastHeader: Record "KVSPSAJob Forecast Header")
    var
        LastReleasedVersionKVSPSAJobForecastHeader: Record "KVSPSAJob Forecast Header";
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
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

    local procedure UpdatePSPLineFromReleasedForecastLine(KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line")
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        if not FindPSPLineForForeCastLine(KVSPSAJobForecastLine, KVSPSAJobPSPLine) then begin
            Message(C_KVS_NoPSPLineFoundMsg, KVSPSAJobForecastLine."Work Package Code", KVSPSAJobForecastLine."Phase Code", KVSPSAJobForecastLine."Task Code", KVSPSAJobForecastLine."Step Code");
            exit;
        end;

        KVSPSAJobPSPLine.HISQuantityFC := KVSPSAJobForecastLine."H EAC";
        KVSPSAJobPSPLine.HISTotalCostLCYFC := KVSPSAJobForecastLine."Total EAC";
        KVSPSAJobPSPLine.HISTotalPriceLCYFC := KVSPSAJobForecastLine."Sales Profit EAC";
        if KVSPSAJobPSPLine.HISTotalCostLCYFC = 0 then
            KVSPSAJobPSPLine."Job Progress %" := 0
        else
            KVSPSAJobPSPLine."Job Progress %" := Round(KVSPSAJobPSPLine."Usage Total Cost (LCY)" / KVSPSAJobPSPLine.HISTotalCostLCYFC * 100, 0.01);
        KVSPSAJobPSPLine.HISFCOverheadLevel1LCY := KVSPSAJobForecastLine."HISFC Overhead Level 1 (LCY)";
        KVSPSAJobPSPLine.HISFCOverheadLevel2LCY := KVSPSAJobForecastLine."HISFC Overhead Level 2 (LCY)";
        KVSPSAJobPSPLine.HISFCAdministrationOhLCY := KVSPSAJobForecastLine."HISFC Administration Oh. (LCY)";
        KVSPSAJobPSPLine.HISFCSalesOverheadLCY := KVSPSAJobForecastLine."HISFC Sales Overhead (LCY)";
        KVSPSAJobPSPLine.HISFCRiskOverheadLCY := KVSPSAJobForecastLine."HISFC Risk Overhead (LCY)";
        KVSPSAJobPSPLine.HISFCInterestOverheadLCY := KVSPSAJobForecastLine."HISFC Interest Overhead (LCY)";
        KVSPSAJobPSPLine.HISFCTotalCostWithOverheadLCY := KVSPSAJobForecastLine."HISFCTotalCostwithOh(LCY)";

        KVSPSAJobPSPLine.Modify(false);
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

    local procedure FindPSPLineForForeCastLine(KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line"; var KVSPSAJobPSPLine: Record KVSPSAJobPSPLine): Boolean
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeInsertJobForecastLineFromPSPLine, '', false, false)]
    local procedure FillDimensionsBeforeInsertJobForecastLineFromPSPLine(var JobForecastLine: Record "KVSPSAJob Forecast Line"; var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobForecastLine."HISShortcut Dimension 1 Code" := JobPSPLine."Shortcut Dimension 1 Code";
        JobForecastLine."HISShortcut Dimension 2 Code" := JobPSPLine."Shortcut Dimension 2 Code";
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Header", OnAfterValidateEvent, "Job No.", false, false)]
    local procedure FillJobInfosInForecastHeaderOnValidateJobNo(var Rec: Record "KVSPSAJob Forecast Header"; var xRec: Record "KVSPSAJob Forecast Header"; CurrFieldNo: Integer)
    var
        JobLoc: Record Job;
    begin
        if Rec."Job No." = '' then begin
            Rec."HISJob Responsibility Center" := '';
            Rec."HISJob Person Responsible" := '';
            Rec.HISJobPersonResponsibleSubst := '';
        end else begin
            JobLoc.Get(Rec."Job No.");
            Rec."HISJob Responsibility Center" := JobLoc."KVSPSAResponsibility Center";
            Rec."HISJob Person Responsible" := JobLoc."Person Responsible";
            Rec.HISJobPersonResponsibleSubst := JobLoc.KVSPSAPersonResponsibleSubstit;
        end;
        Rec.CalcFields(Rec."HISJob Responsible Name", Rec."HISJob Responsible Subst. Name");
    end;

    [EventSubscriber(ObjectType::Table, Database::"HISJob Forecast Detail Line", OnBeforeValidateEvent, "Sales Profit Forecast", false, false)]
    local procedure CheckNegValueOnBeforeValidateSalesProfitForecast(var Rec: Record "HISJob Forecast Detail Line"; var xRec: Record "HISJob Forecast Detail Line"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then
            exit;
        if Rec."Sales Profit Forecast" < 0 then
            CheckNegativeValue();
    end;

    [EventSubscriber(ObjectType::Table, Database::"HISJob Forecast Detail Line", OnBeforeValidateEvent, "MC Forecast", false, false)]
    local procedure CheckNegValueOnBeforeValidateMCForecast(var Rec: Record "HISJob Forecast Detail Line"; var xRec: Record "HISJob Forecast Detail Line"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then
            exit;
        if Rec."MC Forecast" < 0 then
            CheckNegativeValue();
    end;

    [EventSubscriber(ObjectType::Table, Database::"HISJob Forecast Detail Line", OnBeforeValidateEvent, "H Forecast", false, false)]
    local procedure CheckNegValueOnBeforeValidateHForecast(var Rec: Record "HISJob Forecast Detail Line"; var xRec: Record "HISJob Forecast Detail Line"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then
            exit;
        if Rec."H Forecast" < 0 then
            CheckNegativeValue();
    end;

    local procedure CheckNegativeValue()
    var
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        JobsSetup.TestField("HISAllowNegValues in Forecast", true);
    end;
}
#pragma warning restore AL0432