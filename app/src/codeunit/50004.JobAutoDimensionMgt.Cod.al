codeunit 50004 "HISJob Auto Dimension Mgt."
{
    Permissions = tabledata "Default Dimension" = rimd;
    local procedure ValidateShortCutDimFromMapping(var JobVar: Record Job; FieldNoPar: Integer; FieldValuePar: Code[20])
    var
        JobDimensionMappingLoc: Record "HISJob auto. Dimension Mapping";
        DimMgtLoc: Codeunit DimensionManagement;
    begin
        JobDimensionMappingLoc.SetRange("Field No. Job", FieldNoPar);
        if JobDimensionMappingLoc.FindSet(false) then
            repeat
                // Call functions directly to hide dimension changing confirmation
                DimMgtLoc.ValidateDimValueCode(JobDimensionMappingLoc."Shortcut Dimension", FieldValuePar);
                DimMgtLoc.SaveDefaultDim(Database::Job, JobVar."No.", JobDimensionMappingLoc."Shortcut Dimension", FieldValuePar);
            until JobDimensionMappingLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterInsertEvent, '', false, false)]
    local procedure MaintainDimensionOnAfterInsertJob(var Rec: Record Job; RunTrigger: Boolean)
    begin
        if Rec."KVSPSAJob Type" <> '' then
            ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("KVSPSAJob Type"), Rec."KVSPSAJob Type");
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterValidateEvent, "KVSPSAJob Type", false, false)]
    local procedure MaintainDimensionOnAfterValidateJobTypeOnJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    begin
        if (CurrFieldNo <> 0) and
           (Rec."KVSPSAJob Type" <> xRec."KVSPSAJob Type")
        then
            ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("KVSPSAJob Type"), Rec."KVSPSAJob Type");
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterValidateEvent, "Sell-to Contact No.", false, false)]
    local procedure MaintainDimensionOnAfterValidateSellToContNoOnJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    begin
        if Rec."Sell-to Country/Region Code" <> xRec."Sell-to Country/Region Code" then
            ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("Sell-to Country/Region Code"), Rec."Sell-to Country/Region Code");
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterValidateEvent, "Sell-to Customer No.", false, false)]
    local procedure MaintainDimensionOnAfterValidateSellToCustNoOnJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    begin
        if Rec."Sell-to Country/Region Code" <> xRec."Sell-to Country/Region Code" then
            ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("Sell-to Country/Region Code"), Rec."Sell-to Country/Region Code");
    end;
}
