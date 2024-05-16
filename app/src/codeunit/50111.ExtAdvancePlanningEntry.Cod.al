codeunit 50111 "HISExt. Advance Planning Entry"
{
    [EventSubscriber(ObjectType::Table, Database::"KVSADVAdvance Planning Entry", OnBeforeTestFieldAdvanceInvoiceNo, '', false, false)]
    local procedure SkipTestFieldOnBeforeTestFieldAdvanceInvoiceNo(var KVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry"; xKVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry"; var IsHandled: Boolean)
    begin
        if xKVSADVAdvancePlanningEntry."KVSPSAADVMilestone passed" <> KVSADVAdvancePlanningEntry."KVSPSAADVMilestone passed" then
            IsHandled := true;
    end;
}

