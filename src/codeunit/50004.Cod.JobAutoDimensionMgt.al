codeunit 50004 "HISJob Auto Dimension Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     825          Created


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterValidateEvent', 'KVSPSAJob Type', false, false)]
    local procedure MaintainDimensionOnAfterValidateJobTypeOnJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    begin
        if (CurrFieldNo <> 0) and
           (Rec."KVSPSAJob Type" <> xRec."KVSPSAJob Type")
        then begin
            ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("KVSPSAJob Type"), Rec."KVSPSAJob Type");
        end;
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterValidateEvent', 'Sell-to Customer No.', false, false)]
    local procedure MaintainDimensionOnAfterValidateSellToCustNoOnJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    begin
        if Rec."Sell-to Country/Region Code" <> xRec."Sell-to Country/Region Code" then begin
            ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("Sell-to Country/Region Code"), Rec."Sell-to Country/Region Code");
        end;
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterValidateEvent', 'Sell-to Contact No.', false, false)]
    local procedure MaintainDimensionOnAfterValidateSellToContNoOnJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    begin
        if Rec."Sell-to Country/Region Code" <> xRec."Sell-to Country/Region Code" then begin
            ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("Sell-to Country/Region Code"), Rec."Sell-to Country/Region Code");
        end;
    end;

    local procedure ValidateShortCutDimFromMapping(var JobVar: Record Job; FieldNoPar: Integer; FieldValuePar: Code[20])
    var
        JobDimensionMappingLoc: Record "HISJob auto. Dimension Mapping";
        DimMgtLoc: Codeunit DimensionManagement;
    begin
        JobDimensionMappingLoc.SetRange("Field No. Job", FieldNoPar);
        if JobDimensionMappingLoc.FINDSET(FALSE) then begin
            repeat
                // Call functions directly to hide dimension changing confirmation
                DimMgtLoc.ValidateDimValueCode(JobDimensionMappingLoc."Shortcut Dimension", FieldValuePar);
                DimMgtLoc.SaveDefaultDim(DATABASE::Job, JobVar."No.", JobDimensionMappingLoc."Shortcut Dimension", FieldValuePar);
            until JobDimensionMappingLoc.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterInsertEvent', '', false, false)]
    local procedure MaintainDimensionOnAfterInsertJob(var Rec: Record Job; RunTrigger: Boolean)
    begin
        if Rec."KVSPSAJob Type" <> '' then begin
            ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("KVSPSAJob Type"), Rec."KVSPSAJob Type");
        end;
    end;
}

