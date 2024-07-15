codeunit 50136 HISExtendKBAMAndatoryFieldsLib
{
    // NEw KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMandatoryFieldsLib, OnAfterEditCust, '', false, false)]
    local procedure SetSanctionStatusPendingOnAfterEditCust(var Customer: Record Customer)
    var
        ZerberusSanctionCheckMgtLoc: Codeunit "Zerberus Sanction Check Mgt.";
    begin
        ZerberusSanctionCheckMgtLoc.SetSanctionCheckStatusPendingOnCust(Customer, true);
        Customer.Modify();
    end;

    // NEw KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMandatoryFieldsLib, OnBeforeFinishCust, '', false, false)]
    local procedure SaveSanctionStatus(var Customer: Record Customer)
    var
        HISSingleInstanceManagement: Codeunit HISSingleInstanceManagement;
        ZerberusSanctionCheckMgtLoc: Codeunit "Zerberus Sanction Check Mgt.";
        StatusIsPending: Boolean;
    begin
        StatusIsPending := Customer."HISSanction Check Status" = Enum::HISSanctionStatus::Pending;
        HISSingleInstanceManagement.SetSanctionCheckSTatusPending(StatusIsPending);
    end;

    // NEw KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMandatoryFieldsLib, OnAfterFinishCust, '', false, false)]
    local procedure SetSanctionStatus(var Customer: Record Customer)
    var
        HISSingleInstanceManagement: Codeunit HISSingleInstanceManagement;
        ZerberusSanctionCheckMgtLoc: Codeunit "Zerberus Sanction Check Mgt.";
        StatusIsPending: Boolean;
    begin
        if HISSingleInstanceManagement.GetSanctionCheckSTatusPending() then
            ZerberusSanctionCheckMgtLoc.SetSanctionCheckStatusPendingOnCust(Customer, false);

        ZerberusSanctionCheckMgtLoc.CheckCustomerOnAfterFinishModify(Customer);
    end;

    // NEw KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMandatoryFieldsLib, OnAfterEditVend, '', false, false)]
    local procedure SetSanctionStatusPendingOnAfterEditVend(var Vendor: Record Vendor)
    var
        ZerberusSanctionCheckMgtLoc: Codeunit "Zerberus Sanction Check Mgt.";
    begin
        ZerberusSanctionCheckMgtLoc.SetSanctionCheckStatusPendingOnVend(Vendor, true);
        Vendor.Modify();
    end;

    // NEw KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMandatoryFieldsLib, OnBeforeFinishVend, '', false, false)]
    local procedure SaveSanctionStatusVendor(var Vendor: Record Vendor)
    var
        HISSingleInstanceManagement: Codeunit HISSingleInstanceManagement;
        ZerberusSanctionCheckMgtLoc: Codeunit "Zerberus Sanction Check Mgt.";
        StatusIsPending: Boolean;
    begin
        StatusIsPending := Vendor."HISSanction Check Status" = Enum::HISSanctionStatus::Pending;
        HISSingleInstanceManagement.SetSanctionCheckSTatusPending(StatusIsPending);
    end;

    // NEw KBA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMandatoryFieldsLib, OnAfterFinishVend, '', false, false)]
    local procedure SetSanctionStatusVendor(var Vendor: Record Vendor)
    var
        HISSingleInstanceManagement: Codeunit HISSingleInstanceManagement;
        ZerberusSanctionCheckMgtLoc: Codeunit "Zerberus Sanction Check Mgt.";
        StatusIsPending: Boolean;
    begin
        if HISSingleInstanceManagement.GetSanctionCheckSTatusPending() then
            ZerberusSanctionCheckMgtLoc.SetSanctionCheckStatusPendingOnVend(Vendor, false);

        ZerberusSanctionCheckMgtLoc.CheckVendorOnAfterFinishModify(Vendor);
    end;
}