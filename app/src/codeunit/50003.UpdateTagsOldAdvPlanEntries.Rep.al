report 50003 HISUpdateTagsOldAdvPlanEntries
{
    ApplicationArea = All;
    Caption = 'Update Tags for Old Advance Planning Entries';
    ProcessingOnly = true;
    UsageCategory = Tasks;
    dataset
    {
        dataitem(KVSADVAdvancePlanningEntry; "KVSADVAdvance Planning Entry")
        {
            trigger OnAfterGetRecord()
            var
                TempFileBuffer: Record KVSDMSFileBuffer temporary;
                Tags: Dictionary of [Text, Text];
                ErrorMsg: Text;
            begin
                GlobalDocumentStorageProcessor.SearchFilesBySearchDefinition(KVSADVAdvancePlanningEntry, GlobalSearchDefinition, TempFileBuffer, ErrorMsg);
                if ErrorMsg <> '' then
                    Error(ErrorMsg);

                if not TempFileBuffer.FindSet() then
                    CurrReport.Skip();

                repeat
                    Tags := GlobalDocumentStorageProcessor.GetNonManuallyTagsForSourceRecord(KVSADVAdvancePlanningEntry, GlobalStorageDefinition.Code, KVSDMSDocumentTagType::"Storage Definition", TempFileBuffer."File Name");
                    GlobalDocumentStorageProcessor.GetManuallyTagsSubstitutionValuesForBackgroundProcesses(GlobalStorageDefinition.Code, Tags);
                    GlobalDocumentStorageProcessor.UpdateFileTags(TempFileBuffer, Tags);
                until TempFileBuffer.Next() = 0;
            end;
        }
    }
    trigger OnPreReport()
    var
        NoSearchDefinitionFoundErr: Label 'No Search Definition for table %1 found!', Comment = 'Table No Adv. PLanning Entry';
    begin
        if not GlobalSearchDefinition.TryGetDefaultSearchDefinitionForSourceTable(Database::"KVSADVAdvance Planning Entry") then
            Error(NoSearchDefinitionFoundErr, Database::"KVSADVAdvance Planning Entry");

        GlobalStorageDefinition.SetRange("For Table ID", Database::"KVSADVAdvance Planning Entry");
        GlobalStorageDefinition.FindFirst();
    end;

    var
        GlobalSearchDefinition: Record KVSDMSDocSearchDefinition;
        GlobalStorageDefinition: Record KVSDMSStorageDefinition;
        GlobalDocumentStorageProcessor: Codeunit KVSDMSDocumentStorageProcessor;
}
