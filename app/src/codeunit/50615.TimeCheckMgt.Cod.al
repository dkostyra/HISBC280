codeunit 50615 HISTimeCheckMgt
{
    internal procedure CopyLastZDEtoZDE(ZDEResNo: Code[20]; ZDEDate: Date)
    var
        KVSPSAZDEHeader: Record "KVSPSAZDE-Header";
        TempKVSPSAZDELine: Record "KVSPSAZDE-Line" temporary;
        KVSPSAZDELine: Record "KVSPSAZDE-Line";
        NextLineNoLoc: Integer;
        NoZDELinesFoundErr: Label 'No old ZDE-Lines has been found.';
        ResourceUnknownErr: Label 'Please enter Resource No. first.';
    begin
        if ZDEResNo = '' then
            Error(ResourceUnknownErr);

        GetOldZDELines(TempKVSPSAZDELine, ZDEResNo, ZDEDate);
        KVSPSAZDEHeader.Get(ZDEResNo, ZDEDate);
        KVSPSAZDEHeader.TestField(Status, KVSPSAZDEHeader.Status::open);

        if TempKVSPSAZDELine.IsEmpty then
            Error(NoZDELinesFoundErr);

        KVSPSAZDELine.Reset();
        KVSPSAZDELine.SetRange("ZDE No.", ZDEResNo);
        KVSPSAZDELine.SetRange(Date, ZDEDate);
        if KVSPSAZDELine.FindLast() then
            NextLineNoLoc := KVSPSAZDELine."Line No.";
        NextLineNoLoc := NextLineNoLoc + 10000;

        TempKVSPSAZDELine.FindSet(false);
        repeat
            if ShouldLineBeCopied(TempKVSPSAZDELine."Job No.") then begin
                KVSPSAZDELine.Init();
                KVSPSAZDELine.Validate("ZDE No.", ZDEResNo);
                KVSPSAZDELine.Validate(Date, ZDEDate);
                KVSPSAZDELine."Line No." := NextLineNoLoc;
                KVSPSAZDELine.Validate("Job No.", TempKVSPSAZDELine."Job No.");
                KVSPSAZDELine."Work Package Code" := TempKVSPSAZDELine."Work Package Code";
                KVSPSAZDELine."Phase Code" := TempKVSPSAZDELine."Phase Code";
                KVSPSAZDELine."Task Code" := TempKVSPSAZDELine."Task Code";
                KVSPSAZDELine."Step Code" := TempKVSPSAZDELine."Step Code";
                KVSPSAZDELine.Validate("Work Package Code");
                if TempKVSPSAZDELine."To-Do No." <> '' then
                    KVSPSAZDELine.Validate("To-Do No.", TempKVSPSAZDELine."To-Do No.");
                KVSPSAZDELine.Validate(Quantity, 0);
                KVSPSAZDELine.Description := TempKVSPSAZDELine.Description;
                KVSPSAZDELine."Description 2" := TempKVSPSAZDELine."Description 2";
                KVSPSAZDELine.Insert(true);
                NextLineNoLoc := NextLineNoLoc + 10000;
            end;
        until TempKVSPSAZDELine.Next() = 0;
    end;

    internal procedure GetDefaultValues(ResourceNo: Code[20]; var DefaultStartTime: Time; var DefaultEndTime: Time; var DefaultBreak: Decimal)
    var
        TimeCheckSetup: Record HISTimeCheckSetup;
        Resource: Record Resource;
        WorkHourTemplate: Record "Work-Hour Template";
    begin
        if not TimeCheckSetup.Get() then
            exit;

        case TimeCheckSetup."Default Time Source" of
            Enum::HISTimeSource::None:
                exit;
            Enum::HISTimeSource::Setup:
                begin
                    DefaultStartTime := TimeCheckSetup."Default Start Time ZDE";
                    DefaultEndTime := TimeCheckSetup."Default End Time ZDE";
                    DefaultBreak := TimeCheckSetup."Default Break in hrs.";
                end;
            Enum::HISTimeSource::WorkTemplate:
                if Resource.Get(ResourceNo) then
                    if Resource."KVSPSAWorking Hour Template" <> '' then begin
                        WorkHourTemplate.Get(Resource."KVSPSAWorking Hour Template");
                        DefaultStartTime := WorkHourTemplate."HISDefault Start Time ZDE";
                        DefaultEndTime := WorkHourTemplate."HISDefault End Time ZDE";
                        DefaultBreak := WorkHourTemplate.KVSPSADefaultBreakTime;
                    end;
        end;
    end;

    local procedure GetOldZDELines(var TempOldKVSPSAZDELine: Record "KVSPSAZDE-Line"; ResourceNo: Code[20]; Date: Date)
    var
        LastPostedKVSPSAPostZDEHeader: Record "KVSPSAPost. ZDE-Header";
        SourceKVSPSAPostZDELine: Record "KVSPSAPost. ZDE-Line";
        LastKVSPSAZDEHeader: Record "KVSPSAZDE-Header";
        SourceKVSPSAZDELine: Record "KVSPSAZDE-Line";
        SourcePosted: Boolean;
        FinishOldZDEFirstErr: Label 'On %1 a ZDE Card has been found, but without lines. Please finish the old ZDE-Card first, so that it can be used as a base.';
        NoOldHeaderFoundErr: Label 'Neither a open nor a posted ZDE Card has been found for resource %1.';
    begin
        LastKVSPSAZDEHeader.Reset();
        LastKVSPSAZDEHeader.SetRange("No.", ResourceNo);
        LastKVSPSAZDEHeader.SetFilter(Date, '<%1', Date);
        if LastKVSPSAZDEHeader.FindLast() then;

        LastPostedKVSPSAPostZDEHeader.Reset();
        LastPostedKVSPSAPostZDEHeader.SetRange("No.", ResourceNo);
        LastPostedKVSPSAPostZDEHeader.SetFilter(Date, '<%1', Date);
        if LastPostedKVSPSAPostZDEHeader.FindLast() then;

        if (LastPostedKVSPSAPostZDEHeader.Date = 0D) and
           (LastKVSPSAZDEHeader.Date = 0D)
        then
            Error(NoOldHeaderFoundErr, ResourceNo);

        SourcePosted :=
          (LastKVSPSAZDEHeader.Date < LastPostedKVSPSAPostZDEHeader.Date) or
          (LastKVSPSAZDEHeader.Date = 0D);

        if SourcePosted then begin
            SourceKVSPSAPostZDELine.Reset();
            SourceKVSPSAPostZDELine.SetRange("ZDE No.", LastPostedKVSPSAPostZDEHeader."No.");
            SourceKVSPSAPostZDELine.SetRange(Date, LastPostedKVSPSAPostZDEHeader.Date);
            SourceKVSPSAPostZDELine.FindSet(false);
            repeat
                TempOldKVSPSAZDELine.TransferFields(SourceKVSPSAPostZDELine);
                TempOldKVSPSAZDELine."Job No." := SourceKVSPSAPostZDELine."Job No.";
                TempOldKVSPSAZDELine.Insert(false);
            until SourceKVSPSAPostZDELine.Next() = 0;
        end else begin
            SourceKVSPSAZDELine.Reset();
            SourceKVSPSAZDELine.SetRange("ZDE No.", LastKVSPSAZDEHeader."No.");
            SourceKVSPSAZDELine.SetRange(Date, LastKVSPSAZDEHeader.Date);
            if not SourceKVSPSAZDELine.FindSet(false) then
                Error(FinishOldZDEFirstErr, LastKVSPSAZDEHeader.Date);
            repeat
                TempOldKVSPSAZDELine := SourceKVSPSAZDELine;
                TempOldKVSPSAZDELine.Insert(false);
            until SourceKVSPSAZDELine.Next() = 0;
        end;
    end;

    local procedure ShouldLineBeCopied(JobNo: Code[20]): Boolean
    var
        Job: Record Job;
    begin
        if JobNo = '' then
            exit(true);

        if not Job.Get(JobNo) then
            exit(false);

        if (Job.Status = Enum::"Job Status"::Completed) or
            (Job."KVSPSAClosing Invoice created") or
            (Job.Blocked <> Enum::"Job Blocked"::" ")
        then
            exit(false);

        if (Job."HISJob Posting in Quote" and not (Job.Status in [Enum::"Job Status"::Quote, Enum::"Job Status"::Open])) or
           (not Job."HISJob Posting in Quote" and not (Job.Status in [Enum::"Job Status"::Open]))
        then
            exit(false);
        exit(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSARelease ZDE Card", KVSPSAOnBeforeReleaseZDEHeader, '', false, false)]
    local procedure CheckTimesZDEHeaderOnRelease(var ZDEHeader: Record "KVSPSAZDE-Header")
    var
        TimeCheckSetup: Record HISTimeCheckSetup;
        TimeCheckStage: Record HISTimeCheckStage;
        MakeMoreBreaksErr: Label 'From a working time of %1 hrs., you must make at least %2 hrs. break. You are missing a break of %3 hrs on %4.';
        BurnOutErr: Label 'On %1, the maximum Work time of %2 has been reached.';
    begin
        if ZDEHeader.Status = ZDEHeader.Status::released then
            exit;

        if not TimeCheckSetup.Get() then begin
            exit;
        end;

        if not TimeCheckSetup."Time Check Activated" then begin
            exit;
        end;

        ZDEHeader.CalcFields("Qty. Allocated");
        TimeCheckStage.SetFilter("From Minimum Working Time (H.)", '..%1', ZDEHeader."Qty. Allocated");

        // Keine Einrichtung oder Menge noch nicht erreicht.
        if not TimeCheckStage.FindLast() then begin
            exit;
        end;

        if ZDEHeader."Break Time" < TimeCheckStage."Minimum Break (H.)" then begin
            Error(MakeMoreBreaksErr,
              TimeCheckStage."From Minimum Working Time (H.)", TimeCheckStage."Minimum Break (H.)",
              TimeCheckStage."Minimum Break (H.)" - ZDEHeader."Break Time", ZDEHeader.Date);
        end;
        if not TimeCheckStage.Allowed then begin
            Error(BurnOutErr, ZDEHeader.Date, TimeCheckStage."From Minimum Working Time (H.)");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAZDE-Header", OnBeforeInsertEvent, '', false, false)]
    local procedure SetDefaultValuesInZDEHeaderInsert(var Rec: Record "KVSPSAZDE-Header"; RunTrigger: Boolean)
    var
        BreakLoc: Decimal;
        EndTimeLoc: Time;
        StartTimeLoc: Time;
    begin
        GetDefaultValues(Rec."No.", StartTimeLoc, EndTimeLoc, BreakLoc);
        if (BreakLoc = 0) and
           (StartTimeLoc = 0T) and
           (EndTimeLoc = 0T)
        then
            exit;

        if Rec."From Time" = 0T then
            Rec.Validate("From Time", StartTimeLoc);
        if Rec."To Time" = 0T then
            Rec.Validate("To Time", EndTimeLoc);
        if Rec."Break Time" = 0 then
            Rec.Validate("Break Time", BreakLoc);
    end;
}
