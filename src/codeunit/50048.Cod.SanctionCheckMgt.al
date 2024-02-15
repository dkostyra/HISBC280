codeunit 50048 "HISSanction Check Mgt."
{
    // ToDo : Sanction Check
    /*

    trigger OnRun()
    begin
    end;

    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";

    internal procedure InitCustSanctionCheckStatus(var CustVar: Record Customer)
    var
        SanctionCheckIsRequiredLoc: Boolean;
    begin
        // Initialize fields "Sanction Check Status", "Blocked", and "KVSKBABlockedBy"

        with CustVar do begin
            if KVSKBAMaintenance = KVSKBAMaintenance::"Maintenance Completed" then
                FieldError(KVSKBAMaintenance);

            SalesReceivablesSetup.Get;
            SanctionCheckIsRequiredLoc := IsCustSanctionCheckRequiredOnFinishMaintenance(CustVar);

            InitCustSanctionCheckStatus2(CustVar, SanctionCheckIsRequiredLoc);
            SetCustBlockedWhenMaintenanceInProgress(CustVar, SalesReceivablesSetup.KVSKBACheckMandatoryFieldsCust, SanctionCheckIsRequiredLoc);
        end; // WITH CustVar DO
    end;

    internal procedure InitVendSanctionCheckStatus(var VendVar: Record Vendor)
    var
        SanctionCheckIsRequiredLoc: Boolean;
    begin
        // Initialize fields "Sanction Check Status", "Blocked", and "KVSKBABlockedBy"

        with VendVar do begin
            if KVSKBAMaintenance = KVSKBAMaintenance::"Maintenance Completed" then
                FieldError(KVSKBAMaintenance);

            PurchasesPayablesSetup.Get;
            SanctionCheckIsRequiredLoc := IsVendSanctionCheckRequiredOnFinishMaintenance(VendVar);

            InitVendSanctionCheckStatus2(VendVar, SanctionCheckIsRequiredLoc);
            SetVendBlockedWhenMaintenanceInProgress(VendVar, PurchasesPayablesSetup.KVSKBACheckMandFieldsVendor, SanctionCheckIsRequiredLoc);
        end; // WITH VendVar DO
    end;

    local procedure IsCustSanctionCheckRequiredOnFinishMaintenance(CustPar: Record Customer) SanctionCheckIsRequired: Boolean
    begin
        SanctionCheckIsRequired := false;

        exit(SanctionCheckIsRequired);
    end;

    local procedure IsVendSanctionCheckRequiredOnFinishMaintenance(VendPar: Record Vendor) SanctionCheckIsRequired: Boolean
    begin
        SanctionCheckIsRequired := false;

        exit(SanctionCheckIsRequired);
    end;

    local procedure InitCustSanctionCheckStatus2(var CustVar: Record Customer; SanctionCheckIsRequiredPar: Boolean)
    begin
        // Initialize field "Sanction Check Status"

        with CustVar do begin
            if SanctionCheckIsRequiredPar then begin
                if "KVSKBABlockedBy" <> "KVSKBABlockedBy"::"Sanction Check (Document)" then begin
                    "HISSanction Check Status" := "HISSanction Check Status"::Pending;
                end;
            end else begin
                "HISSanction Check Status" := "HISSanction Check Status"::"Not Required";
            end;
        end; // WITH CustVar DO
    end;

    local procedure InitVendSanctionCheckStatus2(var VendVar: Record Vendor; SanctionCheckIsRequiredPar: Boolean)
    begin
        // Initialize field "Sanction Check Status"

        with VendVar do begin
            if SanctionCheckIsRequiredPar then begin
                if "KVSKBABlockedBy" <> "KVSKBABlockedBy"::"Sanction Check (Document)" then begin
                    "HISSanction Check Status" := "HISSanction Check Status"::Pending;
                end;
            end else begin
                "HISSanction Check Status" := "HISSanction Check Status"::"Not Required";
            end;
        end; // WITH VendVar DO
    end;

    local procedure SetCustBlockedWhenMaintenanceInProgress(var CustVar: Record Customer; MandatoryFieldsCheckIsRequiredPar: Boolean; SanctionCheckIsRequiredPar: Boolean)
    begin
        // Set Blocked and "KVSKBABlockedBy" when customer maintenance is in progress

        // NOTE:
        // Field "Maintenance" must be updated before calling this function

        // Start KFW001.wme + kfw002.wme
        with CustVar do begin
            if KVSKBAMaintenance = KVSKBAMaintenance::"Maintenance Completed" then
                FieldError(KVSKBAMaintenance);

            if MandatoryFieldsCheckIsRequiredPar or SanctionCheckIsRequiredPar then begin
                Validate(Blocked, Blocked::All);

                if SanctionCheckIsRequiredPar then begin
                    if "KVSKBABlockedBy" <> "KVSKBABlockedBy"::"Sanction Check (Document)" then begin
                        if MandatoryFieldsCheckIsRequiredPar then begin
                            "KVSKBABlockedBy" := "KVSKBABlockedBy"::"Mandat. Fields & Sanction Check";
                        end else begin
                            "KVSKBABlockedBy" := "KVSKBABlockedBy"::"Sanction Check";
                        end;
                    end; // Not blocked by document sanction check
                end else begin
                    "KVSKBABlockedBy" := "KVSKBABlockedBy"::"Checking Mandatory Fields";
                end; // No sanction check required
            end else begin
                // No check required
                Validate(Blocked, "Blocked (User)");

                if Blocked = Blocked::" " then begin
                    "KVSKBABlockedBy" := "KVSKBABlockedBy"::" ";
                end else begin
                    "KVSKBABlockedBy" := "KVSKBABlockedBy"::User;
                end;
            end;
        end; // WITH CustVar DO
        // Stop KFW001.wme + kfw002.wme
    end;

    local procedure SetVendBlockedWhenMaintenanceInProgress(var VendVar: Record Vendor; MandatoryFieldsCheckIsRequiredPar: Boolean; SanctionCheckIsRequiredPar: Boolean)
    begin
        // Set Blocked and "KVSKBABlockedBy" when vendor maintenance is in progress

        // NOTE:
        // Field "Maintenance" must be updated before calling this function

        // Start KFW001.wme + kfw002.wme
        with VendVar do begin
            if KVSKBAMaintenance = KVSKBAMaintenance::"Maintenance Completed" then
                FieldError(KVSKBAMaintenance);

            if MandatoryFieldsCheckIsRequiredPar or SanctionCheckIsRequiredPar then begin
                Validate(Blocked, Blocked::All);

                if SanctionCheckIsRequiredPar then begin
                    if "KVSKBABlockedBy" <> "KVSKBABlockedBy"::"Sanction Check (Document)" then begin
                        if MandatoryFieldsCheckIsRequiredPar then begin
                            "KVSKBABlockedBy" := "KVSKBABlockedBy"::"Mandat. Fields & Sanction Check";
                        end else begin
                            "KVSKBABlockedBy" := "KVSKBABlockedBy"::"Sanction Check";
                        end;
                    end; // Not blocked by document sanction check
                end else begin
                    "KVSKBABlockedBy" := "KVSKBABlockedBy"::"Checking Mandatory Fields";
                end; // No sanction check required
            end else begin
                // No check required
                Validate(Blocked, "Blocked (User)");

                if Blocked = Blocked::" " then begin
                    "KVSKBABlockedBy" := "KVSKBABlockedBy"::" ";
                end else begin
                    "KVSKBABlockedBy" := "KVSKBABlockedBy"::User;
                end;
            end;
        end; // WITH VendVar DO
        // Stop KFW001.wme + kfw002.wme
    end;
    */
}

