codeunit 50105 "Ext. Resource/Resource Group"
{
    var
        UpdateEffTypesInResQst: Label 'Do you want to change in all ressources in this group field %1 to %2?';

    [EventSubscriber(ObjectType::Table, Database::"Resource Group", OnAfterValidateEvent, "HISEffort Type Code", false, false)]
    local procedure UpdateEffTypesInResourceAfterValidateEffortTypeCodeInResGroup(var Rec: Record "Resource Group"; var xRec: Record "Resource Group"; CurrFieldNo: Integer)
    begin
        UpdateEffortTypeInRessources(Rec, xRec);
    end;

    local procedure UpdateEffortTypeInRessources(ResourceGroup: Record "Resource Group"; xRecResourceGroup: Record "Resource Group")
    var
        ResourceLoc: Record Resource;
    begin
        if xRecResourceGroup."HISEffort Type Code" = ResourceGroup."HISEffort Type Code" then
            exit;

        ResourceLoc.Reset();
        ResourceLoc.SetRange("Resource Group No.", ResourceGroup."No.");
        ResourceLoc.SetRange("HISEffort Type Code", xRecResourceGroup."HISEffort Type Code");
        if not ResourceLoc.IsEmpty then
            if Confirm(UpdateEffTypesInResQst, false, ResourceGroup.FieldCaption("HISEffort Type Code"), ResourceGroup."HISEffort Type Code") then
                ResourceLoc.ModifyAll("HISEffort Type Code", ResourceGroup."HISEffort Type Code", false);
    end;


}
