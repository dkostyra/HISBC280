codeunit 50009 HISZDEReleaseManagement
{
    trigger OnRun()
    begin
        Error(PostingNotApprovedErr);
    end;

    var
        NoTimeAccountFoundErr: Label 'No approval account was found.  This is required for the activated vacation approval.';
        PostingNotApprovedErr: Label 'Time posting on a Sunday or holiday without approval is not allowed. Please make a request via soft terminal!';

    internal procedure CheckBaseCalenderChange(PostingDate: Date): Boolean
    var
        BaseCalendar: Record "Base Calendar";
        CustomizedCalendarChange: Record "Customized Calendar Change";
        Date: Record Date;
        ResourcesSetupLoc: Record "Resources Setup";
        CalendarManagement: Codeunit "Calendar Management";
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
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        if not JobsSetup.HISCalculateBreakTimeZDEHeader then
            exit;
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
                    if ZDELinePar."End Time" <> 0T then
                        ZDEHeaderLoc.Validate("To Time", ZDELinePar."End Time");
            ZDEHeaderLoc.CalcFields("Qty. Allocated");
            ZDEHeaderLoc.Validate("Break Time", ((ZDEHeaderLoc."To Time" - ZDEHeaderLoc."From Time") / 3600000) - (ZDEHeaderLoc."Qty. Allocated"));
            ZDEHeaderLoc.Modify(true);
        end;
    end;

    local procedure CheckTimeEntry(PostingDate: Date; ResourceNo: Code[20])
    var
        EmployeeFieldLineTVX: Record EmployeeFieldLineTVX;
        EmployeeTVX: Record EmployeeTVX;
        TimeAccountTVX: Record TimeAccountTVX;
        UserSetup: Record "User Setup";
    begin
        // Find User and tempvision employee
        UserSetup.SetRange("KVSPSAResource No.", ResourceNo);
        UserSetup.FindFirst();
#pragma warning disable AA0210
        EmployeeTVX.SetRange("Employee User ID", UserSetup."User ID");
#pragma warning restore AA0210
        EmployeeTVX.FindFirst();

        HISOnTimeAccountSetfilter(TimeAccountTVX, PostingDate, ResourceNo);
        if TimeAccountTVX.GetFilters() = '' then
            error('Hörmann Tempvision Bridgeapp fehlt.');
        if not TimeAccountTVX.FindSet(false) then
            Error(NoTimeAccountFoundErr);

        repeat
            // find time entry for time account
            EmployeeFieldLineTVX.Reset();
            EmployeeFieldLineTVX.SetRange("W/Employee No.", EmployeeTVX."No.");
            //EmployeeFieldLineTVX.SetRange("W/From Date", PostingDate);
            EmployeeFieldLineTVX.SetFilter("W/From Date", '<=%1', PostingDate);
            EmployeeFieldLineTVX.SetFilter("W/To Date", '>=%1', PostingDate);
            EmployeeFieldLineTVX.SetRange("W/Status Appl. Management", EmployeeFieldLineTVX."W/Status Appl. Management"::Approved);
            EmployeeFieldLineTVX.SetRange("W/Time Acc. No. - Miss. Day 1", TimeAccountTVX."No.");
            if not EmployeeFieldLineTVX.IsEmpty then
                exit; // found = approved
        until (TimeAccountTVX.Next() = 0);

        Error(PostingNotApprovedErr); // not found = not approved
    end;

    local procedure IsApprovalNecessaryFromSetup() IsApprovalNecessary: Boolean
    begin
        HISOnIsApprovalNecessary(IsApprovalNecessary);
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSARelease ZDE Card", KVSPSAOnBeforeTestQuantity, '', false, false)]
    local procedure SkipLinesWithEmptyQuantity(var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAZDE-Line", OnAfterDeleteEvent, '', false, false)]
    local procedure Sub_T5026243_OnAfterDelete(var Rec: Record "KVSPSAZDE-Line"; RunTrigger: Boolean)
    var
        ZDEHeader: Record "KVSPSAZDE-Header";
    begin
        if Rec.IsTemporary then
            exit;

        if not ZDEHeader.Get(Rec."ZDE No.", Rec.Date) then
            exit;
        if ZDEHeader.Status = ZDEHeader.Status::released then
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

    [IntegrationEvent(false, false)]
    local procedure HISOnIsApprovalNecessary(var IsApprovalNecessary: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure HISOnTimeAccountSetfilter(var TimeAccountTVX: Record TimeAccountTVX; PostingDate: Date; ResourceNo: Code[20]);
    begin
    end;
}
