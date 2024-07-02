codeunit 50135 HISExtendKVSKBASalesLib
{
    // New KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBASalesLib, OnBeforeTransferProductCommissionGroup, '', false, false)]
    local procedure CheckJobGroupBeforeOnBeforeTransferProductCommissionGroup(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        IsHandled := UseCommissionGroupFromJob(SalesLine);
    end;

    local procedure UseCommissionGroupFromJob(SalesLine: Record "Sales Line"): Boolean;
    var
        Job: Record Job;
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        if SalesLine."Job No." = '' then
            exit(false);

        SalesReceivablesSetup.Get();
        if not SalesReceivablesSetup."HISUse Job Commission Grp." then
            exit(false);

        Job.Get(SalesLine."Job No.");

        exit(Job."HISProduct Comm. Grp. Code" <> '');
    end;
}