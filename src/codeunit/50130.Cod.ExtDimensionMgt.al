codeunit 50130 "HISExtDimensionMgt"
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
        DimSetEntryTEMPLoc.DELETEALL;

        IF NewDimensionCodePar = '' THEN BEGIN
            ERROR('You must specify a Dimension');
        END;
        IF NewDimensionValueCodePar = '' THEN BEGIN
            ERROR('You must specify a Dimension Value');
        END;
        IF TypePar = 0 THEN BEGIN
            ERROR('What should be done?');
        END;
        // Fill Temporary Table
        DimMgt.GetDimensionSet(DimSetEntryTEMPLoc, OldDimensionSetIDPar);
        IF FromDeletePar THEN BEGIN
            // Dimension Value is not important!
            DimSetEntryTEMPLoc.SETRANGE("Dimension Code", NewDimensionCodePar);
            IF DimSetEntryTEMPLoc.FINDFIRST THEN BEGIN
                DimSetEntryTEMPLoc.DELETE(FALSE);
            END;
        END ELSE BEGIN
            DimSetEntryTEMPLoc.SETRANGE("Dimension Code", NewDimensionCodePar);
            // Delete
            IF DimSetEntryTEMPLoc.FINDFIRST THEN BEGIN
                IF TypePar = 2 THEN BEGIN
                    DimSetEntryTEMPLoc.VALIDATE("Dimension Code", NewDimensionCodePar);
                    DimSetEntryTEMPLoc.VALIDATE("Dimension Value Code", NewDimensionValueCodePar);
                    DimSetEntryTEMPLoc.MODIFY(FALSE);
                END;
            END ELSE BEGIN
                // insert new
                DimSetEntryTEMPLoc."Dimension Set ID" := OldDimensionSetIDPar;
                DimSetEntryTEMPLoc.VALIDATE("Dimension Code", NewDimensionCodePar);
                DimSetEntryTEMPLoc.VALIDATE("Dimension Value Code", NewDimensionValueCodePar);
                DimSetEntryTEMPLoc.INSERT(FALSE);
            END;
        END;
        // Finish, now get new DimensionSetID for Buffertable
        EXIT(DimMgt.GetDimensionSetID(DimSetEntryTEMPLoc));
        // Stop GL001.sst

    end;
}
