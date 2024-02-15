codeunit 50119 "HISExt. ZDE-Header"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     79           New Functions: PrintTVCard, PrintJobTimeEntryPerEmployee, PrintJobEntryPerEmployee
    //                         0138         New Function CheckWarningIfNoCapForRes


    trigger OnRun()
    begin
    end;

    var
        C_KVS_NoCapaEntryAvailConfirm: Label 'No planned hours (with regard of absence entries (%2 hours)) are defined for %1. Do you want to record times nevertheless?';
        C_KVS_CancelError: Label 'Abbruch durch Benutzer.';

    [EventSubscriber(ObjectType::Table, 5026244, 'OnAfterInsertEvent', '', false, false)]
    local procedure CheckCapacityAfterInsertRecord(var Rec: Record "KVSPSAZDE-Header"; RunTrigger: Boolean)
    begin
        CheckWarningIfNoCapForRes(Rec);
    end;

    internal procedure PrintTVCard(var ZDEHeaderVar: Record "KVSPSAZDE-Header")
    var
        EmployeeTLoc: Record "EmployeeTVX";
        ResourceLoc: Record Resource;
        TimeCardTLoc: Report "TimeCardTVX";
    begin
        ZDEHeaderVar.TestField("Res.-No.");
        ZDEHeaderVar.TestField(Date);

        EmployeeTLoc.SetRange("Employee No. - Resource", ZDEHeaderVar."Res.-No.");
        EmployeeTLoc.FindFirst;
        // ToDo : Missing Functions in Report TimeCardT
        // TimeCardTLoc.SetEmployeeNo(EmployeeTLoc."No.");
        // TimeCardTLoc.SetDate(ZDEHeaderVar.Date);
        TimeCardTLoc.SetTableView(EmployeeTLoc);
        TimeCardTLoc.RunModal;
    end;
    // ToDo : Missing Report "Job-Time Entr. per Employee/J."
    // internal procedure PrintJobTimeEntryPerEmployee(var ZDEHeaderVar: Record "KVSPSAZDE-Header")
    // var
    //     JobTimeLedgerEntryLoc: Record KVSPSAJobTimeLedgerEntry;
    // begin
    //     ZDEHeaderVar.TestField("Res.-No.");
    //     ZDEHeaderVar.TestField(Date);
    //     JobTimeLedgerEntryLoc.Reset;
    //     JobTimeLedgerEntryLoc.SetRange("Resource No.", ZDEHeaderVar."Res.-No.");
    //     JobTimeLedgerEntryLoc.SetRange("Posting Date", CalcDate('<-CM>', ZDEHeaderVar.Date), CalcDate('<+CM>', ZDEHeaderVar.Date));
    //     REPORT.Run(REPORT::"Job-Time Entr. per Employee/J.", true, true, JobTimeLedgerEntryLoc);
    // end;
    // ToDo : Missing Report "Job-Entries per Employee/J."
    // internal procedure PrintJobEntryPerEmployee(var ZDEHeaderVar: Record "KVSPSAZDE-Header")
    // var
    //     JobLedgerEntryLoc: Record "Job Ledger Entry";
    // begin
    //     ZDEHeaderVar.TestField("Res.-No.");
    //     ZDEHeaderVar.TestField(Date);
    //     JobLedgerEntryLoc.Reset;
    //     JobLedgerEntryLoc.SetRange(Type, JobLedgerEntryLoc.Type::Resource);
    //     JobLedgerEntryLoc.SetRange("No.", ZDEHeaderVar."Res.-No.");
    //     JobLedgerEntryLoc.SetRange("Posting Date", CalcDate('<-CM>', ZDEHeaderVar.Date), CalcDate('<+CM>', ZDEHeaderVar.Date));
    //     JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
    //     REPORT.Run(REPORT::"Job-Entries per Employee/J.", true, true, JobLedgerEntryLoc);
    // end;

    local procedure CheckWarningIfNoCapForRes(var ZDEHeaderVar: Record "KVSPSAZDE-Header")
    var
        TimeCheckSetupLoc: Record "HISTime Check Setup";
        ResourceLoc: Record Resource;
    begin
        TimeCheckSetupLoc.Get;
        if not TimeCheckSetupLoc."Warning On Days Without Cap." then begin
            exit;
        end;

        ZDEHeaderVar.TestField("Res.-No.");

        ResourceLoc.Reset;
        ResourceLoc.Get(ZDEHeaderVar."Res.-No.");
        ResourceLoc.SetRange("Date Filter", ZDEHeaderVar.Date);
        ResourceLoc.CalcFields(Capacity, "KVSPSAAbsence Qty.");
        if ResourceLoc.Capacity - ResourceLoc."KVSPSAAbsence Qty." <= 0 then begin
            if not Confirm(C_KVS_NoCapaEntryAvailConfirm, false, ZDEHeaderVar.Date, ResourceLoc."KVSPSAAbsence Qty.") then begin
                Error(C_KVS_CancelError);
            end;
        end;
    end;
}

