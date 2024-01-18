codeunit 50600 "ForeCast Budgetline Management"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     50           Created: Forecast Budget Ebene
    //                         154          New Subscriber FillJobInfosInForecastHeaderOnValidateJobNo
    //                                      Prevent Budget line deletion if forecast lines exist
    //                         653          Check negative forecast fiedls


    trigger OnRun()
    begin
    end;

    var
        C_KVS_NoUpdateDetailLine: Label 'There exists related forecast detail lines, which will not be updated manually on change of field %1. Please check manually.';
        C_KVS_NoActivePSPMsg: Label 'There is no active PSP for job %1.';
        C_KVS_NoPSPLineFoundMsg: Label 'For Work Package %1, Phase Code %2, Task Code %3, Step Code %4 no active pspline could be found.';
        C_KVS_ForecastsExistErr: Label 'Budget Line %1 is linked with forecasts, this line must not be deleted.';

    [EventSubscriber(ObjectType::Table, 5026100, 'OnAfterDeleteEvent', '', false, false)]
    local procedure DeleteJobForecastDetailLinesAfterDeleteJobForecastHeader(var Rec: Record "Job Forecast Header"; RunTrigger: Boolean)
    var
        JobForecastDetailLineLoc: Record "Job Forecast Detail Line";
    begin
        if Rec.IsTemporary or
           not RunTrigger
        then begin
            exit;
        end;

        JobForecastDetailLineLoc.Reset;
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", Rec."No.");
        JobForecastDetailLineLoc.DeleteAll(true);
    end;

    [EventSubscriber(ObjectType::Table, 5026101, 'OnAfterDeleteEvent', '', false, false)]
    local procedure DeleteJobForecastDetailLinesAfterDeleteJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
    var
        JobForecastDetailLineLoc: Record "Job Forecast Detail Line";
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        JobForecastDetailLineLoc.Reset;
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", Rec."Job Forecast No.");
        JobForecastDetailLineLoc.SetRange("Job Forecast Line No.", Rec."Line No.");
        JobForecastDetailLineLoc.DeleteAll(true);
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckExistingJobForecastDetailLinesBeforeDeleteBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    var
        JobForecastDetailLineLoc: Record "Job Forecast Detail Line";
    begin
        if RunTrigger then begin
            JobForecastDetailLineLoc.Reset;
            JobForecastDetailLineLoc.SetRange("Job No.", Rec."Job No.");
            JobForecastDetailLineLoc.SetRange("Job Budget Name", Rec."Job Budget Name");
            JobForecastDetailLineLoc.SetRange("PSP Version No.", Rec."Version No.");
            JobForecastDetailLineLoc.SetRange("PSP Line No.", Rec."PSP Line No.");
            JobForecastDetailLineLoc.SetRange("Budget Line No.", Rec."Line No.");
            if not JobForecastDetailLineLoc.IsEmpty then begin
                Error(C_KVS_ForecastsExistErr, Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026101, 'OnBeforeValidateEvent', 'H Forecast', false, false)]
    local procedure CheckLevelOfCalculationBeforeValidateHForecastInJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; CurrFieldNo: Integer)
    begin
        CheckLevelOfCalculationInJobForecastLine(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, 5026101, 'OnBeforeValidateEvent', 'MC Forecast', false, false)]
    local procedure CheckLevelOfCalculationBeforeValidateMCForecastInJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; CurrFieldNo: Integer)
    begin
        CheckLevelOfCalculationInJobForecastLine(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, 5026101, 'OnBeforeValidateEvent', 'Sales Profit Forecast', false, false)]
    local procedure CheckLevelOfCalculationBeforeValidateSalesProfitForecastInJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; CurrFieldNo: Integer)
    begin
        CheckLevelOfCalculationInJobForecastLine(Rec, CurrFieldNo);
    end;

    local procedure CheckLevelOfCalculationInJobForecastLine(var JobForecastLineVar: Record "KVSPSAJob Forecast Line"; CurrFieldNoPar: Integer)
    var
        JobForecastDetailLineLoc: Record "Job Forecast Detail Line";
        FieldLoc: Record "Field";
    begin
        if CurrFieldNoPar = 0 then begin
            exit;
        end;

        JobForecastDetailLineLoc.Reset;
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", JobForecastLineVar."Job Forecast No.");
        JobForecastDetailLineLoc.SetRange("Job Forecast Line No.", JobForecastLineVar."Line No.");
        if JobForecastDetailLineLoc.IsEmpty then begin
            exit;
        end;

        FieldLoc.Get(DATABASE::"Job Forecast Line", CurrFieldNoPar);

        Message(C_KVS_NoUpdateDetailLine, FieldLoc."Field Caption");
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnAfterReleasedForecast', '', false, false)]
    local procedure UpdatePSPLinesOnRelease(var JobForecastHeaderVar: Record "Job Forecast Header")
    var
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
    begin
        if not ExistsActiveJobPSP(JobForecastHeaderVar."Job No.") then begin
            Message(C_KVS_NoActivePSPMsg, JobForecastHeaderVar."Job No.");
            exit;
        end;

        JobForecastLineLoc.Reset;
        JobForecastLineLoc.SetRange("Job Forecast No.", JobForecastHeaderVar."No.");
        JobForecastLineLoc.SetRange(Type, JobForecastLineLoc.Type::"Work Package");
        if not JobForecastLineLoc.FINDSET(FALSE) then begin
            exit;
        end;

        repeat
            UpdatePSPLineFromReleasedForecastLine(JobForecastLineLoc);
        until JobForecastLineLoc.Next = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnAfterReOpenedForecast', '', false, false)]
    local procedure UpdateLastVersionPSPLinesOnReopen(var JobForecastHeaderVar: Record "Job Forecast Header")
    var
        LastReleasedVersionJobForecastHeaderLoc: Record "Job Forecast Header";
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        if not ExistsActiveJobPSP(JobForecastHeaderVar."Job No.") then begin
            Message(C_KVS_NoActivePSPMsg, JobForecastHeaderVar."Job No.");
            exit;
        end;

        LastReleasedVersionJobForecastHeaderLoc.Reset;
        LastReleasedVersionJobForecastHeaderLoc.SetCurrentKey("Job No.", "Forecast Status", "Release Date");
        LastReleasedVersionJobForecastHeaderLoc.SetRange("Job No.", JobForecastHeaderVar."Job No.");
        LastReleasedVersionJobForecastHeaderLoc.SetRange("Forecast Status", LastReleasedVersionJobForecastHeaderLoc."Forecast Status"::Released);
        if LastReleasedVersionJobForecastHeaderLoc.FindLast then begin
            JobForecastLineLoc.Reset;
            JobForecastLineLoc.SetRange("Job Forecast No.", LastReleasedVersionJobForecastHeaderLoc."No.");
            JobForecastLineLoc.SetRange(Type, JobForecastLineLoc.Type::"Work Package");
            if not JobForecastLineLoc.FINDSET(FALSE) then begin
                exit;
            end;

            repeat
                UpdatePSPLineFromReleasedForecastLine(JobForecastLineLoc);
            until JobForecastLineLoc.Next = 0;
        end else begin
            PSAJobPSPLineLoc.Reset;
            PSAJobPSPLineLoc.SetRange("Job No.", JobForecastHeaderVar."Job No.");
            PSAJobPSPLineLoc.SetRange(Active, true);
            if PSAJobPSPLineLoc.FINDSET(FALSE) then begin
                repeat
                    PSAJobPSPLineLoc."Quantity FC" := 0;
                    PSAJobPSPLineLoc."Total Cost (LCY) FC" := 0;
                    PSAJobPSPLineLoc."Total Price (LCY) FC" := 0;
                    PSAJobPSPLineLoc."Job Progress %" := 0;
                    PSAJobPSPLineLoc."FC Overhead Level 1 (LCY)" := 0;
                    PSAJobPSPLineLoc."FC Overhead Level 2 (LCY)" := 0;
                    PSAJobPSPLineLoc."FC Administration Oh. (LCY)" := 0;
                    PSAJobPSPLineLoc."FC Sales Overhead (LCY)" := 0;
                    PSAJobPSPLineLoc."FC Risk Overhead (LCY)" := 0;
                    PSAJobPSPLineLoc."FC Interest Overhead (LCY)" := 0;
                    PSAJobPSPLineLoc."FC Total Cost with Oh. (LCY)" := 0;
                    PSAJobPSPLineLoc.Modify(false);
                until PSAJobPSPLineLoc.Next = 0;
            end;
        end;
    end;

    local procedure UpdatePSPLineFromReleasedForecastLine(JobForecastLinePar: Record "KVSPSAJob Forecast Line")
    var
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        if not FindPSPLineForForeCastLine(JobForecastLinePar, PSAJobPSPLineLoc) then begin
            Message(C_KVS_NoPSPLineFoundMsg, JobForecastLinePar."Work Package Code", JobForecastLinePar."Phase Code", JobForecastLinePar."Task Code", JobForecastLinePar."Step Code");
            exit;
        end;

        PSAJobPSPLineLoc."Quantity FC" := JobForecastLinePar."H EAC";
        PSAJobPSPLineLoc."Total Cost (LCY) FC" := JobForecastLinePar."Total EAC";
        PSAJobPSPLineLoc."Total Price (LCY) FC" := JobForecastLinePar."Sales Profit EAC";
        if PSAJobPSPLineLoc."Total Cost (LCY) FC" = 0 then begin
            PSAJobPSPLineLoc."Job Progress %" := 0;
        end else begin
            PSAJobPSPLineLoc."Job Progress %" := Round(PSAJobPSPLineLoc."Usage Total Cost (LCY)" / PSAJobPSPLineLoc."Total Cost (LCY) FC" * 100, 0.01);
        end;
        PSAJobPSPLineLoc."FC Overhead Level 1 (LCY)" := JobForecastLinePar."FC Overhead Level 1 (LCY)";
        PSAJobPSPLineLoc."FC Overhead Level 2 (LCY)" := JobForecastLinePar."FC Overhead Level 2 (LCY)";
        PSAJobPSPLineLoc."FC Administration Oh. (LCY)" := JobForecastLinePar."FC Administration Oh. (LCY)";
        PSAJobPSPLineLoc."FC Sales Overhead (LCY)" := JobForecastLinePar."FC Sales Overhead (LCY)";
        PSAJobPSPLineLoc."FC Risk Overhead (LCY)" := JobForecastLinePar."FC Risk Overhead (LCY)";
        PSAJobPSPLineLoc."FC Interest Overhead (LCY)" := JobForecastLinePar."FC Interest Overhead (LCY)";
        PSAJobPSPLineLoc."FC Total Cost with Oh. (LCY)" := JobForecastLinePar."FC Total Cost with Oh. (LCY)";

        PSAJobPSPLineLoc.Modify(false);
    end;

    local procedure ExistsActiveJobPSP(JobNoPar: Code[20]): Boolean
    var
        PSAJobPSPHeaderLoc: Record "PSA Job PSP-Header";
    begin
        if JobNoPar = '' then begin
            exit(false);
        end;
        PSAJobPSPHeaderLoc.Reset;
        PSAJobPSPHeaderLoc.SetRange("Job No.", JobNoPar);
        PSAJobPSPHeaderLoc.SetRange(Active, true);
        exit(not PSAJobPSPHeaderLoc.IsEmpty);
    end;

    local procedure FindPSPLineForForeCastLine(JobForecastLinePar: Record "KVSPSAJob Forecast Line"; var PSAJobPSPLineVar: Record KVSPSAJobPSPLine): Boolean
    begin
        PSAJobPSPLineVar.Reset;
        PSAJobPSPLineVar.SetAutoCalcFields(PSAJobPSPLineVar."Usage Total Cost (LCY)");
        PSAJobPSPLineVar.SetRange("Job No.", JobForecastLinePar."Job No.");
        PSAJobPSPLineVar.SetRange(Active, true);
        PSAJobPSPLineVar.SetRange(Type, PSAJobPSPLineVar.Type::"Work Package");
        PSAJobPSPLineVar.SetRange("No.", JobForecastLinePar."Work Package Code");
        PSAJobPSPLineVar.SetRange("Phase Code", JobForecastLinePar."Phase Code");
        PSAJobPSPLineVar.SetRange("Task Code", JobForecastLinePar."Task Code");
        PSAJobPSPLineVar.SetRange("Step Code", JobForecastLinePar."Step Code");
        exit(PSAJobPSPLineVar.FindFirst);
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnBeforeInsertJobForecastLineFromPSPLine', '', false, false)]
    local procedure FillDimensionsBeforeInsertJobForecastLineFromPSPLine(var JobForecastLineVar: Record "KVSPSAJob Forecast Line"; var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    begin
        JobForecastLineVar."Shortcut Dimension 1 Code" := PSAJobPSPLineVar."Shortcut Dimension 1 Code";
        JobForecastLineVar."Shortcut Dimension 2 Code" := PSAJobPSPLineVar."Shortcut Dimension 2 Code";
    end;

    [EventSubscriber(ObjectType::Table, 5026100, 'OnAfterValidateEvent', 'Job No.', false, false)]
    local procedure FillJobInfosInForecastHeaderOnValidateJobNo(var Rec: Record "Job Forecast Header"; var xRec: Record "Job Forecast Header"; CurrFieldNo: Integer)
    var
        JobLoc: Record Job;
    begin
        with Rec do begin
            if "Job No." = '' then begin
                "Job Responsibility Center" := '';
                "Job Person Responsible" := '';
                "Job Person Responsible Subst." := '';
            end else begin
                JobLoc.Get("Job No.");
                "Job Responsibility Center" := JobLoc."Responsibility Center";
                "Job Person Responsible" := JobLoc."Person Responsible";
                "Job Person Responsible Subst." := JobLoc."Person Responsible Substitute";
            end;
            CalcFields("Job Responsible Name", "Job Responsible Subst. Name");
        end;
    end;

    [EventSubscriber(ObjectType::Table, 50600, 'OnBeforeValidateEvent', 'Sales Profit Forecast', false, false)]
    local procedure CheckNegValueOnBeforeValidateSalesProfitForecast(var Rec: Record "Job Forecast Detail Line"; var xRec: Record "Job Forecast Detail Line"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;
        if Rec."Sales Profit Forecast" < 0 then begin
            CheckNegativeValue;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 50600, 'OnBeforeValidateEvent', 'MC Forecast', false, false)]
    local procedure CheckNegValueOnBeforeValidateMCForecast(var Rec: Record "Job Forecast Detail Line"; var xRec: Record "Job Forecast Detail Line"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;
        if Rec."MC Forecast" < 0 then begin
            CheckNegativeValue;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 50600, 'OnBeforeValidateEvent', 'H Forecast', false, false)]
    local procedure CheckNegValueOnBeforeValidateHForecast(var Rec: Record "Job Forecast Detail Line"; var xRec: Record "Job Forecast Detail Line"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;
        if Rec."H Forecast" < 0 then begin
            CheckNegativeValue;
        end;
    end;

    local procedure CheckNegativeValue()
    var
        JobSetupLoc: Record "Jobs Setup";
    begin
        JobSetupLoc.Get;
        JobSetupLoc.TestField("Allow Neg. Values in Forecast", true);
    end;
}

