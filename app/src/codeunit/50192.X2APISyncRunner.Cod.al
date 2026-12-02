/// <summary>
/// HISX2APISyncRunner  (Codeunit 50192)
///
/// Orchestrates a full sync cycle for one HISX2API Connection:
///   1. Read source data via HISX2APIMapper
///   2. Transport via HISX2APIClient (or direct RecRef for same-instance)
///   3. Write target data via HISX2APIMapper
///   4. Write result to HISX2API Log
///
/// Can be called manually from the Connection page or scheduled via
/// the Job Queue (pass Connection Code as Job Queue parameter).
/// </summary>
codeunit 50192 HISX2APISyncRunner
{
    // No TableNo – the Job Queue passes the Connection Code via Parameter String.
    // Direct calls use RunSync(Code) explicitly.

    trigger OnRun()
    var
        JobQueueEntry: Record "Job Queue Entry";
        ConnectionCode: Code[20];
    begin
        // When triggered by the Job Queue, read the Connection Code from
        // Parameter String. The Job Queue Entry record is not directly
        // accessible here, so we use the system filter that the job queue
        // sets on the codeunit's owning record. Since there is no TableNo,
        // we rely on Parameter String being set correctly on the JQE.
        // This trigger is only reached via Job Queue – direct calls go to RunSync().
        JobQueueEntry.SetRange("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
        JobQueueEntry.SetRange("Object ID to Run", 50192);
        JobQueueEntry.SetRange(Status, JobQueueEntry.Status::"In Process");
        if JobQueueEntry.FindFirst() then
            ConnectionCode := CopyStr(JobQueueEntry."Parameter String", 1, 20);

        if ConnectionCode <> '' then
            RunSync(ConnectionCode)
        else
            Error(NoParameterErr);
    end;

    // -----------------------------------------------------------------------
    // Public
    // -----------------------------------------------------------------------

    /// <summary>
    /// Runs a full sync for the connection identified by pConnectionCode.
    /// Writes the result to the log. Raises an error on hard failures so the
    /// job queue can retry.
    /// </summary>
    procedure RunSync(pConnectionCode: Code[20])
    var
        Connection: Record "HISX2API Connection";
        MapHeader: Record "HISExcel Mapping Header";
        LogEntry: Record "HISX2API Log";
        Mapper: Codeunit HISX2APIMapper;
        APIClient: Codeunit HISX2APIClient;
        Transformer: Codeunit HISX2APIFlatTransformer;
        DebugPreview: Page "HISXMLDebugPreview";
        ExportData: JsonArray;
        ResponseToken: JsonToken;
        ResponseArray: JsonArray;
        PayloadText: Text;
        RawResponseText: Text;
        ChangedFields: Integer;
        RecordCount: Integer;
        StartTime: DateTime;
        NeedTransform: Boolean;
        DebugMode: Boolean;
        ContinueImport: Boolean;
    begin
        Connection.Get(pConnectionCode);

        if not Connection.Enabled then
            exit;

        StartTime := CurrentDateTime;

        if Connection."Source Mapping No." = 0 then
            Error(NoMappingErr, 'Source Mapping No.', pConnectionCode);

        // Read mapping header to check transform and debug settings
        MapHeader.Get(Connection."Source Mapping No.");
        NeedTransform := MapHeader."HISAPI JSON Transform" <> MapHeader."HISAPI JSON Transform"::None;
        DebugMode := MapHeader."HISAPI Debug Mode" = true;

        // --- STEP 1: Export – read source records into JsonArray ---
        // Source is always the current company (where the SyncRunner executes).
        // Target Company applies only to the import step (Step 3).
        Mapper.ReadRecordsToJson(
            Connection."Source Mapping No.",
            '', '', '',
            '',
            ExportData);

        RecordCount := ExportData.Count;
        ExportData.WriteTo(PayloadText);

        // Debug: show outgoing payload before sending
        if DebugMode then begin
            DebugPreview.SetXMLContent(FormatDebugJson('OUTGOING PAYLOAD', PayloadText));
            DebugPreview.LookupMode(true);
            if DebugPreview.RunModal() <> Action::LookupOK then
                exit;
        end;

        // --- STEP 2: Transport ---
        if Connection."Base URL" <> '' then begin
            // External system – decide GET vs POST based on whether we have export data
            if NeedTransform or (RecordCount = 0) then begin
                // GET: we are fetching data to import (e.g. exchange rates)
                APIClient.SendGet(
                    Connection."Base URL",
                    pConnectionCode,
                    ResponseToken);
                ResponseToken.WriteTo(RawResponseText);
            end else begin
                // POST: we are pushing BC data to the target system
                APIClient.SendPost(
                    Connection."Base URL",
                    PayloadText,
                    pConnectionCode,
                    ResponseToken);
                ResponseToken.WriteTo(RawResponseText);
            end;

            // Debug: show raw response before transforming/importing
            if DebugMode then begin
                DebugPreview.SetXMLContent(FormatDebugJson('RAW API RESPONSE', RawResponseText));
                DebugPreview.LookupMode(true);
                ContinueImport := DebugPreview.RunModal() = Action::LookupOK;
                if not ContinueImport then
                    exit;
            end;

            // Transform nested response into flat array if configured
            if NeedTransform then begin
                MapHeader.Get(Connection."Target Mapping No.");
                Transformer.Transform(MapHeader, RawResponseText, ResponseArray);
            end else begin
                if ResponseToken.IsArray then
                    ResponseArray := ResponseToken.AsArray()
                else begin
                    Clear(ResponseArray);
                    if not ResponseToken.IsValue then
                        ResponseArray.Add(ResponseToken);
                end;
            end;
        end else begin
            // Same-instance / company-to-company: skip HTTP, use payload directly
            ResponseArray := ExportData;

            // Debug: show what will be written (same as outgoing in this mode)
            if DebugMode then begin
                ResponseArray.WriteTo(RawResponseText);
                DebugPreview.SetXMLContent(FormatDebugJson('IMPORT PAYLOAD (same-instance)', RawResponseText));
                DebugPreview.LookupMode(true);
                if DebugPreview.RunModal() <> Action::LookupOK then
                    exit;
            end;
        end;

        // Debug: show final flat array before writing to BC
        if DebugMode and (Connection."Base URL" <> '') then begin
            ResponseArray.WriteTo(RawResponseText);
            DebugPreview.SetXMLContent(FormatDebugJson('FLAT ARRAY → BC', RawResponseText));
            DebugPreview.LookupMode(true);
            if DebugPreview.RunModal() <> Action::LookupOK then
                exit;
        end;

        // --- STEP 3: Import – write data to target ---
        if Connection."Target Mapping No." <> 0 then
            ChangedFields := Mapper.WriteJsonToRecords(
                Connection."Target Mapping No.",
                ResponseArray,
                Connection."Target Company");

        // --- STEP 4: Log ---
        ResponseArray.WriteTo(RawResponseText);
        WriteLog(
            Connection,
            LogEntry.Direction::Both,
            RecordCount,
            ChangedFields,
            LogEntry.Status::Success,
            '',
            RawResponseText);

        Connection."Last Sync At" := CurrentDateTime;
        Connection."Last Sync Status" := Connection."Last Sync Status"::Success;
        Connection."Last Sync Message" :=
            CopyStr(StrSubstNo(SyncOkMsg, RecordCount, ChangedFields), 1, 250);
        Connection.Modify();
    end;

    // -----------------------------------------------------------------------
    // Private
    // -----------------------------------------------------------------------

    local procedure FormatDebugJson(pLabel: Text; pJson: Text): Text
    begin
        exit('=== ' + pLabel + ' ===' + NewLine() + pJson);
    end;

    local procedure NewLine(): Text
    begin
        exit(Format(10, 0, '<Integer>'));  // LF character
    end;

    local procedure WriteLog(
        var pConnection: Record "HISX2API Connection";
        pDirection: Option;
        pRecords: Integer;
        pChangedFields: Integer;
        pStatus: Option;
        pErrorMsg: Text;
        pPayload: Text)
    var
        LogEntry: Record "HISX2API Log";
    begin
        LogEntry.Init();
        LogEntry."Connection Code" := pConnection."Code";
        LogEntry."HISTimestamp" := CurrentDateTime;
        LogEntry.Direction := pDirection;
        LogEntry."Records Processed" := pRecords;
        LogEntry."Fields Changed" := pChangedFields;
        LogEntry.Status := pStatus;
        LogEntry."Error Message" := CopyStr(pErrorMsg, 1, 2048);
        LogEntry."Source Mapping No." := pConnection."Source Mapping No.";
        LogEntry."Target Mapping No." := pConnection."Target Mapping No.";
        LogEntry."Triggered By" := CopyStr(UserId, 1, 50);
        if pPayload <> '' then
            LogEntry.SetPayload(pPayload);
        LogEntry.Insert();
    end;

    var
        NoMappingErr: Label 'Field "%1" is not set on connection %2.';
        SyncOkMsg: Label '%1 records processed, %2 fields changed.';
        NoParameterErr: Label 'No Connection Code found. Set the Connection Code in the "Parameter String" field of the Job Queue Entry.';
}
