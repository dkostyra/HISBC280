codeunit 50135 HISExtendKVSKBASalesLib
{
    // New KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBASalesLib, OnBeforeTransferProductCommissionGroupCodeFromGLAccount, '', false, false)]
    local procedure CheckJobGroupBeforeTransferProductCommissionGroupCodeFromGLAccount(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        IsHandled := UseCommissionGroupFromJob(SalesLine);
    end;

    // New KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBASalesLib, OnBeforeTransferProductCommissionGroupCodeFromItem, '', false, false)]
    local procedure CheckJobGroupBeforeTransferProductCommissionGroupCodeFromItem(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        IsHandled := UseCommissionGroupFromJob(SalesLine);
    end;

    // New KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBASalesLib, OnBeforeTransferProductCommissionGroupCodeFromResource, '', false, false)]
    local procedure CheckJobGroupBeforeTransferProductCommissionGroupCodeFromResource(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        IsHandled := UseCommissionGroupFromJob(SalesLine);
    end;

    // New KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBASalesLib, OnBeforeTransferProductCommissionGroupCodeFromItemCharge, '', false, false)]
    local procedure CheckJobGroupBeforeTransferProductCommissionGroupCodeFromItemCharge(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        IsHandled := UseCommissionGroupFromJob(SalesLine);
    end;

    // New KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBASalesLib, OnBeforeTransferProductCommissionGroupCodeFromFixedAsset, '', false, false)]
    local procedure CheckJobGroupBeforeTransferProductCommissionGroupCodeFromFixedAsset(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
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