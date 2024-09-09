codeunit 50009 "HISZDE Release Management"
{
    trigger OnRun()
    begin
        Error(PostingNotApprovedErr);
    end;

    var
        TempVisionSetupVol3T: Record TempVisionSetupVol3TVX;
        AccountClassInvalidErr: Label '%1 muss in %2, für eine aktivierte Feiertagsgenehmigung, einen Wert enthalten.';
        NoTimeAccountFoundErr: Label 'No approval account was found.  This is required for the activated vacation approval.';
        PostingNotApprovedErr: Label 'Time posting on a Sunday or holiday without approval is not allowed. Please make a request via soft terminal!';

    internal procedure CheckBaseCalenderChange(PostingDate: Date): Boolean
    var
        Date: Record Date;
        ResourcesSetupLoc: Record "Resources Setup";
        BaseCalendar: record "Base Calendar";
        CustomizedCalendarChange: Record "Customized Calendar Change";
        CalendarManagement: Codeunit "Calendar Management";
        TempText: Text;
    begin
        ResourcesSetupLoc.Get();

        Date.Get(Date."Period Type"::Date, PostingDate);
        if Date."Period No." = 6 then // Saturday
            exit(false);

        ResourcesSetupLoc.TestField("KVSPSABase Calendar Code");
        BaseCalendar.Get(ResourcesSetupLoc."KVSPSABase Calendar Code");
        CalendarManagement.SetSource(BaseCalendar, CustomizedCalendarChange);
        if (CalendarManagement.IsNonworkingDay(PostingDate, CustomizedCalendarChange)) then
            exit(true);
        exit(false);
    end;

    local procedure CalcZDEHEaderBreakTime(ZDELinePar: Record "KVSPSAZDE-Line")
    var
        ZDEHeaderLoc: Record "KVSPSAZDE-Header";
        ZDELineLoc: Record "KVSPSAZDE-Line";
    begin
        ZDEHeaderLoc.SetRange("No.", ZDELinePar."ZDE No.");
        ZDEHeaderLoc.SetRange(Date, ZDELinePar.Date);
        if ZDEHeaderLoc.FindFirst() then begin  //suche alle Zeilen zu der ZDE Karte
            ZDELineLoc.SetRange("ZDE No.", ZDELinePar."ZDE No.");
            ZDELineLoc.SetRange(Date, ZDELinePar.Date);
            //sortiere nach startzeit audsteigend
            ZDELineLoc.SetCurrentKey("Start Time");
            ZDELineLoc.SetAscending("Start Time", true);
            //finde ersten Datensatz
            if (ZDELineLoc.FindFirst()) and (ZDELineLoc."Start Time" <> 0T) then
                //Schreibe Startzeit in Kopf mit einem Vallidate in Startzeit
                ZDEHeaderLoc.Validate("From Time", ZDELineLoc."Start Time");
            //finde letzten Datensatz
            if ZDELineLoc.FindLast() then
                //Schreibe Endzeit in Kopf mit einem VaN
                if ZDELineLoc."End Time" <> 0T then
                    ZDEHeaderLoc.Validate("To Time", ZDELineLoc."End Time")
                else
                    IF ZDELinePar."End Time" <> 0T then
                        ZDEHeaderLoc.Validate("To Time", ZDELinePar."End Time");
            ZDEHeaderLoc.CalcFields("Qty. Allocated");
            ZDEHeaderLoc.Validate("Break Time", ((ZDEHeaderLoc."To Time" - ZDEHeaderLoc."From Time") / 3600000) - (ZDEHeaderLoc."Qty. Allocated"));
            ZDEHeaderLoc.Modify(true);
        end;
    end;

    local procedure CheckTimeEntry(PostingDatePar: Date; ResourceNoPar: Code[20])
    var
        EmployeeFieldLineTVX: Record EmployeeFieldLineTVX;
        EmployeeTVX: Record EmployeeTVX;
        TimeAccountTVX: Record TimeAccountTVX;
        UserSetup: Record "User Setup";
    begin
        // Find User and tempvision employee
        UserSetup.SetRange("KVSPSAResource No.", ResourceNoPar);
        UserSetup.FindFirst();
        EmployeeTVX.SetRange("Employee User ID", UserSetup."User ID");
        EmployeeTVX.FindFirst();
        // TODO TempVision
        // filter time acocunts according to new setup field
        // TimeAccountTVX.SetRange("Class (Individual)", TempVisionSetupVol3T."HIS/TAClassIndividual");
        // if not TimeAccountTVX.FindSet(false) then
        //     Error(NoTimeAccountFoundErr);

        repeat
            // find time entry for time account
            EmployeeFieldLineTVX.Reset();
            EmployeeFieldLineTVX.SetRange("W/Employee No.", EmployeeTVX."No.");
            EmployeeFieldLineTVX.SetRange("W/From Date", PostingDatePar);
            EmployeeFieldLineTVX.SetRange("W/Status Appl. Management", EmployeeFieldLineTVX."W/Status Appl. Management"::Approved);
            EmployeeFieldLineTVX.SetRange("W/Time Acc. No. - Miss. Day 1", TimeAccountTVX."No.");
            if not EmployeeFieldLineTVX.IsEmpty then
                exit; // found = approved
        until (TimeAccountTVX.Next() = 0);

        Error(PostingNotApprovedErr); // not found = not approved
    end;

    local procedure IsApprovalNecessaryFromSetup(): Boolean
    begin
        // TODO TempVision
        // TempVisionSetupVol3T.Get('1');
        // if (TempVisionSetupVol3T."HIS/PubHolApproval") and
        //    (TempVisionSetupVol3T."HIS/TAClassIndividual" = TempVisionSetupVol3T."HIS/TAClassIndividual"::" ")
        // then
        //     Error(AccountClassInvalidErr, TempVisionSetupVol3T.FieldCaption("HIS/PubHolApproval"), TempVisionSetupVol3T.TableCaption);
        // exit(TempVisionSetupVol3T."HIS/PubHolApproval");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSARelease ZDE Card", KVSPSAOnBeforeTestQuantity, '', false, false)]
    local procedure SkipLinesWithEmptyQuantity(var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSARelease ZDE Card", KVSPSAOnBeforeReleaseZDEHeader, '', false, false)]
    local procedure CheckZDEApprovalOnBeforeReleaseZDECard(var ZDEHeader: Record "KVSPSAZDE-Header")
    begin
        if ZDEHeader.IsTemporary then
            exit;

        if not IsApprovalNecessaryFromSetup() then
            exit;

        if CheckBaseCalenderChange(ZDEHeader.Date) then
            CheckTimeEntry(ZDEHeader.Date, ZDEHeader."No.");
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Card Post", KVSPSAOnBeforeCode, '', false, false)]
    // local procedure ReleaseZDECardOnBeforePost(var ZDEHeader: Record "KVSPSAZDE-Header"; var NoMessages: Boolean)
    // var
    //     TimeCheckSetupLoc: Record HISTimeCheckSetup;
    //     ReleaseZDECardLoc: Codeunit "KVSPSARelease ZDE Card";
    // begin
    //     if ZDEHeader.IsTemporary then
    //         exit;

    //     TimeCheckSetupLoc.Get();
    //     if not TimeCheckSetupLoc."Auto Release on Posting" then
    //         exit;

    //     if ZDEHeader.Status = ZDEHeader.Status::open then
    //         ReleaseZDECardLoc.Run(ZDEHeader);
    // end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAZDE-Line", OnAfterDeleteEvent, '', false, false)]
    local procedure Sub_T5026243_OnAfterDelete(var Rec: Record "KVSPSAZDE-Line"; RunTrigger: Boolean)
    var
        ZDEHeader: Record "KVSPSAZDE-Header";
    begin
        if Rec.IsTemporary then
            exit;

        IF NOT ZDEHeader.GET(Rec."ZDE No.", Rec.Date) then
            exit;
        IF ZDEHeader.Status = ZDEHeader.Status::released then
            exit;

        CalcZDEHEaderBreakTime(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAZDE-Line", OnAfterModifyEvent, '', false, false)]
    local procedure Sub_T5026243_OnAfterModify(var Rec: Record "KVSPSAZDE-Line"; var xRec: Record "KVSPSAZDE-Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        CalcZDEHEaderBreakTime(Rec);
    end;
}
