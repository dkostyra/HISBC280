codeunit 50138 HISExtFixedAssetPosting
{
    local procedure GetDimValueCode(DimensionSetID: Integer; DimensionCode: Code[20]): Code[20];
    var
        DimensionSetEntry: Record "Dimension Set Entry";
    begin
        if (DimensionSetID = 0) or
           (DimensionCode = '')
        then
            exit;

        if DimensionSetEntry.Get(DimensionSetID, DimensionCode) then
            exit(DimensionSetEntry."Dimension Value Code");

        exit('');
    end;

    local procedure SetFixedAssetPostingTypeDimension(var FALedgerEntry: Record "FA Ledger Entry");
    var
        FAPostingTypeDimension: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
        ConvertEnum: Codeunit HISConvertEnum;
        KVSPSADimensionManagement: Codeunit KVSPSADimensionManagement;
        ActDimValueCode: Code[20];
    begin
        FAPostingTypeDimension.SetCurrentKey("FA Posting Type", "FA Reclassification Entry");

        FAPostingTypeDimension.SetRange("FA Posting Type", ConvertEnum.ConvertFromFALedgerEntryFAPostintTypeToGenJournalLineFAPostingType(FALedgerEntry."FA Posting Type"));
        FAPostingTypeDimension.SetRange("FA Reclassification Entry", FALedgerEntry."Reclassification Entry");
        FAPostingTypeDimension.SetRange("FA Disposal", FALedgerEntry."FA Posting Category" <> FALedgerEntry."FA Posting Category"::" ");
        if not FAPostingTypeDimension.FindFirst() then
            exit;

        ActDimValueCode := GetDimValueCode(FALedgerEntry."Dimension Set ID", FAPostingTypeDimension."Dimension Code");

        if ActDimValueCode = '' then
            exit;

        if ActDimValueCode = FAPostingTypeDimension."Dimension Value Code" then
            exit;

        if (FAPostingTypeDimension."Dimension Code" = '') or
            (FAPostingTypeDimension."Dimension Value Code" = '')
        then
            exit;

        FALedgerEntry."Dimension Set ID" := KVSPSADimensionManagement.UpdateDimensionInExistingSet(FALedgerEntry."Dimension Set ID", FAPostingTypeDimension."Dimension Code", FAPostingTypeDimension."Dimension Value Code", false, 2 /*Add and Modify*/);
        DimensionManagement.UpdateGlobalDimFromDimSetID(FALedgerEntry."Dimension Set ID", FALedgerEntry."Global Dimension 1 Code", FALedgerEntry."Global Dimension 2 Code");
        FALedgerEntry.HISFAPostingTypeDimensionValue := FAPostingTypeDimension."Dimension Value Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"FA Insert G/L Account", OnAfterCopyFAGLPostBufFromFALederEntry, '', false, false)]
    local procedure FillFAPostingTypeDimValueAfterCopyFAGLPostBufFromFALederEntry(var FAGLPostingBuffer: Record "FA G/L Posting Buffer"; FALedgerEntry: Record "FA Ledger Entry")
    begin
        if FALedgerEntry.HISFAPostingTypeDimensionValue <> '' then
            FAGLPostingBuffer.HISFAPostingTypeDimensionValue := FALedgerEntry.HISFAPostingTypeDimensionValue;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"FA Reclass. Transfer Line", OnBeforeGenJnlLineInsert, '', false, false)]
    local procedure AddFAPostingDimensionToSetBeforeGenJnlLineInsert(var GenJournalLine: Record "Gen. Journal Line")
    var
        FAPostingTypeDimensions: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        FAPostingTypeDimensions.AssignFAPostingDim(GenJournalLine."FA Posting Type", GenJournalLine."FA Reclassification Entry", GenJournalLine."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(GenJournalLine."Dimension Set ID", GenJournalLine."Shortcut Dimension 1 Code", GenJournalLine."Shortcut Dimension 2 Code");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"FA Insert Ledger Entry", OnBeforeInsertFA, '', false, false)]
    local procedure SetFixedAssedPostingTypeDimensIonBeforeInsertFA(var FALedgerEntry: Record "FA Ledger Entry")
    begin
        SetFixedAssetPostingTypeDimension(FALedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnPostFixedAssetOnBeforeInsertGLEntry, '', false, false)]
    local procedure FillFAPostingTypeDimValueOnPostFixedAssetOnBeforeInsertGLEntry(var GLEntry: Record "G/L Entry"; var TempFAGLPostBuf: Record "FA G/L Posting Buffer" temporary)
    begin
        if TempFAGLPostBuf.HISFAPostingTypeDimensionValue <> '' then
            GLEntry."HISFA Posting Type Dim. Value" := TempFAGLPostBuf.HISFAPostingTypeDimensionValue;
    end;
}