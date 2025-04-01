codeunit 50119 "HISExt. ZDE-Header"
{
    var
        C_KVS_CancelError: Label 'Abbruch durch Benutzer.';
        C_KVS_NoCapaEntryAvailConfirm: Label 'No planned hours (with regard of absence entries (%2 hours)) are defined for %1. Do you want to record times nevertheless?';

    local procedure CheckWarningIfNoCapForRes(var ZDEHeaderVar: Record "KVSPSAZDE-Header")
    var
        TimeCheckSetupLoc: Record HISTimeCheckSetup;
        ResourceLoc: Record Resource;
    begin
        TimeCheckSetupLoc.Get();
        if not TimeCheckSetupLoc."Warning On Days Without Cap." then
            exit;

        ZDEHeaderVar.TestField("No.");

        ResourceLoc.Reset();
        ResourceLoc.Get(ZDEHeaderVar."No.");
        ResourceLoc.SetRange("Date Filter", ZDEHeaderVar.Date);
        ResourceLoc.CalcFields(Capacity, "KVSPSAAbsence Qty.");
        if ResourceLoc.Capacity - ResourceLoc."KVSPSAAbsence Qty." <= 0 then
            if not Confirm(C_KVS_NoCapaEntryAvailConfirm, false, ZDEHeaderVar.Date, ResourceLoc."KVSPSAAbsence Qty.") then
                Error(C_KVS_CancelError);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAZDE-Header", OnAfterInsertEvent, '', false, false)]
    local procedure CheckCapacityAfterInsertRecord(var Rec: Record "KVSPSAZDE-Header"; RunTrigger: Boolean)
    begin
        CheckWarningIfNoCapForRes(Rec);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAGet Activity Management", 'KVSPSAOnAfterFilterTempBudgetLines', '', true, true)]
    local procedure MyProcedure(var JobBudgetLine: Record "KVSPSA Job Budget Line"; ResourceNo: Code[20]);
    var
        Resource: Record Resource;
    begin
        if not Resource.Get(ResourceNo) then
            exit;
        if Resource."Resource Group No." = '' then
            JobbudgetLine.SetFilter("No.", '%1|%2', ResourceNo, '')
        else
            JobbudgetLine.SetFilter("No.", '%1|%2|%3', ResourceNo, Resource."Resource Group No.", '')

    end;
}
