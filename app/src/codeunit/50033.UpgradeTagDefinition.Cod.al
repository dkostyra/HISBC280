codeunit 50033 HISUpgradeTagDefinition
{
    internal procedure ActivateContinia(): Code[250]
    var
        TagNameTok: Label 'HIS Activate Continia', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure AddAllUpgradeTagsForInstallCompany()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if not UpgradeTag.HasUpgradeTag(ReplaceObsoleteFieldsinaWFTemplate()) then
            UpgradeTag.SetUpgradeTag(ReplaceObsoleteFieldsinaWFTemplate());
        if not UpgradeTag.HasUpgradeTag(SetExtendedPurchasePrices()) then
            UpgradeTag.SetUpgradeTag(SetExtendedPurchasePrices());
        if not UpgradeTag.HasUpgradeTag(SetExtendedSalesPrices()) then
            UpgradeTag.SetUpgradeTag(SetExtendedSalesPrices());
        if not UpgradeTag.HasUpgradeTag(DeleteEmptyItemPurchasePrices()) then
            UpgradeTag.SetUpgradeTag(DeleteEmptyItemPurchasePrices());
        if not UpgradeTag.HasUpgradeTag(SetFeatureToNewPriceLogic()) then
            UpgradeTag.SetUpgradeTag(SetFeatureToNewPriceLogic());
        if not UpgradeTag.HasUpgradeTag(CheckNewPriceLists()) then
            UpgradeTag.SetUpgradeTag(CheckNewPriceLists());
        if not UpgradeTag.HasUpgradeTag(UpdateAdditions()) then
            UpgradeTag.SetUpgradeTag(UpdateAdditions());
        if not UpgradeTag.HasUpgradeTag(UpdateCompanyInformation()) then
            UpgradeTag.SetUpgradeTag(UpdateCompanyInformation());
        if not UpgradeTag.HasUpgradeTag(UpdateJobsSetup()) then
            UpgradeTag.SetUpgradeTag(UpdateJobsSetup());
        if not UpgradeTag.HasUpgradeTag(UpdateaWFJobQueue()) then
            UpgradeTag.SetUpgradeTag(UpdateaWFJobQueue());
        if not UpgradeTag.HasUpgradeTag(ActivateContinia()) then
            UpgradeTag.SetUpgradeTag(ActivateContinia());
        if not UpgradeTag.HasUpgradeTag(CreateOPPSetup()) then
            UpgradeTag.SetUpgradeTag(CreateOPPSetup());
        if not UpgradeTag.HasUpgradeTag(UpdateGLAccountSetup()) then
            UpgradeTag.SetUpgradeTag(UpdateGLAccountSetup());
        if not UpgradeTag.HasUpgradeTag(UpdateReportSelections()) then
            UpgradeTag.SetUpgradeTag(UpdateReportSelections());
        if not UpgradeTag.HasUpgradeTag(UpdateJobs()) then
            UpgradeTag.SetUpgradeTag(UpdateJobs());
        if not UpgradeTag.HasUpgradeTag(UpdateJobQueue()) then
            UpgradeTag.SetUpgradeTag(UpdateJobQueue());
        if not UpgradeTag.HasUpgradeTag(InitHRFieldSettingSetup()) then
            UpgradeTag.SetUpgradeTag(InitHRFieldSettingSetup());
        if not UpgradeTag.HasUpgradeTag(ReplaceObsoleteFieldsInaWF()) then
            UpgradeTag.SetUpgradeTag(ReplaceObsoleteFieldsInaWF());
        if not UpgradeTag.HasUpgradeTag(InitHandymanSetup()) then
            UpgradeTag.SetUpgradeTag(InitHandymanSetup());
        if not UpgradeTag.HasUpgradeTag(AllowZerberusStatusPendingInSAPSetup()) then
            UpgradeTag.SetUpgradeTag(AllowZerberusStatusPendingInSAPSetup());
        if not UpgradeTag.HasUpgradeTag(DeactivateVATPeriodControlInGLSetup()) then
            UpgradeTag.SetUpgradeTag(DeactivateVATPeriodControlInGLSetup());
        if not UpgradeTag.HasUpgradeTag(RemoveAllowVATDateFromVATSetup()) then
            UpgradeTag.SetUpgradeTag(RemoveAllowVATDateFromVATSetup());
        if not UpgradeTag.HasUpgradeTag(DeleteObsolteteCUFromDCTemplate()) then
            UpgradeTag.SetUpgradeTag(DeleteObsolteteCUFromDCTemplate());
        if not UpgradeTag.HasUpgradeTag(ReplaceObsoleteCreatedOnInaWF()) then
            UpgradeTag.SetUpgradeTag(ReplaceObsoleteCreatedOnInaWF());
        if not UpgradeTag.HasUpgradeTag(ReplaceObsoleteFieldInMandatoryCheckField()) then
            UpgradeTag.SetUpgradeTag(ReplaceObsoleteFieldInMandatoryCheckField());
        if not UpgradeTag.HasUpgradeTag(SetHISInternalFromKVSKBAInternalForContact()) then
            UpgradeTag.SetUpgradeTag(SetHISInternalFromKVSKBAInternalForContact());
        if not UpgradeTag.HasUpgradeTag(CreateJobQueueForTempvision()) then
            UpgradeTag.SetUpgradeTag(CreateJobQueueForTempvision());
        if not UpgradeTag.HasUpgradeTag(AdjustStatusOfJobPSPLineTemplate()) then
            UpgradeTag.SetUpgradeTag(AdjustStatusOfJobPSPLineTemplate());
        if not UpgradeTag.HasUpgradeTag(UpdateJobStatusLost()) then
            UpgradeTag.SetUpgradeTag(UpdateJobStatusLost());
        if not UpgradeTag.HasUpgradeTag(ReplaceObsoleteFieldInMandCheckFieldPayTerm()) then
            UpgradeTag.SetUpgradeTag(ReplaceObsoleteFieldInMandCheckFieldPayTerm());
    end;

    internal procedure ReplaceObsoleteFieldInMandCheckFieldPayTerm(): Code[250]
    var
        TagNameLok: Label 'Replaces obsolete Field KVSKBAPayment Terms Code in Mandatory Fields for Job';
    begin
        exit(TagNameLok);
    end;

    internal procedure UpdateJobStatusLost(): Code[250]
    var
        TagNameLok: Label 'Sets the Job Status to finished ans activates bool "Lost" when Status is "Lost"';
    begin
        exit(TagNameLok);
    end;

    internal procedure AdjustStatusOfJobPSPLineTemplate(): Code[250]
    var
        TagNameLok: Label 'Sets Job PSP Line Teplate Status to Open when Header Status is Order';
    begin
        exit(TagNameLok);
    end;

    internal procedure ReplaceObsoleteFieldInMandatoryCheckField(): Code[250]
    var
        TagNameLok: Label 'Deletes obsolete Field in Job Mandatory fields';
    begin
        exit(TagNameLok);

    end;

    internal procedure ReplaceObsoleteFieldsinaWFTemplate(): Code[250]
    var
        TagNameLok: Label 'Replaces obsolete Editing page IDs in aWF Templates';
    begin
        exit(TagNameLok);
    end;

    internal procedure CreateJobQueueForTempvision(): Code[250]
    var
        TagNameLok: Label 'Creates Job Queue Entries for TempVision Codeunits';
    begin
        exit(TagNameLok);
    end;

    internal procedure AllowZerberusStatusPendingInSAPSetup(): Code[250]
    var
        TagNameLok: Label 'Allow using Status Pending Zerberus', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure CheckNewPriceLists(): Code[250]
    var
        TagNameTok: Label 'HIS Check and activate new price list', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure CreateOPPSetup(): Code[250]
    var
        TagNameTok: Label 'HIS Create OPP Setup', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure DeactivateVATPeriodControlInGLSetup(): Code[250]
    var
        TagNameLok: Label 'Deactivate "Control VAT Period" in G/L Setup', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure DeleteEmptyItemPurchasePrices(): Code[250]
    var
        TagNameTok: Label 'HIS Delete empty Purchase prices', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure DeleteObsolteteCUFromDCTemplate(): Code[250]
    var
        TagNameLok: Label 'Remove Codeunit 50002 in Step1 from CDC Template', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure InitHandymanSetup(): Code[250]
    var
        TagNameLok: Label 'HIS InitHandymanSetup', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure InitHRFieldSettingSetup(): Code[250]
    var
        TagNameLok: Label 'HIS Init HR Fieldsetting Setup', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure RemoveAllowVATDateFromUserSetup(): Code[250]
    var
        TagNameLok: Label 'Remove Allow VAT Date From and To in User Setup', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure RemoveAllowVATDateFromVATSetup(): Code[250]
    var
        TagNameLok: Label 'Remove Allow VAT Date From and To in VAT Setup', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure ReplaceObsoleteCreatedOnInaWF(): Code[250]
    var
        TagNameLok: Label 'Replace KVSPSACreatedAt with SystemCreatedAt in Agiles Workflow';
    begin
        exit(TagNameLok);
    end;

    internal procedure ReplaceObsoleteFieldsInaWF(): Code[250]
    var
        TagNameLok: Label 'HIS ReplaceObsoleteFieldsInaWF', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure SetExtendedPurchasePrices(): Code[250]
    var
        TagNameTok: Label 'HIS Set new Price logic purchase', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure SetExtendedSalesPrices(): Code[250]
    var
        TagNameTok: Label 'HIS Set new Price logic sales', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure SetFeatureToNewPriceLogic(): Code[250]
    var
        TagNameTok: Label 'HIS Set Feature to new Price logic', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure SetHISInternalFromKVSKBAInternalForContact(): Code[250]
    var
        TagNameLok: Label 'Set HIS Internal from obsolete Field KVSKBA Internal for Contacts';
    begin
        exit(TagNameLok);
    end;

    internal procedure UpdateAdditions(): Code[250]
    var
        TagNameTok: Label 'HIS Update Additions', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure UpdateaWFJobQueue(): Code[250]
    var
        TagNameTok: Label 'HIS Update aWF Job Queue', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure UpdateCompanyInformation(): Code[250]
    var
        TagNameTok: Label 'HIS Update Company Information', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure UpdateGLAccountSetup(): Code[250]
    var
        TagNameTok: Label 'HIS Update G/L Account Setup', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure UpdateJobQueue(): Code[250]
    var
        TagNameLok: Label 'HIS Update Job Queue for SAP Absence', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure UpdateJobs(): Code[250]
    var
        TagNameLok: Label 'HIS Update Adv. Planning Level in Jobs to "Job"', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure UpdateJobsSetup(): Code[250]
    var
        TagNameTok: Label 'HIS Update Jobs Setup', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure UpdatePurchSetup(): Code[250]
    var
        TagNameTok: Label 'HIS Update Purchases & Payables Setup', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure UpdateReportSelections(): Code[250]
    var
        TagNameLok: Label 'HIS Update Report Selections to Master Layout', Locked = true;
    begin
        exit(TagNameLok);
    end;

    internal procedure UpdateSalesSetup(): Code[250]
    var
        TagNameTok: Label 'HIS Update Sales & Receivables Setup', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure GetUpdateAccesscontrol(): Code[250]
    var
        TagNameTok: Label 'HIS FillAccessControlByPermissionSet 2025-06-18', Locked = true;
    begin
        exit(TagNameTok);
    end;

    internal procedure MigrateEquipmentSparePartPK(): Code[250]
    var
        TagNameTok: Label 'HIS Migrate EquipmentSparePart PK add LineNo', Locked = true;
    begin
        exit(TagNameTok);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure OnGetPerCompanyUpgradeTagsUpgradeTag(var PerCompanyUpgradeTags: List of [Code[250]])
    begin
        PerCompanyUpgradeTags.Add(SetExtendedPurchasePrices());
        PerCompanyUpgradeTags.Add(SetExtendedSalesPrices());
        PerCompanyUpgradeTags.Add(DeleteEmptyItemPurchasePrices());
        PerCompanyUpgradeTags.Add(SetFeatureToNewPriceLogic());
        PerCompanyUpgradeTags.Add(CheckNewPriceLists());
        PerCompanyUpgradeTags.Add(UpdateAdditions());
        PerCompanyUpgradeTags.Add(UpdateCompanyInformation());
        PerCompanyUpgradeTags.Add(UpdateJobsSetup());
        PerCompanyUpgradeTags.Add(UpdateaWFJobQueue());
        PerCompanyUpgradeTags.Add(ActivateContinia());
        PerCompanyUpgradeTags.Add(CreateOPPSetup());
        PerCompanyUpgradeTags.Add(UpdateGLAccountSetup());
        PerCompanyUpgradeTags.Add(UpdateReportSelections());
        PerCompanyUpgradeTags.Add(UpdateJobs());
        PerCompanyUpgradeTags.Add(UpdateJobQueue());
        PerCompanyUpgradeTags.Add(InitHRFieldSettingSetup());
        PerCompanyUpgradeTags.Add(ReplaceObsoleteFieldsInaWF());
        PerCompanyUpgradeTags.Add(InitHandymanSetup());
        PerCompanyUpgradeTags.Add(AllowZerberusStatusPendingInSAPSetup());
        PerCompanyUpgradeTags.Add(DeactivateVATPeriodControlInGLSetup());
        PerCompanyUpgradeTags.Add(RemoveAllowVATDateFromVATSetup());
        PerCompanyUpgradeTags.Add(RemoveAllowVATDateFromUserSetup());
        PerCompanyUpgradeTags.Add(DeleteObsolteteCUFromDCTemplate());
        PerCompanyUpgradeTags.Add(ReplaceObsoleteCreatedOnInaWF());
        PerCompanyUpgradeTags.Add(SetHISInternalFromKVSKBAInternalForContact());
        PerCompanyUpgradeTags.Add(CreateJobQueueForTempvision());
        PerCompanyUpgradeTags.Add(ReplaceObsoleteFieldsinaWFTemplate());
        PerCompanyUpgradeTags.Add(ReplaceObsoleteFieldInMandatoryCheckField());
        PerCompanyUpgradeTags.Add(AdjustStatusOfJobPSPLineTemplate());
        PerCompanyUpgradeTags.Add(UpdateJobStatusLost());
        PerCompanyUpgradeTags.Add(ReplaceObsoleteFieldInMandCheckFieldPayTerm());
    end;
}
