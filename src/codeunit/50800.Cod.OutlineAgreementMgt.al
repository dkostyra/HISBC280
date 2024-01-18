codeunit 50800 "HISOutline Agreement Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     39           created


    trigger OnRun()
    begin
    end;

    var
        C_KVS_NoChangeWithPostedEntriesJob: Label 'For %1 %2 already exist job or job-time ledger entries for outline agreement relevant PSP-Lines. %3 must not be changed.';
        C_KVS_NoChangeWithPostedEntriesPSP: Label 'For %1 %2 already exist job or job-time ledger entries for outline agreement relevant PSP-Lines. %3 must not be changed.';

    [EventSubscriber(ObjectType::Codeunit, 2, 'OnCompanyInitialize', '', false, false)]
    local procedure InitOutlineAgreementOnCompanyInitialize()
    begin
        InitSetupTable;
    end;

    local procedure InitSetupTable()
    var
        OutlineAgreementSetupLoc: Record "Outline Agreement Setup";
    begin
        with OutlineAgreementSetupLoc do begin
            if not FindFirst then begin
                Init;
                Insert(true);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnBeforeValidateEvent', 'Outline Agreement No.', false, false)]
    local procedure CheckPostingsOnBeforeValidateOutlineAgreementNoInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    begin
        if Rec."Outline Agreement No." = xRec."Outline Agreement No." then begin
            exit;
        end;

        if JobHasPostedEntries(Rec) then begin
            Error(C_KVS_NoChangeWithPostedEntriesJob, Rec.TableCaption, Rec."No.", Rec.FieldCaption("Outline Agreement No."));
        end;
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterValidateEvent', 'Outline Agreement No.', false, false)]
    local procedure UpdatePSPLinesOnAfterValidateOutlineAgreementNoInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        PSAJobPSPLineLoc: Record "PSA Job PSP Line";
    begin
        if Rec."Outline Agreement No." = xRec."Outline Agreement No." then begin
            exit;
        end;

        // Update PSP Lines (Even not active one)
        PSAJobPSPLineLoc.Reset;
        PSAJobPSPLineLoc.SetRange("Job No.", Rec."No.");
        PSAJobPSPLineLoc.SetRange("Outline Agreement Performance", true);
        if PSAJobPSPLineLoc.FindSet(true, false) then begin
            repeat
                PSAJobPSPLineLoc.Validate("Outline Agreement No.", Rec."Outline Agreement No.");
                PSAJobPSPLineLoc.Modify(false);
            until PSAJobPSPLineLoc.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnAfterValidateEvent', 'Outline Agreement Performance', false, false)]
    local procedure FillOutlineAgreementNoAfterValidateOutlineAgreementPerformanceInPSAJobPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    var
        JobLoc: Record Job;
    begin
        if Rec."Outline Agreement Performance" = xRec."Outline Agreement Performance" then begin
            exit;
        end;
        Rec.TestField("Job No.");
        if Rec."Outline Agreement Performance" then begin
            JobLoc.Get(Rec."Job No.");
            Rec.Validate("Outline Agreement No.", JobLoc."Outline Agreement No.");
        end else begin
            Rec.Validate("Outline Agreement No.", '');
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Outline Agreement No.', false, false)]
    local procedure CheckPostingsOnBeforeValidateOutlineAgreementNoInPSAJobPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        if Rec."Outline Agreement No." = xRec."Outline Agreement No." then begin
            exit;
        end;

        if PSPLineHasPostedEntries(Rec) then begin
            Error(C_KVS_NoChangeWithPostedEntriesPSP, Rec.TableCaption, Rec.GetLineNoAndUniquePos, Rec.FieldCaption("Outline Agreement No."));
        end;
    end;

    local procedure JobHasPostedEntries(var JobVar: Record Job) HasEntriesRetValue: Boolean
    var
        PSPLinespostedJLELoc: Query "PSP Lines posted (JLE)";
        PSPLinespostedJTLELoc: Query "PSP Lines posted (JTLE)";
    begin
        PSPLinespostedJLELoc.SetRange(JobNoFilter, JobVar."No.");
        PSPLinespostedJLELoc.SetRange(OutlineAgreementPerfFilter, true);
        PSPLinespostedJLELoc.Open;
        HasEntriesRetValue := PSPLinespostedJLELoc.Read;
        PSPLinespostedJLELoc.Close;
        if HasEntriesRetValue then begin
            exit;
        end;

        PSPLinespostedJTLELoc.SetRange(JobNoFilter, JobVar."No.");
        PSPLinespostedJTLELoc.SetRange(OutlineAgreementPerfFilter, true);
        PSPLinespostedJTLELoc.Open;
        HasEntriesRetValue := PSPLinespostedJTLELoc.Read;
        PSPLinespostedJTLELoc.Close;
    end;

    local procedure PSPLineHasPostedEntries(var PSAJobPSPLineVar: Record "PSA Job PSP Line") HasEntriesRetValue: Boolean
    var
        PSPLinespostedJLELoc: Query "PSP Lines posted (JLE)";
        PSPLinespostedJTLELoc: Query "PSP Lines posted (JTLE)";
    begin
        PSPLinespostedJLELoc.SetRange(JobNoFilter, PSAJobPSPLineVar."Job No.");
        PSPLinespostedJLELoc.SetRange(JobBudgetNameFilter, PSAJobPSPLineVar."Job Budget Name");
        PSPLinespostedJLELoc.SetRange(VersionNoFilter, PSAJobPSPLineVar."Version No.");
        PSPLinespostedJLELoc.SetRange(LineNoFilter, PSAJobPSPLineVar."Line No.");
        PSPLinespostedJLELoc.Open;
        HasEntriesRetValue := PSPLinespostedJLELoc.Read;
        PSPLinespostedJLELoc.Close;
        if HasEntriesRetValue then begin
            exit;
        end;

        PSPLinespostedJTLELoc.SetRange(JobNoFilter, PSAJobPSPLineVar."Job No.");
        PSPLinespostedJTLELoc.SetRange(JobBudgetNameFilter, PSAJobPSPLineVar."Job Budget Name");
        PSPLinespostedJTLELoc.SetRange(VersionNoFilter, PSAJobPSPLineVar."Version No.");
        PSPLinespostedJTLELoc.SetRange(LineNoFilter, PSAJobPSPLineVar."Line No.");
        PSPLinespostedJTLELoc.Open;
        HasEntriesRetValue := PSPLinespostedJTLELoc.Read;
        PSPLinespostedJTLELoc.Close;
    end;
}

