codeunit 50004 HISJobAutoDimensionMgt
{
    Permissions = tabledata "Default Dimension" = rimd;
    internal procedure ValidateShortCutDimFromMapping(var JobVar: Record Job; FieldNoPar: Integer; FieldValuePar: Code[20])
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
}
