codeunit 50131 HISHRCockpitAgilesMgt
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnUpsertData, '', false, false)]
    local procedure UpdateAwfEmployeeOnUpsertData(var HRCockpit: Record "KVSPSAHR Cockpit"; Employee: Record Employee)
    begin
        if HRCockpit.IsTemporary then
            exit;
        UpsertAwfEmployee(HRCockpit);
        codeunit 50131 HISHRCockpitAgilesMgt
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnUpsertData, '', false, false)]
    local procedure UpdateAwfEmployeeOnUpsertData(var HRCockpit: Record "KVSPSAHR Cockpit"; Employee: Record Employee)
    begin
        if HRCockpit.IsTemporary then
            exit;
        UpsertAwfEmployee(HRCockpit);
    end;

    local procedure UpsertAwfEmployee(var HRCockpit: Record "KVSPSAHR Cockpit")
    VAR
        HumanResourcesSetup: Record "Human Resources Setup";
        AWFEmployee: Record "aWF - Employee";
        NewRecord: Boolean;
    begin
        HumanResourcesSetup.Get();
        if not HumanResourcesSetup."HISUse Agiles Workflow" then
            exit;

        if HRCockpit."User ID" <> '' then begin
            NewRecord := false;
            if not AWFEmployee.Get(HRCockpit."Employee No.") then begin
                NewRecord := true;
                AWFEmployee.INIT();
                AWFEmployee.Code := HRCockpit."Employee No.";
#pragma warning disable AA0139        
                AWFEmployee."Created By" := UserId;
#pragma warning restore AA0139                
                AWFEmployee."Created On" := Today;
                AWFEmployee."Created At" := Time;
                AWFEmployee.Insert();
                AWFEmployee.SetRange("Employee No.", HRCockpit."Employee No.");
                if not AWFEmployee.FindFirst() then begin
                    AWFEmployee.Reset();
                    NewRecord := true;
                    AWFEmployee.INIT();
                    AWFEmployee.Code := HRCockpit."Employee No.";
#pragma warning disable AA0139
                    AWFEmployee."Created By" := UserId;
#pragma warning restore AA0139
                    AWFEmployee."Created On" := Today;
                    AWFEmployee."Created At" := Time;
                    AWFEmployee.Insert();
                end;
            end;
#pragma warning disable AA0139
            AWFEmployee.Name := HRCockpit.GetFullName(maxstrlen(AWFEmployee.Name));
#pragma warning restore AA0139
            AWFEmployee."Salesperson/Purchaser Code" := HRCockpit."Salesperson Code";
            AWFEmployee."Employee No." := HRCockpit."Employee No.";
            AWFEmployee."Resource No." := HRCockpit."Resource No.";
            AWFEmployee."E-Mail" := HRCockpit."E-Mail Business";
            AWFEmployee."User ID" := HRCockpit."User ID";
            AWFEmployee."E-mail about Team To-do Chgs." := AWFEmployee."E-Mail" <> '';
            if not NewRecord then begin
#pragma warning disable AA0139        
                AWFEmployee."Changed By" := UserId;
#pragma warning restore AA0139                
                AWFEmployee."Changed On" := Today;
                AWFEmployee."Changed At" := Time;
            end;
            OnUpsertAwfEmployee(HRCockpit, AWFEmployee);
            AWFEmployee.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnUpsertAwfEmployee(var HRCockpit: Record "KVSPSAHR Cockpit"; VAR AWFEmployee: Record "aWF - Employee")
    begin
    end;
}