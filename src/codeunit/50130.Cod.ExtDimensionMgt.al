codeunit 50130 HISExtDimensionMgt
{
    procedure UpdateDimensionInExistingSet(OldDimensionSetIDPar: Integer; NewDimensionCodePar: Code[20]; NewDimensionValueCodePar: Code[20]; FromDeletePar: Boolean; TypePar: Integer): Integer
    var
        DimSetEntryTEMPLoc: Record "Dimension Set Entry";
        DimMgt: Codeunit DimensionManagement;
    // C_GL003: TextConst('You must specify a Dimension');
    // C_GL004: TextConst('You must specify a Dimension Value');
    // C_GL006: TextConst('What should be done?');

    begin
        // Start GL001.sst
        DimSetEntryTEMPLoc.DeleteAll();

        if NewDimensionCodePar = '' then
            Error('You must specify a Dimension');
        if NewDimensionValueCodePar = '' then
            Error('You must specify a Dimension Value');
        if TypePar = 0 then
            Error('What should be done?');
        // Fill Temporary Table
        DimMgt.GetDimensionSet(DimSetEntryTEMPLoc, OldDimensionSetIDPar);
        if FromDeletePar then begin
            // Dimension Value is not important!
            DimSetEntryTEMPLoc.SetRange("Dimension Code", NewDimensionCodePar);
            if DimSetEntryTEMPLoc.FindFirst() then
                DimSetEntryTEMPLoc.Delete(false);
        end else begin
            DimSetEntryTEMPLoc.SetRange("Dimension Code", NewDimensionCodePar);
            // Delete
            if DimSetEntryTEMPLoc.FindFirst() then begin
                if TypePar = 2 then begin
                    DimSetEntryTEMPLoc.Validate("Dimension Code", NewDimensionCodePar);
                    DimSetEntryTEMPLoc.Validate("Dimension Value Code", NewDimensionValueCodePar);
                    DimSetEntryTEMPLoc.Modify(false);
                end;
            end else begin
                // insert new
                DimSetEntryTEMPLoc."Dimension Set ID" := OldDimensionSetIDPar;
                DimSetEntryTEMPLoc.Validate("Dimension Code", NewDimensionCodePar);
                DimSetEntryTEMPLoc.Validate("Dimension Value Code", NewDimensionValueCodePar);
                DimSetEntryTEMPLoc.Insert(false);
            end;
        end;
        // Finish, now get new DimensionSetID for Buffertable
        exit(DimMgt.GetDimensionSetID(DimSetEntryTEMPLoc));
        // Stop GL001.sst
    end;
}
