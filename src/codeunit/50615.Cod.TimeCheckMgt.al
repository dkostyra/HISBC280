codeunit 50615 "HISTime Check Mgt."
{
    var
        C_KVS_FinishOldZDEFirstErr: Label 'On %1 a ZDE Card has been found, but without lines. Please finish the old ZDE-Card first, so that it can be used as a base.';
        C_KVS_NoOldHeaderFoundErr: Label 'Neither a open nor a posted ZDE Card has been found for resource %1.';
        C_KVS_NoZDELinesFoundErr: Label 'No old ZDE-Lines has been found.';
        C_KVS_ResourceUnknownErr: Label 'Please enter Resource No. first.';
        C_KVS_TVNotImplementedErr: Label 'TV Integration for Default Start/End Times is not yet implemented.';

    // ToDo : Missing Event
    // [EventSubscriber(ObjectType::Codeunit, 5026225, 'OnBeforeReleaseZDEHeader', '', false, false)]
    // local procedure CheckTimesZDEHeaderOnRelease(var ZDEHeaderVar: Record "KVSPSAZDE-Header")
    // var
    //     TimeCheckSetupLoc: Record "HISTime Check Setup";
    //     TimeCheckStageLoc: Record "HISTime Check Stage";
    // begin
    //     //IF ZDEHeaderVar.Status <> ZDEHeaderVar.Status::released THEN BEGIN  // HIS.DAKO--
    //     if ZDEHeaderVar.Status = ZDEHeaderVar.Status::released then begin     // HIS.DAKO++
    //         exit;
    //     end;

    //     if not TimeCheckSetupLoc.Get then begin
    //         exit;
    //     end;
    //     if not TimeCheckSetupLoc."Time Check Activated" then begin
    //         exit;
    //     end;

    //     ZDEHeaderVar.CalcFields("Qty. Allocated");
    //     TimeCheckStageLoc.SetFilter("From Minimum Working Time (H.)", '..%1', ZDEHeaderVar."Qty. Allocated");

    //     // Keine Einrichtung oder Menge noch nicht erreicht.
    //     if not TimeCheckStageLoc.FindLast then begin
    //         exit;
    //     end;

    //     if ZDEHeaderVar."Break Time" < TimeCheckStageLoc."Minimum Break (H.)" then begin
    //         Error(C_KVS_MakeMoreBreaksErr,
    //           TimeCheckStageLoc."From Minimum Working Time (H.)", TimeCheckStageLoc."Minimum Break (H.)",
    //           TimeCheckStageLoc."Minimum Break (H.)" - ZDEHeaderVar."Break Time", ZDEHeaderVar.Date);
    //     end;
    //     if not TimeCheckStageLoc.Allowed then begin
    //         Error(C_KVS_BurnOutErr, ZDEHeaderVar.Date, TimeCheckStageLoc."From Minimum Working Time (H.)");
    //     end;
    // end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAZDE-Header", 'OnBeforeInsertEvent', '', false, false)]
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

    internal procedure GetDefaultValues(ResNoPar: Code[20]; var StartTimeVar: Time; var EndTimeVar: Time; var BreakVar: Decimal)
    var
        TimeCheckSetupLoc: Record "HISTime Check Setup";
        ResourceLoc: Record Resource;
        PSAWorkHourTemplateLoc: Record "Work-Hour Template";
    begin
        if not TimeCheckSetupLoc.Get() then
            exit;

        case TimeCheckSetupLoc."Default Time Source" of
            TimeCheckSetupLoc."Default Time Source"::None:

                exit;
            TimeCheckSetupLoc."Default Time Source"::Setup:
                begin
                    StartTimeVar := TimeCheckSetupLoc."Default Start Time ZDE";
                    EndTimeVar := TimeCheckSetupLoc."Default End Time ZDE";
                    BreakVar := TimeCheckSetupLoc."Default Break in hrs.";
                end;
            TimeCheckSetupLoc."Default Time Source"::"Work Template":

                if ResourceLoc.Get(ResNoPar) then
                    if ResourceLoc."KVSPSAWorking Hour Template" <> '' then begin
                        PSAWorkHourTemplateLoc.Get(ResourceLoc."KVSPSAWorking Hour Template");
                        // ToDo : Missing Fields in PSAWorkHourTemplate
                        // StartTimeVar := PSAWorkHourTemplateLoc."Default Start Time ZDE";
                        // EndTimeVar := PSAWorkHourTemplateLoc."Default End Time ZDE";
                        BreakVar := PSAWorkHourTemplateLoc.KVSPSADefaultBreakTime;
                    end;
            TimeCheckSetupLoc."Default Time Source"::TempVision:

                Error(C_KVS_TVNotImplementedErr);
        end;
    end;

    internal procedure CopyLastZDEtoZDE(NoPar: Code[20]; DatePar: Date)
    var
        ZDEHeaderLoc: Record "KVSPSAZDE-Header";
        TEMPZDELineLoc: Record "KVSPSAZDE-Line" temporary;
        ZDELineLoc: Record "KVSPSAZDE-Line";
        NextLineNoLoc: Integer;
    begin
        if NoPar = '' then
            Error(C_KVS_ResourceUnknownErr);

        GetOldZDELines(TEMPZDELineLoc, NoPar, DatePar);
        ZDEHeaderLoc.Get(NoPar, DatePar);
        ZDEHeaderLoc.TestField(Status, ZDEHeaderLoc.Status::open);

        if TEMPZDELineLoc.IsEmpty then
            Error(C_KVS_NoZDELinesFoundErr);

        ZDELineLoc.Reset();
        ZDELineLoc.SetRange("ZDE No.", NoPar);
        ZDELineLoc.SetRange(Date, DatePar);
        if ZDELineLoc.FindLast() then
            NextLineNoLoc := ZDELineLoc."Line No.";
        NextLineNoLoc := NextLineNoLoc + 10000;

        TEMPZDELineLoc.FindSet(false);
        repeat
            //HIS281.DAKO++
            if TestJobNoForTimeRecording(TEMPZDELineLoc."Job No.") then begin
                //HIS281.DAKO--
                ZDELineLoc.Init();
                ZDELineLoc.Validate("ZDE No.", NoPar);
                ZDELineLoc.Validate(Date, DatePar);
                ZDELineLoc."Line No." := NextLineNoLoc;
                ZDELineLoc.Validate("Res.-No.", NoPar);
                ZDELineLoc.Validate("Job No.", TEMPZDELineLoc."Job No.");
                ZDELineLoc."Work Package Code" := TEMPZDELineLoc."Work Package Code";
                ZDELineLoc."Phase Code" := TEMPZDELineLoc."Phase Code";
                ZDELineLoc."Task Code" := TEMPZDELineLoc."Task Code";
                ZDELineLoc."Step Code" := TEMPZDELineLoc."Step Code";
                ZDELineLoc.Validate("Work Package Code");
                if TEMPZDELineLoc."To-Do No." <> '' then
                    ZDELineLoc.Validate("To-Do No.", TEMPZDELineLoc."To-Do No.");
                ZDELineLoc.Validate(Quantity, 0);
                ZDELineLoc.Description := TEMPZDELineLoc.Description;
                ZDELineLoc."Description 2" := TEMPZDELineLoc."Description 2";
                ZDELineLoc.Insert(true);
                NextLineNoLoc := NextLineNoLoc + 10000;
                // HIS281.DAKO++
            end;
        // HIS281.DAKO--
        until TEMPZDELineLoc.Next() = 0;
    end;

    local procedure GetOldZDELines(var ZDELineBufferVar: Record "KVSPSAZDE-Line"; NoPar: Code[20]; DatePar: Date)
    var
        LastPostedZDEHeaderLoc: Record "KVSPSAPost. ZDE-Header";
        SourcePostedZDELineLoc: Record "KVSPSAPost. ZDE-Line";
        LastZDEHeaderLoc: Record "KVSPSAZDE-Header";
        SourceZDELineLoc: Record "KVSPSAZDE-Line";
        SourcePostedLoc: Boolean;
    begin
        LastZDEHeaderLoc.Reset();
        LastZDEHeaderLoc.SetRange("No.", NoPar);
        LastZDEHeaderLoc.SetFilter(Date, '<%1', DatePar);
        if LastZDEHeaderLoc.FindLast() then;

        LastPostedZDEHeaderLoc.Reset();
        LastPostedZDEHeaderLoc.SetRange("No.", NoPar);
        LastPostedZDEHeaderLoc.SetFilter(Date, '<%1', DatePar);
        if LastPostedZDEHeaderLoc.FindLast() then;

        if (LastPostedZDEHeaderLoc.Date = 0D) and
           (LastZDEHeaderLoc.Date = 0D)
        then
            Error(C_KVS_NoOldHeaderFoundErr, NoPar);

        SourcePostedLoc :=
          (LastZDEHeaderLoc.Date < LastPostedZDEHeaderLoc.Date) or
          (LastZDEHeaderLoc.Date = 0D);

        if SourcePostedLoc then begin
            SourcePostedZDELineLoc.Reset();
            SourcePostedZDELineLoc.SetRange("ZDE No.", LastPostedZDEHeaderLoc."No.");
            SourcePostedZDELineLoc.SetRange(Date, LastPostedZDEHeaderLoc.Date);
            SourcePostedZDELineLoc.FindSet(false);
            repeat
                ZDELineBufferVar.TransferFields(SourcePostedZDELineLoc);
                ZDELineBufferVar."Job No." := SourcePostedZDELineLoc."Job No.";
                ZDELineBufferVar.Insert(false);
            until SourcePostedZDELineLoc.Next() = 0;
        end else begin
            SourceZDELineLoc.Reset();
            SourceZDELineLoc.SetRange("ZDE No.", LastZDEHeaderLoc."No.");
            SourceZDELineLoc.SetRange(Date, LastZDEHeaderLoc.Date);
            if not SourceZDELineLoc.FindSet(false) then
                Error(C_KVS_FinishOldZDEFirstErr, LastZDEHeaderLoc.Date);
            repeat
                ZDELineBufferVar := SourceZDELineLoc;
                ZDELineBufferVar.Insert(false);
            until SourceZDELineLoc.Next() = 0;
        end;
    end;

    local procedure TestJobNoForTimeRecording(JobNoPar: Code[20]): Boolean
    var
        Job: Record Job;
    begin
        // HIS281.DAKO++
        if JobNoPar = '' then
            exit(true);

        if not Job.Get(JobNoPar) then
            exit(false);
        if (Job.Status = Job.Status::Completed) or
           (Job."KVSPSAClosing Invoice created")
        then
            exit(false);

        if (Job.Blocked <> Job.Blocked::" ") then
            exit(false);
        if (Job."HISJob Posting in Quote" and not (Job.Status in [Job.Status::Quote, Job.Status::Open])) or
           (not Job."HISJob Posting in Quote" and not (Job.Status in [Job.Status::Open]))
        then
            exit(false);
        exit(true);
        // HIS281.DAKO--
    end;
}
