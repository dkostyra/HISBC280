codeunit 50048 "HISSanction Check Mgt."
{
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";

    internal procedure InitSanctionCheckStatus(var CustVar: Record Customer)
    var
        SanctionCheckIsRequiredLoc: Boolean;
    begin
        // Initialize fields "Sanction Check Status", "Blocked", and "KVSKBABlockedBy"
        if CustVar.KVSKBAMaintenance = CustVar.KVSKBAMaintenance::"Maintenance Completed" then
            CustVar.FieldError(KVSKBAMaintenance);

        SalesReceivablesSetup.Get();
        SanctionCheckIsRequiredLoc := IsCustSanctionCheckRequiredOnFinishMaintenance(CustVar);

        InitCustSanctionCheckStatus2(CustVar, SanctionCheckIsRequiredLoc);
        SetBlockedWhenMaintenanceInProgress(CustVar, SanctionCheckIsRequiredLoc);
    end;

    internal procedure InitSanctionCheckStatus(var VendVar: Record Vendor)
    var
        SanctionCheckIsRequiredLoc: Boolean;
    begin
        // Initialize fields "Sanction Check Status", "Blocked", and "KVSKBABlockedBy"
        if VendVar.KVSKBAMaintenance = VendVar.KVSKBAMaintenance::"Maintenance Completed" then
            VendVar.FieldError(KVSKBAMaintenance);

        PurchasesPayablesSetup.Get();
        SanctionCheckIsRequiredLoc := IsVendSanctionCheckRequiredOnFinishMaintenance(VendVar);

        InitVendSanctionCheckStatus2(VendVar, SanctionCheckIsRequiredLoc);
        SetBlockedWhenMaintenanceInProgress(VendVar, SanctionCheckIsRequiredLoc);
    end;

    local procedure HISCheckSanctionBlockOnCustomer(Customer: Record Customer)
    var
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
    begin
        if not SAPInterfaceSetup.Get() then
            exit;
        if not SAPInterfaceSetup."Sanction check active" then
            exit;
        IF NOT SAPInterfaceSetup."Allow using Pending Status" then begin
            Customer.TestField(HISSanctionBlocked, false);
            if Customer."HISSanction Check Status" in [Enum::HISSanctionStatus::Failed, Enum::HISSanctionStatus::Pending] then
                Customer.FieldError("HISSanction Check Status");
        end else
            if Customer."HISSanction Check Status" in [Enum::HISSanctionStatus::Failed] then
                Customer.FieldError("HISSanction Check Status");
    end;

    local procedure HISCheckSanctionBlockOnVendor(Vendor: Record Vendor)
    var
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
    begin

        if not SAPInterfaceSetup.Get() then
            exit;
        if not SAPInterfaceSetup."Sanction check active" then
            exit;
        IF NOT SAPInterfaceSetup."Allow using Pending Status" then begin
            Vendor.TestField(HISSanctionBlocked, false);
            if Vendor."HISSanction Check Status" in [Enum::HISSanctionStatus::Failed, Enum::HISSanctionStatus::Pending] then
                Vendor.FieldError("HISSanction Check Status");
        end else
            if Vendor."HISSanction Check Status" in [Enum::HISSanctionStatus::Failed] then
                Vendor.FieldError("HISSanction Check Status");
    end;

    local procedure InitCustSanctionCheckStatus2(var CustVar: Record Customer; SanctionCheckIsRequiredPar: Boolean)
    begin
        CustVar."HISSanction Check Status" := InitializeSanctionCheckStatus(SanctionCheckIsRequiredPar);
    end;

    local procedure InitializeSanctionCheckStatus(SanctionCheckIsRequiredPar: Boolean): Enum HISSanctionStatus
    begin
        if SanctionCheckIsRequiredPar then
            exit(Enum::HISSanctionStatus::Pending);

        exit(Enum::HISSanctionStatus::NotRequired);
    end;

    local procedure InitVendSanctionCheckStatus2(var VendVar: Record Vendor; SanctionCheckIsRequiredPar: Boolean)
    begin
        VendVar."HISSanction Check Status" := InitializeSanctionCheckStatus(SanctionCheckIsRequiredPar);
    end;

    local procedure IsCustSanctionCheckRequiredOnFinishMaintenance(Customer: Record Customer) SanctionCheckIsRequired: Boolean
    var
        HISSapSetup: record "HISSAP Interface Setup";
    begin
        SanctionCheckIsRequired := false;
        HISSapSetup.Get();
        IF HISSapSetup."Sanction check active" then
            SanctionCheckIsRequired := true;
        IF Customer."HISSkip Sanction Check" then
            SanctionCheckIsRequired := false;
        exit(SanctionCheckIsRequired);
    end;

    local procedure IsVendSanctionCheckRequiredOnFinishMaintenance(Vendor: Record Vendor) SanctionCheckIsRequired: Boolean
    var
        HISSapSetup: record "HISSAP Interface Setup";
    begin
        SanctionCheckIsRequired := false;
        IF HISSapSetup."Sanction check active" then
            SanctionCheckIsRequired := true;
        IF Vendor."HISSkip Sanction Check" then
            SanctionCheckIsRequired := false;
        exit(SanctionCheckIsRequired);
    end;

    local procedure SetBlockedWhenMaintenanceInProgress(var Customer: Record Customer; SanctionCheckIsRequiredPar: Boolean)
    begin
        // Set Blocked and "KVSKBABlockedBy" when customer maintenance is in progress
        // NOTE:
        // Field "Maintenance" must be updated before calling this function
        // Start KFW001.wme + kfw002.wme
        if Customer.KVSKBAMaintenance = Customer.KVSKBAMaintenance::"Maintenance Completed" then
            Customer.FieldError(Customer.KVSKBAMaintenance);

        if SanctionCheckIsRequiredPar then
            Customer.Validate(HISSanctionBlocked, true);
    end;

    local procedure SetBlockedWhenMaintenanceInProgress(var Vendor: Record Vendor; SanctionCheckIsRequiredPar: Boolean)
    begin
        // Set Blocked and "KVSKBABlockedBy" when customer maintenance is in progress
        // NOTE:
        // Field "Maintenance" must be updated before calling this function
        // Start KFW001.wme + kfw002.wme
        if Vendor.KVSKBAMaintenance = Vendor.KVSKBAMaintenance::"Maintenance Completed" then
            Vendor.FieldError(Vendor.KVSKBAMaintenance);

        if SanctionCheckIsRequiredPar then
            Vendor.Validate(HISSanctionBlocked, true);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnBeforeCheckBlockedCust, '', false, false)]
    local procedure CheckNotSanctionBlockedBeforeCheckBlockedCust(Customer: Record Customer)
    begin
        HISCheckSanctionBlockOnCustomer(Customer);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnBeforeCheckBlockedCustOnJnls, '', false, false)]
    local procedure CheckNotSanctionBlockedeforeCheckBlockedCustOnJnls(Customer: Record Customer)
    begin
        HISCheckSanctionBlockOnCustomer(Customer);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, OnBeforeCheckBlockedVend, '', false, false)]
    local procedure OnBeforeCheckBlockedVend(Vendor: Record Vendor)
    begin
        HISCheckSanctionBlockOnVendor(Vendor);
    end;
}
