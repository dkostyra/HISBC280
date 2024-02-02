codeunit 50602 "HISJob Forecast Entry Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     54/50        On Release of Forecast, Job Forecast entries will be created.

    Permissions = TableData "HISJob Forecast Entry" = rimd;

    trigger OnRun()
    begin
    end;

    var
        NextEntryNo: Integer;

    local procedure MakeOldEntriesObsolete(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    var
        JobForecastEntryLoc: Record "HISJob Forecast Entry";
    begin
        with JobForecastEntryLoc do begin
            Reset;
            SetRange("Job No.", JobForecastHeaderVar."Job No.");
            SetFilter("Job Forecast No.", '<>%1', JobForecastHeaderVar."No.");
            SetRange("Latest Version", true);
            if not IsEmpty then begin
                ModifyAll("Latest Version", false);
            end;
        end;
    end;

    local procedure UpdateEntriesForReopenedForecast(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    begin
        UpdateEntriesForecast(JobForecastHeaderVar, false);
    end;

    local procedure UpdateEntriesForecast(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header"; SetLatestVersionPar: Boolean)
    var
        JobForecastEntryLoc: Record "HISJob Forecast Entry";
    begin
        with JobForecastEntryLoc do begin
            Reset;
            SetRange("Job Forecast No.", JobForecastHeaderVar."No.");
            ModifyAll("Latest Version", SetLatestVersionPar);
            if SetLatestVersionPar then begin
                ModifyAll("Release Date", JobForecastHeaderVar."Release Date");
            end;
        end;
    end;

    local procedure DeleteOldEntriesOnANewRelease(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    var
        JobForecastEntryLoc: Record "HISJob Forecast Entry";
    begin
        JobForecastEntryLoc.Reset;
        JobForecastEntryLoc.SetRange("Job Forecast No.", JobForecastHeaderVar."No.");
        if not JobForecastEntryLoc.IsEmpty then begin
            JobForecastEntryLoc.DeleteAll(false);
        end;
    end;

    local procedure CreateUpdateForecastEntries(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header"; WithReleasePar: Boolean)
    var
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
        JobForecastDetailLineLoc: Record "HISJob Forecast Detail Line";
    begin
        if WithReleasePar then begin
            DeleteOldEntriesOnANewRelease(JobForecastHeaderVar);
        end else begin
            // Last Forecast has already created entries, it should be sufficient to activate them
            UpdateEntriesForecast(JobForecastHeaderVar, true);
            exit;
        end;
        NextEntryNo := GetNextEntyNo;

        JobForecastLineLoc.Reset;
        JobForecastLineLoc.SetRange("Job Forecast No.", JobForecastHeaderVar."No.");
        JobForecastLineLoc.SetRange(Type, JobForecastLineLoc.Type::"Work Package");
        JobForecastLineLoc.SetFilter("Work Package Code", '<>%1', '');
        if JobForecastLineLoc.FINDSET(TRUE) then begin
            repeat
                if JobForecastLineLoc."PSP Calculation" then begin
                    CreateJobAccEntryFromPSP(JobForecastHeaderVar, JobForecastLineLoc);
                end else begin
                    JobForecastDetailLineLoc.Reset;
                    JobForecastDetailLineLoc.SetRange("Job Forecast No.", JobForecastHeaderVar."No.");
                    JobForecastDetailLineLoc.SetRange("Job Forecast Line No.", JobForecastLineLoc."Line No.");
                    if JobForecastDetailLineLoc.FINDSET(TRUE) then begin
                        repeat
                            CreateJobAccEntryFromBudgetEntry(JobForecastHeaderVar, JobForecastDetailLineLoc);
                        until JobForecastDetailLineLoc.Next = 0;
                    end;
                end;
            until JobForecastLineLoc.Next = 0;
        end;
    end;

    local procedure CreateJobAccEntryFromPSP(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header"; var JobForecastLineVar: Record "KVSPSAJob Forecast Line")
    var
        JobForecastEntryLoc: Record "HISJob Forecast Entry";
    begin
        with JobForecastEntryLoc do begin
            Init;
            "Entry No." := NextEntryNo;
            NextEntryNo := NextEntryNo + 1;
            "Job Forecast No." := JobForecastLineVar."Job Forecast No.";
            "Job No." := JobForecastLineVar."Job No.";
            Type := Type::"Work Package";
            "No." := JobForecastLineVar."Work Package Code";
            "Shortcut Dimension 1 Code" := JobForecastLineVar."HISShortcut Dimension 1 Code";
            "Shortcut Dimension 2 Code" := JobForecastLineVar."HISShortcut Dimension 2 Code";
            "Latest Version" := true;
            Date := JobForecastLineVar."Starting Date";
            "User ID" := UserId;
            "Release Date" := JobForecastHeaderVar."Release Date";
            "Sales Profit EAC" := JobForecastLineVar."Sales Profit EAC";
            "Total EAC" := JobForecastLineVar."Total EAC";
            "Sales Profit EAC" := JobForecastLineVar."Sales Profit EAC";
            "Job Account No." := JobForecastLineVar."HISJob Account No.";
            "Sales Job Account No." := JobForecastLineVar."HISSales Job Account No.";
            "Overhead Level 1 (LCY)" := JobForecastLineVar."HISFC Overhead Level 1 (LCY)";
            "Overhead Level 2 (LCY)" := JobForecastLineVar."HISFC Overhead Level 2 (LCY)";
            "Administration Overhead (LCY)" := JobForecastLineVar."HISFC Administration Oh. (LCY)";
            "HISSales Overhead (LCY)" := JobForecastLineVar."HISFC Sales Overhead (LCY)";
            "Risk Overhead (LCY)" := JobForecastLineVar."HISFC Risk Overhead (LCY)";
            "Interest Overhead (LCY)" := JobForecastLineVar."HISFC Interest Overhead (LCY)";
            "Total Cost with Overhead (LCY)" := JobForecastLineVar."HISFC Total Cost with Oh. (LCY)";
            Insert(false);
        end;
    end;

    local procedure CreateJobAccEntryFromBudgetEntry(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header"; var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        JobForecastEntryLoc: Record "HISJob Forecast Entry";
    begin
        with JobForecastEntryLoc do begin
            Init;
            "Entry No." := NextEntryNo;
            NextEntryNo := NextEntryNo + 1;
            "Job Forecast No." := JobForecastDetailLineVar."Job Forecast No.";
            "Job No." := JobForecastDetailLineVar."Job No.";
            Type := JobForecastDetailLineVar.Type;
            "No." := JobForecastDetailLineVar."No.";
            "Total EAC" := JobForecastDetailLineVar."H EAC";
            "Shortcut Dimension 1 Code" := JobForecastDetailLineVar."Shortcut Dimension 1 Code";
            "Shortcut Dimension 2 Code" := JobForecastDetailLineVar."Shortcut Dimension 2 Code";
            "Dimension Set ID" := JobForecastDetailLineVar."Dimension Set ID";
            "Latest Version" := true;
            Date := JobForecastDetailLineVar."Starting Date";
            "User ID" := UserId;
            "Release Date" := JobForecastHeaderVar."Release Date";
            "Sales Profit EAC" := JobForecastDetailLineVar."Sales Profit EAC";
            "Total EAC" := JobForecastDetailLineVar."Total EAC";
            "Sales Profit EAC" := JobForecastDetailLineVar."Sales Profit EAC";
            "Job Account No." := JobForecastDetailLineVar."Job Account No.";
            "Sales Job Account No." := JobForecastDetailLineVar."Sales Job Account No.";
            "Overhead Level 1 (LCY)" := JobForecastDetailLineVar."FC Overhead Level 1 (LCY)";
            "Overhead Level 2 (LCY)" := JobForecastDetailLineVar."HISFC Overhead Level 2 (LCY)";
            "Administration Overhead (LCY)" := JobForecastDetailLineVar."FC Administration Oh. (LCY)";
            "HISSales Overhead (LCY)" := JobForecastDetailLineVar."FC Sales Overhead (LCY)";
            "Risk Overhead (LCY)" := JobForecastDetailLineVar."FC Risk Overhead (LCY)";
            "Interest Overhead (LCY)" := JobForecastDetailLineVar."FC Interest Overhead (LCY)";
            "Total Cost with Overhead (LCY)" := JobForecastDetailLineVar."FC Total Cost with Oh. (LCY)";
            Insert(false);
        end;
    end;

    local procedure GetNextEntyNo(): Integer
    var
        JobForecastEntryLoc: Record "HISJob Forecast Entry";
    begin
        JobForecastEntryLoc.Reset;
        JobForecastEntryLoc.LockTable;
        if not JobForecastEntryLoc.FindLast then begin
            exit(1);
        end;
        exit(JobForecastEntryLoc."Entry No." + 1);
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterDeleteEvent', '', false, false)]
    local procedure DeleteJobForecastEntriesAfterDeleteJob(var Rec: Record Job; RunTrigger: Boolean)
    var
        JobForecastEntryLoc: Record "HISJob Forecast Entry";
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        JobForecastEntryLoc.Reset;
        JobForecastEntryLoc.SetRange("Job No.", Rec."No.");
        if not JobForecastEntryLoc.IsEmpty then begin
            JobForecastEntryLoc.DeleteAll(false);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnAfterReleasedForecast', '', false, false)]
    local procedure CreateForecastEntriesOnReleaseForeCast(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    begin
        JobForecastHeaderVar.TestField("Job No.");

        MakeOldEntriesObsolete(JobForecastHeaderVar);

        // Create New Entries
        CreateUpdateForecastEntries(JobForecastHeaderVar, true);
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026100, 'OnAfterReOpenedForecast', '', false, false)]
    local procedure ReactivateLatestVersionOnReopen(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    begin
        ReactivateLatestVersion(JobForecastHeaderVar);
    end;

    [EventSubscriber(ObjectType::Table, 5026100, 'OnAfterDeleteEvent', '', false, false)]
    local procedure ReactivateLatestVersionOnDelete(var Rec: Record "KVSPSAJob Forecast Header"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;
        ReactivateLatestVersion(Rec);
    end;

    local procedure ReactivateLatestVersion(var JobForecastHeaderVar: Record "KVSPSAJob Forecast Header")
    var
        LastJobForecastHeader: Record "KVSPSAJob Forecast Header";
    begin
        UpdateEntriesForReopenedForecast(JobForecastHeaderVar);

        LastJobForecastHeader.Reset;
        LastJobForecastHeader.SetCurrentKey("Job No.", "Forecast Status", "Release Date");
        LastJobForecastHeader.SetRange("Job No.", JobForecastHeaderVar."Job No.");
        LastJobForecastHeader.SetRange("Forecast Status", LastJobForecastHeader."Forecast Status"::Released);
        if LastJobForecastHeader.FindLast then begin
            // Only Update
            CreateUpdateForecastEntries(LastJobForecastHeader, false);
        end;
    end;
}

