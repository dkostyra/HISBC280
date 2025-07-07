codeunit 50118 HISUpdateTagsAdvancePlaningEnt
{
    trigger OnRun()
    begin
        UpdateTagsForAllAdvPlaningEntries();
    end;

    local procedure UpdateTagsForAllAdvPlaningEntries()
    var
        DMSAdvanceStatus: Record "HISDMS Advance Status";
        defaultSearchDefinition: Record KVSDMSDocSearchDefinition;
        StorageDefintion: Record KVSDMSStorageDefinition;
        DocumentStorageProcessor: Codeunit KVSDMSDocumentStorageProcessor;
        RecRef: RecordRef;
        NoDefaultSearchDefinitionErr: Label 'No matching default Search Definition found.';
        NoStorageDefinitionErr: Label 'No matching default Search Definition found.';
    begin
        if not DMSAdvanceStatus.Get(CompanyName) then begin
            DMSAdvanceStatus.Init();
            DMSAdvanceStatus."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(DMSAdvanceStatus."Company Name"));
            DMSAdvanceStatus.Session := SessionId();
            DMSAdvanceStatus.Insert();
            Commit();
        end else begin
            DMSAdvanceStatus.Session := SessionId();
            DMSAdvanceStatus.Modify();
        end;


        RecRef.Open(Database::"KVSADVAdvance Planning Entry");
        if not RecRef.FindSet() then
            exit;

        if not DocumentStorageProcessor.FindStorageDefinitionForSourceRecord(RecRef, StorageDefintion, true) then
            Error(NoStorageDefinitionErr);

        if not GetDefaultSearchDefinitionForSourceRecord(defaultSearchDefinition, RecRef) then
            Error(NoDefaultSearchDefinitionErr);

        repeat
            DocumentStorageProcessor.UpdateTagsForAllFilesRelatedToRecord(RecRef, StorageDefintion, defaultSearchDefinition, true);
        until RecRef.Next() = 0;

        DMSAdvanceStatus.Converted := true;
        DMSAdvanceStatus.Modify();
    end;

    local procedure GetDefaultSearchDefinitionForSourceRecord(var defaultSearchDefinition: Record KVSDMSDocSearchDefinition; sourceRecord: RecordRef) isFound: Boolean
    var
        docStorageProcessor: Codeunit KVSDMSDocumentStorageProcessor;
    begin
        defaultSearchDefinition.Reset();
        isFound := docStorageProcessor.FindSearchDefinitionForSourceRecord(sourceRecord, defaultSearchDefinition);
        if not isFound then
            exit(defaultSearchDefinition.TryGetDefaultSearchDefinitionForSourceTable(sourceRecord.Number));
    end;
}
