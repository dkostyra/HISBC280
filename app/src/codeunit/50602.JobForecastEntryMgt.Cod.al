#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
codeunit 50602 "HISJob Forecast Entry Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     54/50        On Release of Forecast, Job Forecast entries will be created.

    Permissions = tabledata HISJobForecastEntry = rimd;

    var
        NextEntryNo: Integer;

    local procedure CreateJobAccEntryFromBudgetEntry(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header"; var JobForecastDetailLineVar: Record HISJobForecastDetailLine)
    var
        JobForecastEntryLoc: Record HISJobForecastEntry;
        HISConvertEnum: Codeunit HISConvertEnum;
    begin
        JobForecastEntryLoc.Init();
        JobForecastEntryLoc."Entry No." := NextEntryNo;
        NextEntryNo := NextEntryNo + 1;
        JobForecastEntryLoc."Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
        JobForecastEntryLoc."Job No." := JobForecastDetailLineVar."Job No.";
        JobForecastEntryLoc.Type := HISConvertEnum.ConvertFromBudgetLineTypeToHIsForecastEntryType(JobForecastDetailLineVar.Type);
        JobForecastEntryLoc."No." := JobForecastDetailLineVar."No.";
        JobForecastEntryLoc."Total EAC" := JobForecastDetailLineVar."H EAC";
        JobForecastEntryLoc."Shortcut Dimension 1 Code" := JobForecastDetailLineVar."Shortcut Dimension 1 Code";
        JobForecastEntryLoc."Shortcut Dimension 2 Code" := JobForecastDetailLineVar."Shortcut Dimension 2 Code";
        JobForecastEntryLoc."Dimension Set ID" := JobForecastDetailLineVar."Dimension Set ID";
        JobForecastEntryLoc."Latest Version" := true;
        JobForecastEntryLoc.Date := JobForecastDetailLineVar."Starting Date";
#pragma warning disable AA0139        
        JobForecastEntryLoc."User ID" := UserId;
#pragma warning restore AA0139        
        JobForecastEntryLoc."Release Date" := JobForecastHeaderVar."Release Date";
        JobForecastEntryLoc."Sales Profit EAC" := JobForecastDetailLineVar."Sales Profit EAC";
        JobForecastEntryLoc."Total EAC" := JobForecastDetailLineVar."Total EAC";
        JobForecastEntryLoc."Sales Profit EAC" := JobForecastDetailLineVar."Sales Profit EAC";
        JobForecastEntryLoc."Job Account No." := JobForecastDetailLineVar."Job Account No.";
        JobForecastEntryLoc."Sales Job Account No." := JobForecastDetailLineVar."Sales Job Account No.";
        JobForecastEntryLoc.OverheadLevel1LCY := JobForecastDetailLineVar.FCOverheadLevel1LCY;
        JobForecastEntryLoc.OverheadLevel2LCY := JobForecastDetailLineVar.HISFCOverheadLevel2LCY;
        JobForecastEntryLoc.AdministrationOverheadLCY := JobForecastDetailLineVar.FCAdministrationOhLCY;
        JobForecastEntryLoc.SalesOverheadLCY := JobForecastDetailLineVar.FCSalesOverheadLCY;
        JobForecastEntryLoc.RiskOverheadLCY := JobForecastDetailLineVar.FCRiskOverheadLCY;
        JobForecastEntryLoc.InterestOverheadLCY := JobForecastDetailLineVar.FCInterestOverheadLCY;
        JobForecastEntryLoc.TotalCostWithOverheadLCY := JobForecastDetailLineVar.FCTotalCostWithOhLCY;
        JobForecastEntryLoc.Insert(false);
    end;

    local procedure CreateJobAccEntryFromPSP(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header"; var JobForecastLineVar: Record "KVSPSAJob Forecast Line")
    var
        JobForecastEntryLoc: Record HISJobForecastEntry;
    begin
        JobForecastEntryLoc.Init();
        JobForecastEntryLoc."Entry No." := NextEntryNo;
        NextEntryNo := NextEntryNo + 1;
        JobForecastEntryLoc."Job Forecast No." := JobForecastLineVar."Job Forecast No.";
        JobForecastEntryLoc."Job No." := JobForecastLineVar."Job No.";
        JobForecastEntryLoc.Type := Enum::HISForecastEntryType::WorkPackage;
        JobForecastEntryLoc."No." := JobForecastLineVar."Work Package Code";
        JobForecastEntryLoc."Shortcut Dimension 1 Code" := JobForecastLineVar."HISShortcut Dimension 1 Code";
        JobForecastEntryLoc."Shortcut Dimension 2 Code" := JobForecastLineVar."HISShortcut Dimension 2 Code";
        JobForecastEntryLoc."Latest Version" := true;
        JobForecastEntryLoc.Date := JobForecastLineVar."Starting Date";
#pragma warning disable AA0139        
        JobForecastEntryLoc."User ID" := UserId;
#pragma warning restore AA0139        
        JobForecastEntryLoc."Release Date" := JobForecastHeaderVar."Release Date";
        JobForecastEntryLoc."Sales Profit EAC" := JobForecastLineVar."Sales Profit EAC";
        JobForecastEntryLoc."Total EAC" := JobForecastLineVar."Total EAC";
        JobForecastEntryLoc."Sales Profit EAC" := JobForecastLineVar."Sales Profit EAC";
        JobForecastEntryLoc."Job Account No." := JobForecastLineVar."HISJob Account No.";
        JobForecastEntryLoc."Sales Job Account No." := JobForecastLineVar."HISSales Job Account No.";
        JobForecastEntryLoc.OverheadLevel1LCY := JobForecastLineVar.HISFCOverheadLevel1LCY;
        JobForecastEntryLoc.OverheadLevel2LCY := JobForecastLineVar.HISFCOverheadLevel2LCY;
        JobForecastEntryLoc.AdministrationOverheadLCY := JobForecastLineVar.HISFCAdministrationOhLCY;
        JobForecastEntryLoc.SalesOverheadLCY := JobForecastLineVar.HISFCSalesOverheadLCY;
        JobForecastEntryLoc.RiskOverheadLCY := JobForecastLineVar.HISFCRiskOverheadLCY;
        JobForecastEntryLoc.InterestOverheadLCY := JobForecastLineVar.HISFCInterestOverheadLCY;
        JobForecastEntryLoc.TotalCostWithOverheadLCY := JobForecastLineVar.HISFCTotalCostWithOhLCY;
        JobForecastEntryLoc.Insert(false);
    end;

    local procedure CreateUpdateForecastEntries(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header"; WithReleasePar: Boolean)
    var
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
    begin
        if WithReleasePar then
            DeleteOldEntriesOnANewRelease(JobForecastHeaderVar)
        else begin
            // Last Forecast has already created entries, it should be sufficient to activate them
            UpdateEntriesForecast(JobForecastHeaderVar, true);
            exit;
        end;
        NextEntryNo := GetNextEntyNo();

        JobForecastLineLoc.Reset();
        JobForecastLineLoc.SetRange("Job Forecast No.", JobForecastHeaderVar."No.");
        JobForecastLineLoc.SetRange(Type, JobForecastLineLoc.Type::"Work Package");
        JobForecastLineLoc.SetFilter("Work Package Code", '<>%1', '');
        if JobForecastLineLoc.FindSet(true) then
            repeat
                if JobForecastLineLoc."PSP Calculation" then
                    CreateJobAccEntryFromPSP(JobForecastHeaderVar, JobForecastLineLoc)
                else begin
                    JobForecastDetailLineLoc.Reset();
                    JobForecastDetailLineLoc.SetRange("Job Forecast No.", JobForecastHeaderVar."No.");
                    JobForecastDetailLineLoc.SetRange("Job Forecast Line No.", JobForecastLineLoc."Line No.");
                    if JobForecastDetailLineLoc.FindSet(true) then
                        repeat
                            CreateJobAccEntryFromBudgetEntry(JobForecastHeaderVar, JobForecastDetailLineLoc);
                        until JobForecastDetailLineLoc.Next() = 0;
                end;
            until JobForecastLineLoc.Next() = 0;
    end;

    local procedure DeleteOldEntriesOnANewRelease(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    var
        JobForecastEntryLoc: Record HISJobForecastEntry;
    begin
        JobForecastEntryLoc.Reset();
        JobForecastEntryLoc.SetRange("Job Forecast No.", JobForecastHeaderVar."No.");
        if not JobForecastEntryLoc.IsEmpty then
            JobForecastEntryLoc.DeleteAll(false);
    end;

    local procedure GetNextEntyNo(): Integer
    var
        JobForecastEntryLoc: Record HISJobForecastEntry;
    begin
        JobForecastEntryLoc.Reset();
        JobForecastEntryLoc.LockTable();
        if not JobForecastEntryLoc.FindLast() then
            exit(1);
        exit(JobForecastEntryLoc."Entry No." + 1);
    end;

    local procedure MakeOldEntriesObsolete(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    var
        JobForecastEntryLoc: Record HISJobForecastEntry;
    begin
        JobForecastEntryLoc.Reset();
        JobForecastEntryLoc.SetRange(JobForecastEntryLoc."Job No.", JobForecastHeaderVar."Job No.");
        JobForecastEntryLoc.SetFilter(JobForecastEntryLoc."Job Forecast No.", '<>%1', JobForecastHeaderVar."No.");
        JobForecastEntryLoc.SetRange(JobForecastEntryLoc."Latest Version", true);
        if not JobForecastEntryLoc.IsEmpty then
            JobForecastEntryLoc.ModifyAll(JobForecastEntryLoc."Latest Version", false);
    end;

    local procedure ReactivateLatestVersion(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    var
        LastJobForecastHeader: Record "KVSPSAJob Forecast Header";
    begin
        UpdateEntriesForReopenedForecast(JobForecastHeaderVar);

        LastJobForecastHeader.Reset();
        LastJobForecastHeader.SetCurrentKey("Job No.", "Forecast Status", "Release Date");
        LastJobForecastHeader.SetRange("Job No.", JobForecastHeaderVar."Job No.");
        LastJobForecastHeader.SetRange("Forecast Status", LastJobForecastHeader."Forecast Status"::Released);
        if LastJobForecastHeader.FindLast() then
            // Only Update
            CreateUpdateForecastEntries(LastJobForecastHeader, false);
    end;

    local procedure UpdateEntriesForecast(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header"; SetLatestVersionPar: Boolean)
    var
        JobForecastEntryLoc: Record HISJobForecastEntry;
    begin
        JobForecastEntryLoc.Reset();
        JobForecastEntryLoc.SetRange(JobForecastEntryLoc."Job Forecast No.", JobForecastHeaderVar."No.");
        JobForecastEntryLoc.ModifyAll(JobForecastEntryLoc."Latest Version", SetLatestVersionPar);
        if SetLatestVersionPar then
            JobForecastEntryLoc.ModifyAll(JobForecastEntryLoc."Release Date", JobForecastHeaderVar."Release Date");
    end;

    local procedure UpdateEntriesForReopenedForecast(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    begin
        UpdateEntriesForecast(JobForecastHeaderVar, false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterReleasedForecast, '', false, false)]
    local procedure CreateForecastEntriesOnReleaseForeCast(var JobForecastHeader: Record "KVSPSAJob Forecast Header")
    begin
        JobForecastHeader.TestField("Job No.");

        MakeOldEntriesObsolete(JobForecastHeader);

        // Create New Entries
        CreateUpdateForecastEntries(JobForecastHeader, true);
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteJobForecastEntriesAfterDeleteJob(var Rec: Record Job; RunTrigger: Boolean)
    var
        JobForecastEntryLoc: Record HISJobForecastEntry;
    begin
        if Rec.IsTemporary then
            exit;

        JobForecastEntryLoc.Reset();
        JobForecastEntryLoc.SetRange("Job No.", Rec."No.");
        if not JobForecastEntryLoc.IsEmpty then
            JobForecastEntryLoc.DeleteAll(false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Header", OnAfterDeleteEvent, '', false, false)]
    local procedure ReactivateLatestVersionOnDelete(var Rec: Record "KVSPSAJob Forecast Header"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;
        ReactivateLatestVersion(Rec);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnAfterReOpenedForecast, '', false, false)]
    local procedure ReactivateLatestVersionOnReopen(var JobForecastHeader: Record "KVSPSAJob Forecast Header")
    begin
        ReactivateLatestVersion(JobForecastHeader);
    end;
}
#pragma warning restore AL0432