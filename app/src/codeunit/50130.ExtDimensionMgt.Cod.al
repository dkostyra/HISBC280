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

    internal procedure GetJobNoFromShortCutDim(ShortCutDimCode: Code[20]; DimensionNumber: Integer): Code[20]
    var
        DimVal: Record "Dimension Value";
        dimmgt: Codeunit DimensionManagement;
        GLSetupShortcutDimCode: array[8] of Code[20];
    begin
        if ShortCutDimCode = '' then
            exit('');

        dimmgt.GetGLSetup(GLSetupShortcutDimCode);
        DimVal.SetRange("Dimension Code", GLSetupShortcutDimCode[DimensionNumber]);
        DimVal.SetRange(Code, ShortCutDimCode);
        DimVal.SetAutoCalcFields("HISJob No.");
        if not DimVal.FindFirst() then
            DimVal.SetFilter(Code, StrSubstNo('%1*', ShortCutDimCode));
        if not DimVal.FindFirst() then
            exit('');
        exit(DimVal."HISJob No.");
    end;

    // TODO 24.1/24.2
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob&Resource Subscribers", KVSPSAOnBeforeInsertDimValueOnUpsertIntegrationDim, '', false, false)]
    local procedure AddAdministrationOnBeforeInsertDimValueOnUpsertIntegrationDim(var DimensionValue: Record "Dimension Value"; TableID: Integer; DimNo: Code[20])
    var
        Job: Record Job;
        JobTemplate: Record "KVSPSAJob Template";
    begin
        if TableID <> Database::Job then
            exit;

        Job.SetLoadFields("KVSPSAPSP Job Template Code");
        if not Job.Get(DimNo) then
            exit;
        if not JobTemplate.Get(Job."KVSPSAPSP Job Template Code") then
            exit;

        DimensionValue."HISAdmin. Project Code" := JobTemplate."HISAdministration Job";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::DimensionManagement, OnAfterGetRecDefaultDimIDProcedure, '', false, false)]
    local procedure DeleteICDimAfterGetRecDefaultDimIDProcedure(RecVariant: Variant; var DefaultDimSetID: Integer; var GlobalDim1Code: Code[20]; var GlobalDim2Code: Code[20])
    var
        Dimension: Record Dimension;
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        GeneralLedgerSetup: Record "General Ledger Setup";
        Job: Record Job;
        DimMgt: Codeunit DimensionManagement;
        RecordRef: RecordRef;
    begin
        if not RecVariant.IsRecord then
            exit;

        RecordRef.GetTable(RecVariant);

        if not (RecordRef.Number in [Database::Job, Database::KVSPSAJobPSPLine, Database::"KVSPSA Job Budget Line"]) then
            exit;

        // now, we have the created dimension set with IC dim.
        Dimension.Reset();
        Dimension.SetFilter(Code, 'IC*');
        if not Dimension.FindFirst() then
            exit;

        DimMgt.GetDimensionSet(TempDimensionSetEntry, DefaultDimSetID);

        TempDimensionSetEntry.SetRange("Dimension Code", Dimension.Code);
        if not TempDimensionSetEntry.FindFirst() then
            exit;

        TempDimensionSetEntry.Delete();

        DefaultDimSetID := DimMgt.GetDimensionSetID(TempDimensionSetEntry);

        GeneralLedgerSetup.Get();
        if GeneralLedgerSetup."Global Dimension 1 Code" = Dimension.Code then
            GlobalDim1Code := '';
        if GeneralLedgerSetup."Global Dimension 2 Code" = Dimension.Code then
            GlobalDim2Code := ''
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::DimensionManagement, OnGetDefaultDimIDOnBeforeFindNewDimSetIDProcedure, '', false, false)]
    local procedure DeleteICDimOnGetDefaultDimIDOnBeforeFindNewDimSetIDProcedure(InheritFromTableNo: Integer; var TempDimensionBuffer: Record "Dimension Buffer" temporary; var GlobalDim1Code: Code[20]; var GlobalDim2Code: Code[20])
    var
        Dimension: Record Dimension;
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        if InheritFromTableNo <> Database::Job then
            exit;
        Dimension.Reset();
        Dimension.SetFilter(Code, 'IC*');
        if not Dimension.FindFirst() then
            exit;

        TempDimensionBuffer.SetRange("Dimension Code", Dimension.Code);
        if not TempDimensionBuffer.FindFirst() then
            exit;

        TempDimensionBuffer.Delete();

        GeneralLedgerSetup.Get();
        if GeneralLedgerSetup."Global Dimension 1 Code" = Dimension.Code then
            GlobalDim1Code := '';
        if GeneralLedgerSetup."Global Dimension 2 Code" = Dimension.Code then
            GlobalDim2Code := ''
    end;
}
