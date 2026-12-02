codeunit 50186 "HISUpgrade EquipmentSparePart"
{
    Subtype = Upgrade;

    trigger OnUpgradePerCompany()
    var
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.MigrateEquipmentSparePartPK()) then
            exit;
        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.MigrateEquipmentSparePartPK());
    end;
}
