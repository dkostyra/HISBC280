codeunit 50105 "Ext. Resource/Resource Group"
{
    var
        EffortTypesDifferingMsg: Label 'In %1 %2 %3 %4 is entered, this differs from %3 %5 from %6 %7.';
        UpdateEffTypesInResQst: Label 'Do you want to change in all ressources in this group field %1 to %2?';

    [EventSubscriber(ObjectType::Table, Database::"Resource Group", 'OnAfterValidateEvent', 'HISEffort Type Code', false, false)]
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

    [EventSubscriber(ObjectType::Table, Database::Resource, 'OnAfterValidateEvent', 'Resource Group No.', false, false)]
    local procedure CheckEffortTypeCombinationAfterValidateResourceGroupNoInResource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        CheckEffortTypeCombination(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Resource, 'OnAfterValidateEvent', 'HISEffort Type Code', false, false)]
    local procedure CheckEffortTypeCombinationAfterValidateEffortTypeCodeNoInResource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        CheckEffortTypeCombination(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Resource, 'OnBeforeValidateEvent', 'Use Time Sheet', false, false)]
    local procedure CheckUseTimeSheetBeforeValidateInResource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        // ToDo : Missing Function "ExistUnprocessedTimeSheets"
        // if Rec."Use Time Sheet" <> xRec."Use Time Sheet" then begin
        //     if Rec.ExistUnprocessedTimeSheets then begin
        //         Error(CannotBeChangedErr, Rec.FieldCaption("Use Time Sheet"), Rec."No.");
        //     end;
        // end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Resource, 'OnBeforeValidateEvent', 'Time Sheet Owner User ID', false, false)]
    local procedure ImproveErrorMessageBeforeValidateTimeSheetOwnerUser(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        // ToDo : Missing Function "ExistUnprocessedTimeSheets"
        // if Rec."Time Sheet Owner User ID" <> xRec."Time Sheet Owner User ID" then begin
        //     if Rec.ExistUnprocessedTimeSheets then begin
        //         Error(CannotBeChangedErr, Rec.FieldCaption("Time Sheet Owner User ID"), Rec."No.");
        //     end;
        // end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Resource, 'OnBeforeValidateEvent', 'Time Sheet Approver User ID', false, false)]
    local procedure ImproveErrorMessageBeforeValidateTimeSheetApproverUserID(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        // ToDo : Missing Function "ExistUnprocessedTimeSheets"
        // if Rec."Time Sheet Approver User ID" <> xRec."Time Sheet Approver User ID" then begin
        //     if Rec.ExistUnprocessedTimeSheets then begin
        //         Error(CannotBeChangedErr, Rec.FieldCaption("Time Sheet Approver User ID"), Rec."No.");
        //     end;
        // end;
    end;

    local procedure CheckEffortTypeCombination(var ResourceVar: Record Resource; CurrFieldNoPar: Integer)
    var
        ResourceGroupLoc: Record "Resource Group";
    begin
        if ResourceVar."Resource Group No." = '' then
            exit;
        ResourceGroupLoc.Get(ResourceVar."Resource Group No.");
        if ResourceGroupLoc."HISEffort Type Code" = '' then
            exit;
        if ResourceVar."HISEffort Type Code" = '' then
            ResourceVar."HISEffort Type Code" := ResourceGroupLoc."HISEffort Type Code"
        else
            if ResourceVar."HISEffort Type Code" <> ResourceGroupLoc."HISEffort Type Code" then
                if CurrFieldNoPar in [ResourceVar.FieldNo("Resource Group No."), ResourceVar.FieldNo("HISEffort Type Code")] then
                    Message(EffortTypesDifferingMsg,
                      ResourceGroupLoc.TableCaption, ResourceGroupLoc."No.",
                      ResourceGroupLoc.FieldCaption("HISEffort Type Code"), ResourceGroupLoc."HISEffort Type Code",
                      ResourceVar."HISEffort Type Code", ResourceVar.TableCaption, ResourceVar."No.");
    end;
}
