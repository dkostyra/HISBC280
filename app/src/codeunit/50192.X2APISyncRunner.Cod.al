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
    TableNo = "HISX2API Connection";

    // Called by Job Queue – pRec is the connection to process
    trigger OnRun()
    begin
        RunSync(Rec."Code");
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
        LogEntry: Record "HISX2API Log";
        Mapper: Codeunit HISX2APIMapper;
        APIClient: Codeunit HISX2APIClient;
        ExportData: JsonArray;
        ResponseToken: JsonToken;
        ResponseArray: JsonArray;
        PayloadText: Text;
        ChangedFields: Integer;
        RecordCount: Integer;
        StartTime: DateTime;
    begin
        Connection.Get(pConnectionCode);

        if not Connection.Enabled then
            exit;

        StartTime := CurrentDateTime;

        // --- Validate that at least one mapping is configured ---
        if Connection."Source Mapping No." = 0 then
            Error(NoMappingErr, 'Source Mapping No.', pConnectionCode);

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

        // --- STEP 2: Transport ---
        if Connection."Base URL" <> '' then begin
            // External system: POST the JSON array to the target URL
            APIClient.SendPost(
                Connection."Base URL",
                PayloadText,
                pConnectionCode,
                ResponseToken);

            // Try to interpret response as array for the import step
            if ResponseToken.IsArray then
                ResponseArray := ResponseToken.AsArray()
            else begin
                // Single object or empty – wrap so import step can iterate
                Clear(ResponseArray);
                if not ResponseToken.IsValue then
                    ResponseArray.Add(ResponseToken);
            end;
        end else begin
            // Same-instance / company-to-company: skip HTTP, use payload directly
            ResponseArray := ExportData;
        end;

        // --- STEP 3: Import – write data to target ---
        if Connection."Target Mapping No." <> 0 then
            ChangedFields := Mapper.WriteJsonToRecords(
                Connection."Target Mapping No.",
                ResponseArray,
                Connection."Target Company");

        // --- STEP 4: Log success ---
        WriteLog(
            Connection,
            LogEntry.Direction::Both,
            RecordCount,
            ChangedFields,
            LogEntry.Status::Success,
            '',
            PayloadText);

        // Update the connection header with last-run info
        Connection."Last Sync At" := CurrentDateTime;
        Connection."Last Sync Status" := Connection."Last Sync Status"::Success;
        Connection."Last Sync Message" :=
            CopyStr(StrSubstNo(SyncOkMsg, RecordCount, ChangedFields), 1, 250);
        Connection.Modify();
    end;

    // -----------------------------------------------------------------------
    // Private
    // -----------------------------------------------------------------------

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
}
