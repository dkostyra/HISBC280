/// <summary>
/// HISX2APIMapper  (Codeunit 50190)
///
/// Generic mapping engine for API-based data exchange.
/// Reads from and writes to arbitrary BC tables driven entirely by the
/// HISExcel Mapping Header / HISExcel Mapping configuration.
///
/// Contract:
///   - This codeunit has NO dependency on Report 50053 and does not share
///     state with it. The report remains completely unchanged.
///   - Excel Buffer, CSV handler and XML handler are never touched here.
///   - The mapping tables (50017/50018) are read-only from this codeunit.
/// </summary>
codeunit 50190 HISX2APIMapper
{
    // -----------------------------------------------------------------------
    // Public – Export (BC → JSON)
    // -----------------------------------------------------------------------

    /// <summary>
    /// Reads all records selected by the mapping and returns them as a
    /// JsonArray. Each element is a JsonObject whose property names come
    /// from "JSON Property Name" on the mapping line (falls back to Headline).
    ///
    /// Parameters:
    ///   pMappingNo       – Nr. of the HISExcel Mapping Header
    ///   pParamValue      – fills %1 in the View Formula
    ///   pParamValue2     – fills %2 in the View Formula
    ///   pDateFilter      – fills %6 in the View Formula
    ///   pCompanyName     – company to read from; '' = current company
    /// </summary>
    procedure ReadRecordsToJson(
        pMappingNo: Integer;
        pParamValue: Text[100];
        pParamValue2: Text[100];
        pDateFilter: Text[100];
        pCompanyName: Text[50];
        var pResult: JsonArray)
    var
        MapHeader: Record "HISExcel Mapping Header";
        RecRef: RecordRef;
        FieldRef: array[7] of FieldRef;
        FieldRefText: array[7] of Text[50];
        RecordJson: JsonObject;
        SubStrTxt: Label '''', Locked = true;
        i: Integer;
    begin
        MapHeader.Get(pMappingNo);
        CheckApiEnabled(MapHeader, MapHeader."HISAPI Direction"::Export);

        RecRef.Open(MapHeader."Main Table No.");
        if pCompanyName <> '' then
            RecRef.ChangeCompany(pCompanyName);

        GlobalLanguage(1033);
        RecRef.SetView(
            StrSubstNo(MapHeader."View Formula",
                pParamValue, pParamValue2, '', '', '', pDateFilter, ''));
        GlobalLanguage(1031);

        if MapHeader."Key Index" <> 0 then
            RecRef.CurrentKeyIndex(MapHeader."Key Index");

        if not RecRef.FindSet() then begin
            RecRef.Close();
            exit;
        end;

        repeat
            GlobalLanguage(1033);
            for i := 1 to 7 do begin
                FieldRefText[i] := '';
                if GetMainFieldNo(MapHeader, i) <> 0 then begin
                    FieldRef[i] := RecRef.Field(GetMainFieldNo(MapHeader, i));
                    FieldRefText[i] := Format(FieldRef[i].Value);
                    if Format(FieldRef[i].Type) in ['Integer', 'Decimal'] then begin
                        if FieldRefText[i] = '' then
                            FieldRefText[i] := '0';
                    end else
                        if StrPos(FieldRefText[i], SubStrTxt) <> 0 then
                            FieldRefText[i] := DelChr(FieldRefText[i], '<', SubStrTxt);
                end;
            end;
            GlobalLanguage(1031);

            Clear(RecordJson);
            BuildJsonObject(MapHeader, RecRef, FieldRefText, pDateFilter, '', pCompanyName, RecordJson);
            pResult.Add(RecordJson);
        until RecRef.Next() = 0;

        RecRef.Close();
    end;

    // -----------------------------------------------------------------------
    // Public – Import (JSON → BC)
    // -----------------------------------------------------------------------

    /// <summary>
    /// Writes each element of pPayload into BC using the mapping.
    /// Returns the total number of field assignments made.
    ///
    /// Parameters:
    ///   pMappingNo    – Nr. of the HISExcel Mapping Header
    ///   pPayload      – JsonArray produced by ReadRecordsToJson or an
    ///                   external system following the same property names
    ///   pCompanyName  – company to write to; '' = current company
    /// </summary>
    procedure WriteJsonToRecords(
        pMappingNo: Integer;
        var pPayload: JsonArray;
        pCompanyName: Text[50]): Integer
    var
        MapHeader: Record "HISExcel Mapping Header";
        JsonToken: JsonToken;
        RecordJson: JsonObject;
        ChangedFields: Integer;
    begin
        // MapHeader and ExMap are always read from the current (source) company.
        // ChangeCompany applies only to the target data table inside ApplyJsonObjectToRecord.
        MapHeader.Get(pMappingNo);
        CheckApiEnabled(MapHeader, MapHeader."HISAPI Direction"::Import);

        foreach JsonToken in pPayload do begin
            RecordJson := JsonToken.AsObject();
            ChangedFields += ApplyJsonObjectToRecord(MapHeader, RecordJson, pCompanyName);
        end;

        exit(ChangedFields);
    end;

    // -----------------------------------------------------------------------
    // Public – Utility
    // -----------------------------------------------------------------------

    /// <summary>
    /// Returns the JSON property name for a mapping line.
    /// Priority: "JSON Property Name" > Headline > 'field_' + Position.
    /// </summary>
    procedure GetJsonPropertyName(var pExMap: Record "HISExcel Mapping"): Text[80]
    begin
        if pExMap."HISJSON Property Name" <> '' then
            exit(pExMap."HISJSON Property Name");
        if pExMap.Headline <> '' then
            exit(CopyStr(pExMap.Headline, 1, 80));
        exit(CopyStr('field_' + Format(pExMap.Position), 1, 80));
    end;

    // -----------------------------------------------------------------------
    // Private – Export helpers
    // -----------------------------------------------------------------------

    local procedure BuildJsonObject(
        var pMapHeader: Record "HISExcel Mapping Header";
        var pRecRef: RecordRef;
        pKeyTexts: array[7] of Text[50];
        pDateFilter: Text[100];
        pPeriodFilter: Text[30];
        pCompanyName: Text[50];
        var pObj: JsonObject)
    var
        ExMap: Record "HISExcel Mapping";
        SubRecRef: RecordRef;
        SubFieldRef: FieldRef;
        FieldRef: FieldRef;
        Keys: array[7] of Text[250];
        ValueText: Text[250];
        PropName: Text[80];
        i: Integer;
    begin
        ExMap.SetRange("Report No.", pMapHeader."Nr.");
        ExMap.SetFilter("HISAPI Skip", '<>%1', true);
        if not ExMap.FindSet() then
            exit;

        // Copy key texts into the keys array used for sub-table lookups
        for i := 1 to 7 do
            Keys[i] := pKeyTexts[i];

        repeat
            if ExMap."Source Table No." = pMapHeader."Main Table No." then begin
                // Field lives on the main record
                if ExMap."Source Field No." <> 0 then begin
                    GlobalLanguage(1033);
                    FieldRef := pRecRef.Field(ExMap."Source Field No.");
                    ValueText := FieldValueToText(ExMap, FieldRef);
                    GlobalLanguage(1031);
                    PropName := GetJsonPropertyName(ExMap);
                    pObj.Add(PropName, ValueText);
                end;
            end else begin
                // Field lives on a related table – resolve via View Formula
                if (ExMap."Source Table No." <> 0) and (ExMap."Source Field No." <> 0) then begin
                    SubRecRef.Open(ExMap."Source Table No.");
                    if pCompanyName <> '' then
                        SubRecRef.ChangeCompany(pCompanyName);

                    ResolveRelatedKeys(pMapHeader, ExMap, pRecRef, Keys, pDateFilter, pPeriodFilter);

                    GlobalLanguage(1033);
                    SubRecRef.SetView(
                        StrSubstNo(ExMap."View Formula",
                            Keys[1], Keys[2], Keys[3], Keys[4], Keys[5], Keys[6], Keys[7],
                            pDateFilter, pPeriodFilter));
                    GlobalLanguage(1031);

                    if not SubRecRef.IsEmpty then begin
                        if ExMap."Find last Record" then
                            SubRecRef.FindLast()
                        else
                            SubRecRef.FindFirst();

                        if ExMap.Count then begin
                            PropName := GetJsonPropertyName(ExMap);
                            pObj.Add(PropName, SubRecRef.Count());
                        end else begin
                            GlobalLanguage(1033);
                            SubFieldRef := SubRecRef.Field(ExMap."Source Field No.");
                            ValueText := FieldValueToText(ExMap, SubFieldRef);
                            GlobalLanguage(1031);
                            PropName := GetJsonPropertyName(ExMap);
                            pObj.Add(PropName, ValueText);
                        end;
                    end else begin
                        PropName := GetJsonPropertyName(ExMap);
                        pObj.Add(PropName, '');
                    end;
                    SubRecRef.Close();
                end;
            end;
        until ExMap.Next() = 0;
    end;

    local procedure FieldValueToText(var pExMap: Record "HISExcel Mapping"; var pFieldRef: FieldRef): Text[250]
    var
        ValueVariant: Variant;
        DateValue: Date;
        DecValue: Decimal;
        IntValue: Integer;
        BoolValue: Boolean;
        ResultText: Text[250];
    begin
        GlobalLanguage(1033);
        ValueVariant := pFieldRef.Value;

        case Format(pFieldRef.Type) of
            'Date':
                begin
                    DateValue := ValueVariant;
                    if DateValue = 0D then
                        ResultText := ''
                    else
                        // ISO 8601 – unambiguous for all systems
                        ResultText := Format(DateValue, 0, '<Year4>-<Month,2>-<Day,2>');
                end;
            'DateTime':
                begin
                    if Format(ValueVariant) = '' then
                        ResultText := ''
                    else
                        ResultText := CopyStr(Format(ValueVariant, 0, 9), 1, 250);
                end;
            'Boolean':
                begin
                    BoolValue := ValueVariant;
                    if BoolValue then
                        ResultText := 'true'
                    else
                        ResultText := 'false';
                end;
            'Integer':
                begin
                    IntValue := ValueVariant;
                    if pExMap."Change Sign" then
                        IntValue := IntValue * (-1);
                    if pExMap."Correction Factor" <> 0 then
                        IntValue := IntValue * Round(pExMap."Correction Factor", 1);
                    ResultText := Format(IntValue, 0, '<Integer>');
                end;
            'Decimal':
                begin
                    DecValue := ValueVariant;
                    if pExMap."Change Sign" then
                        DecValue := DecValue * (-1);
                    if pExMap."Correction Factor" <> 0 then
                        DecValue := DecValue * pExMap."Correction Factor";
                    // Always use dot as decimal separator for JSON
                    ResultText := Format(DecValue, 0, '<Sign><Integer><Decimals><Comma,.>');
                end;
            'Option':
                // Export the caption text, not the integer index
                ResultText := CopyStr(Format(pFieldRef.Value), 1, 250);
            else
                ResultText := CopyStr(Format(ValueVariant), 1, 250);
        end;

        GlobalLanguage(1031);
        exit(ResultText);
    end;

    local procedure ResolveRelatedKeys(
        var pMapHeader: Record "HISExcel Mapping Header";
        var pExMap: Record "HISExcel Mapping";
        var pMainRecRef: RecordRef;
        var pKeys: array[7] of Text[250];
        pDateFilter: Text[100];
        pPeriodFilter: Text[30])
    var
        ParentExMap: Record "HISExcel Mapping";
        ParentRecRef: RecordRef;
        ParentFieldRef: FieldRef;
        i: Integer;
    begin
        if pExMap."Related to Position" = 0 then begin
            // Keys come directly from the main record key fields
            GlobalLanguage(1033);
            for i := 1 to 7 do
                if GetMainFieldNo(pMapHeader, i) <> 0 then begin
                    ParentFieldRef := pMainRecRef.Field(GetMainFieldNo(pMapHeader, i));
                    pKeys[i] := Format(ParentFieldRef.Value);
                end else
                    pKeys[i] := '';
            GlobalLanguage(1031);
            exit;
        end;

        // Resolve the parent mapping line's record first
        if not ParentExMap.Get(pMapHeader."Nr.", pExMap."Related to Position") then
            exit;

        ParentRecRef.Open(ParentExMap."Source Table No.");
        ResolveRelatedKeys(pMapHeader, ParentExMap, pMainRecRef, pKeys, pDateFilter, pPeriodFilter);

        GlobalLanguage(1033);
        ParentRecRef.SetView(
            StrSubstNo(ParentExMap."View Formula",
                pKeys[1], pKeys[2], pKeys[3], pKeys[4], pKeys[5], pKeys[6], pKeys[7],
                pDateFilter, pPeriodFilter));
        GlobalLanguage(1031);

        if not ParentRecRef.IsEmpty then begin
            if ParentExMap."Find last Record" then
                ParentRecRef.FindLast()
            else
                ParentRecRef.FindFirst();

            for i := 1 to 7 do begin
                if GetRelatedFieldNo(pExMap, i) <> 0 then begin
                    GlobalLanguage(1033);
                    ParentFieldRef := ParentRecRef.Field(GetRelatedFieldNo(pExMap, i));
                    pKeys[i] := Format(ParentFieldRef.Value);
                    GlobalLanguage(1031);
                end else
                    pKeys[i] := '';
            end;
        end;

        ParentRecRef.Close();
    end;

    // -----------------------------------------------------------------------
    // Private – Import helpers
    // -----------------------------------------------------------------------

    local procedure ApplyJsonObjectToRecord(
        var pMapHeader: Record "HISExcel Mapping Header";
        var pRecordJson: JsonObject;
        pCompanyName: Text[50]): Integer
    var
        ExMap: Record "HISExcel Mapping";
        RecRef: RecordRef;
        KeyRef: KeyRef;
        FieldRef: FieldRef;
        KeyValues: array[7] of Text[250];
        PropName: Text[80];
        JsonToken: JsonToken;
        CellValue: Text[250];
        ChangedFields: Integer;
        IsNew: Boolean;
        i: Integer;
    begin
        // --- Step 1: collect key values from the JSON payload ---
        BuildKeyValuesFromJson(pMapHeader, pRecordJson, KeyValues);

        // Safety check: if the primary key value could not be resolved from the
        // JSON, do not proceed – setting no filter would match every record in the
        // table and silently corrupt data.
        if KeyValues[1] = '' then
            exit(0);

        // --- Step 2: open the target table in the correct company ---
        RecRef.Open(pMapHeader."Main Table No.");
        if pCompanyName <> '' then
            RecRef.ChangeCompany(pCompanyName);

        // --- Step 3: locate the existing record via primary key fields ---
        // We set filter values directly on the primary key fields instead of
        // relying on a View Formula from ExMap, which is not set up for this purpose.
        KeyRef := RecRef.KeyIndex(1);
        for i := 1 to KeyRef.FieldCount do begin
            if KeyValues[i] <> '' then begin
                FieldRef := KeyRef.FieldIndex(i);
                FieldRef.SetFilter(KeyValues[i]);
            end;
        end;

        if RecRef.IsEmpty then begin
            if pMapHeader."Import Only" then begin
                // New record – reset filters, re-open in correct company, then Init
                RecRef.Close();
                RecRef.Open(pMapHeader."Main Table No.");
                if pCompanyName <> '' then
                    RecRef.ChangeCompany(pCompanyName);
                RecRef.Init();
                // Pre-fill primary key fields so Insert can succeed
                KeyRef := RecRef.KeyIndex(1);
                for i := 1 to KeyRef.FieldCount do begin
                    if KeyValues[i] <> '' then begin
                        FieldRef := KeyRef.FieldIndex(i);
                        FieldRef.Value := KeyValues[i];
                    end;
                end;
                IsNew := true;
            end else begin
                RecRef.Close();
                exit(0);
            end;
        end;

        // --- Step 4: apply each Input field from the JSON object ---
        // ExMap is read from the current (source) company – mappings always live there.
        // RecRef already points to the target company via ChangeCompany above.
        ExMap.Reset();
        ExMap.SetCurrentKey("Import Order");
        ExMap.SetRange("Report No.", pMapHeader."Nr.");
        ExMap.SetFilter("HISAPI Skip", '<>%1', true);
        ExMap.SetRange("Field Type", ExMap."Field Type"::Input);
        if not ExMap.FindSet() then begin
            RecRef.Close();
            exit(0);
        end;

        repeat
            if ExMap."Destination Field No." <> 0 then begin
                PropName := GetJsonPropertyName(ExMap);
                if pRecordJson.Get(PropName, JsonToken) then begin
                    CellValue := CopyStr(JsonToken.AsValue().AsText(), 1, 250);
                    FieldRef := RecRef.Field(ExMap."Destination Field No.");
                    if AssignFieldValue(ExMap, FieldRef, CellValue) then
                        ChangedFields += 1;
                end;
            end;
        until ExMap.Next() = 0;

        // --- Step 5: persist ---
        if IsNew then
            RecRef.Insert(pMapHeader."Run Insert Trigger")
        else
            if ChangedFields > 0 then
                RecRef.Modify(true);

        RecRef.Close();
        exit(ChangedFields);
    end;

    local procedure BuildKeyValuesFromJson(
        var pMapHeader: Record "HISExcel Mapping Header";
        var pRecordJson: JsonObject;
        var pKeys: array[7] of Text[250])
    var
        ExMap: Record "HISExcel Mapping";
        JsonToken: JsonToken;
        PropName: Text[80];
        i: Integer;
    begin
        for i := 1 to 7 do
            pKeys[i] := '';

        // ExMap is read from the current (source) company.
        // Mappings are always defined in the company where the SyncRunner executes.
        //
        // For each key field we try property name candidates in order:
        //   1. HISJSON Property Name / Headline from the ExMap line
        //   2. German BC field caption  (GlobalLanguage 1031)
        //   3. English BC field caption (GlobalLanguage 1033)
        for i := 1 to 7 do begin
            if GetMainFieldNo(pMapHeader, i) = 0 then
                pKeys[i] := ''
            else
                pKeys[i] := ResolveKeyValueFromJson(
                                pMapHeader,
                                pRecordJson,
                                GetMainFieldNo(pMapHeader, i));
        end;
    end;

    local procedure ResolveKeyValueFromJson(
        var pMapHeader: Record "HISExcel Mapping Header";
        var pRecordJson: JsonObject;
        pFieldNo: Integer): Text[250]
    var
        ExMap: Record "HISExcel Mapping";
        TempRecRef: RecordRef;
        FieldRef: FieldRef;
        JsonToken: JsonToken;
        PropName: Text[80];
        Result: Text[250];
    begin
        Result := '';

        // Try 1: configured JSON Property Name or Headline from the mapping line
        ExMap.Reset();
        ExMap.SetRange("Report No.", pMapHeader."Nr.");
        ExMap.SetRange("Source Table No.", pMapHeader."Main Table No.");
        ExMap.SetRange("Source Field No.", pFieldNo);
        if ExMap.FindFirst() then begin
            PropName := GetJsonPropertyName(ExMap);
            if pRecordJson.Get(PropName, JsonToken) then
                exit(CopyStr(JsonToken.AsValue().AsText(), 1, 250));
        end;

        // Try 2 + 3: BC field caption in German then English
        TempRecRef.Open(pMapHeader."Main Table No.");
        FieldRef := TempRecRef.Field(pFieldNo);

        GlobalLanguage(1031);
        PropName := CopyStr(FieldRef.Caption, 1, 80);
        GlobalLanguage(1033);
        if (PropName <> '') and pRecordJson.Get(PropName, JsonToken) then begin
            Result := CopyStr(JsonToken.AsValue().AsText(), 1, 250);
            TempRecRef.Close();
            exit(Result);
        end;

        PropName := CopyStr(FieldRef.Caption, 1, 80);
        GlobalLanguage(1031);
        if (PropName <> '') and pRecordJson.Get(PropName, JsonToken) then
            Result := CopyStr(JsonToken.AsValue().AsText(), 1, 250);

        TempRecRef.Close();
        exit(Result);
    end;

    /// <summary>
    /// Assigns a text value from JSON to a FieldRef, applying type
    /// conversion, sign change, and correction factor where appropriate.
    /// Returns true if the field value changed.
    /// </summary>
    local procedure AssignFieldValue(
        var pExMap: Record "HISExcel Mapping";
        var pFieldRef: FieldRef;
        pValue: Text[250]): Boolean
    var
        ValueVariant: Variant;
        DateValue, OldDateValue : Date;
        DateTimeValue, OldDateTimeValue : DateTime;
        DecValue, OldDecValue : Decimal;
        IntValue, OldIntValue : Integer;
        BoolValue, OldBoolValue : Boolean;
        OptionPos, k, j : Integer;
        OptionString, OptionValue, OldText, NewText : Text[250];
        GuidValue: Guid;
        FieldType: Text[30];
    begin
        if pValue = '' then
            exit(false);

        FieldType := Format(pFieldRef.Type);

        case FieldType of
            'Date':
                begin
                    Evaluate(DateValue, pValue);
                    ValueVariant := pFieldRef.Value;
                    OldDateValue := ValueVariant;
                    if DateValue = OldDateValue then
                        exit(false);
                    if pExMap.Validation then
                        pFieldRef.Validate(DateValue)
                    else
                        pFieldRef.Value := DateValue;
                    exit(true);
                end;
            'DateTime':
                begin
                    Evaluate(DateTimeValue, pValue);
                    ValueVariant := pFieldRef.Value;
                    OldDateTimeValue := ValueVariant;
                    if DateTimeValue = OldDateTimeValue then
                        exit(false);
                    if pExMap.Validation then
                        pFieldRef.Validate(DateTimeValue)
                    else
                        pFieldRef.Value := DateTimeValue;
                    exit(true);
                end;
            'Integer':
                begin
                    Evaluate(IntValue, pValue);
                    if pExMap."Change Sign" then
                        IntValue := IntValue * (-1);
                    if pExMap."Correction Factor" <> 0 then
                        IntValue := IntValue * Round(pExMap."Correction Factor", 1);
                    ValueVariant := pFieldRef.Value;
                    OldIntValue := ValueVariant;
                    if IntValue = OldIntValue then
                        exit(false);
                    if pExMap.Validation then
                        pFieldRef.Validate(IntValue)
                    else
                        pFieldRef.Value := IntValue;
                    exit(true);
                end;
            'Decimal':
                begin
                    Evaluate(DecValue, pValue);
                    if pExMap."Change Sign" then
                        DecValue := DecValue * (-1);
                    if pExMap."Correction Factor" <> 0 then
                        DecValue := DecValue * pExMap."Correction Factor";
                    ValueVariant := pFieldRef.Value;
                    OldDecValue := ValueVariant;
                    if DecValue = OldDecValue then
                        exit(false);
                    if pExMap.Validation then
                        pFieldRef.Validate(DecValue)
                    else
                        pFieldRef.Value := DecValue;
                    exit(true);
                end;
            'Boolean':
                begin
                    BoolValue := UpperCase(pValue) in ['TRUE', 'JA', 'YES', '1'];
                    ValueVariant := pFieldRef.Value;
                    OldBoolValue := ValueVariant;
                    if BoolValue = OldBoolValue then
                        exit(false);
                    if pExMap.Validation then
                        pFieldRef.Validate(BoolValue)
                    else
                        pFieldRef.Value := BoolValue;
                    exit(true);
                end;
            'Option':
                begin
                    ValueVariant := pFieldRef.Value;
                    OldText := Format(ValueVariant);
#pragma warning disable AA0139
                    OptionString := pFieldRef.OptionCaption;
#pragma warning restore
                    if StrPos(OptionString, pValue) = 0 then
                        exit(false);
                    j := 1;
                    for k := 1 to StrLen(OptionString) do
                        if OptionString[k] = ',' then
                            j += 1;
                    for k := 1 to j do begin
#pragma warning disable AA0139
                        OptionValue := SelectStr(k, OptionString);
#pragma warning restore
                        if OptionValue = pValue then
                            OptionPos := k;
                    end;
                    if OldText = pValue then
                        exit(false);
                    if pExMap.Validation then
                        pFieldRef.Validate(OptionPos - 1)
                    else
                        pFieldRef.Value := OptionPos - 1;
                    exit(true);
                end;
            'GUID':
                begin
                    Evaluate(GuidValue, pValue);
                    if pExMap.Validation then
                        pFieldRef.Validate(GuidValue)
                    else
                        pFieldRef.Value := GuidValue;
                    exit(true);
                end;
            else begin
                NewText := pValue;
                if StrLen(NewText) > pFieldRef.Length then
                    NewText := CopyStr(NewText, 1, pFieldRef.Length);
                ValueVariant := pFieldRef.Value;
                OldText := Format(ValueVariant);
                if NewText = OldText then
                    exit(false);
                if pExMap.Validation then
                    pFieldRef.Validate(NewText)
                else
                    pFieldRef.Value := Format(NewText);
                exit(true);
            end;
        end;
    end;

    // -----------------------------------------------------------------------
    // Private – Shared helpers
    // -----------------------------------------------------------------------

    local procedure CheckApiEnabled(var pMapHeader: Record "HISExcel Mapping Header"; pRequiredDirection: Option)
    var
        NotEnabledErr: Label 'Mapping %1 (%2) is not enabled for API use. Set "API Enabled" = true on the mapping header.';
        WrongDirectionErr: Label 'Mapping %1 (%2) does not allow direction %3. Current setting: %4.';
    begin
        // "HISAPI Enabled" can be NULL on records created before the extension
        // was deployed – treat NULL as false.
        if not (pMapHeader."HISAPI Enabled" = true) then
            Error(NotEnabledErr, pMapHeader."Nr.", pMapHeader.Description);

        // Direction option: Export=0, Import=1, Both=2.
        // NULL is treated as 0 (Export) by AL option fields – Both (2) always passes.
        if pMapHeader."HISAPI Direction" = 2 then
            exit;
        if pMapHeader."HISAPI Direction" <> pRequiredDirection then
            Error(WrongDirectionErr,
                pMapHeader."Nr.", pMapHeader.Description,
                pRequiredDirection, pMapHeader."HISAPI Direction");
    end;

    local procedure GetMainFieldNo(var pMapHeader: Record "HISExcel Mapping Header"; pIndex: Integer): Integer
    begin
        case pIndex of
            1:
                exit(pMapHeader."Main Field No.");
            2:
                exit(pMapHeader."Main Field 2 No.");
            3:
                exit(pMapHeader."Main Field 3 No.");
            4:
                exit(pMapHeader."Main Field 4 No.");
            5:
                exit(pMapHeader."Main Field 5 No.");
            6:
                exit(pMapHeader."Main Field 6 No.");
            7:
                exit(pMapHeader."Main Field 7 No.");
            else
                exit(0);
        end;
    end;

    local procedure GetRelatedFieldNo(var pExMap: Record "HISExcel Mapping"; pIndex: Integer): Integer
    begin
        case pIndex of
            1:
                exit(pExMap."Related to Field No.");
            2:
                exit(pExMap."Related to Field No. 2");
            3:
                exit(pExMap."Related to Field No. 3");
            4:
                exit(pExMap."Related to Field No. 4");
            5:
                exit(pExMap."Related to Field No. 5");
            6:
                exit(pExMap."Related to Field No. 6");
            7:
                exit(pExMap."Related to Field No. 7");
            else
                exit(0);
        end;
    end;
}
