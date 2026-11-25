/// <summary>
/// HISX2APIFlatTransformer  (Codeunit 50193)
///
/// Transforms non-flat API responses into a JsonArray of flat objects
/// that WriteJsonToRecords() can process directly.
///
/// Property names in the generated flat records come from the mapping
/// configuration (JSON Property Name / Headline on ExMap lines) – no
/// field names are hard-coded here. The mapping controls both which
/// fields are written and how they appear in the JSON.
///
/// Adding a new transformation: add one procedure + one OptionMember
/// on "HISAPI JSON Transform". No other objects need to change.
/// </summary>
codeunit 50193 HISX2APIFlatTransformer
{
    /// <summary>
    /// Entry point called by HISX2APISyncRunner after receiving the raw
    /// API response. Returns the flat JsonArray ready for WriteJsonToRecords.
    /// </summary>
    procedure Transform(
        var pMapHeader: Record "HISExcel Mapping Header";
        pRawResponse: Text;
        var pResult: JsonArray): Boolean
    begin
        case pMapHeader."HISAPI JSON Transform" of
            pMapHeader."HISAPI JSON Transform"::"Frankfurter Rates":
                exit(TransformFrankfurterRates(pMapHeader, pRawResponse, pResult));
            else begin
                // None or unknown – pass through as-is
                exit(pResult.ReadFrom(pRawResponse));
            end;
        end;
    end;

    // -----------------------------------------------------------------------
    // Frankfurter Exchange Rate API
    // https://api.frankfurter.dev/v1/latest?from=EUR&to=USD,GBP
    //
    // Raw response:
    //   { "amount": 1.0, "base": "EUR", "date": "2026-11-24",
    //     "rates": { "GBP": 0.837, "USD": 1.0963 } }
    //
    // The API returns ONE object with a nested "rates" sub-object.
    // WriteJsonToRecords needs ONE flat object PER currency.
    // This procedure splits the nested structure into a flat array,
    // using the JSON Property Names from the mapping for each field.
    //
    // Mapping configuration for table 330 (Currency Exchange Rate):
    //   Line 1 – Source Field: Currency Code        → maps CurrencyCode from "rates" key
    //   Line 2 – Source Field: Starting Date        → maps date from root
    //   Line 3 – Source Field: Exchange Rate Amount → constant "1"
    //   Line 4 – Source Field: Rel. Exch. Rate Amt  → maps rate value from "rates"
    //   Line 5 – Source Field: Relational Curr.Code → maps base from root
    //
    // The JSON Property Names on these lines determine the keys used here.
    // The transformer reads them from ExMap so there are no hard-coded names.
    // -----------------------------------------------------------------------
    local procedure TransformFrankfurterRates(
        var pMapHeader: Record "HISExcel Mapping Header";
        pRawResponse: Text;
        var pResult: JsonArray): Boolean
    var
        ExMap: Record "HISExcel Mapping";
        Mapper: Codeunit HISX2APIMapper;
        RootToken: JsonToken;
        RootObj: JsonObject;
        RatesToken: JsonToken;
        RatesObj: JsonObject;
        RateToken: JsonToken;
        RecordObj: JsonObject;
        BaseToken: JsonToken;
        DateToken: JsonToken;
        BaseCurrency: Text;
        RateDate: Text;
        CurrencyCode: Text;
        RateValue: Decimal;
        // Property names read from mapping – set once, used per currency
        PropCurrencyCode: Text[80];
        PropStartingDate: Text[80];
        PropExchRateAmt: Text[80];
        PropRelExchRateAmt: Text[80];
        PropRelCurrCode: Text[80];
        ParseErr: Label 'Frankfurter API response could not be parsed: %1';
        MissingLineErr: Label 'Frankfurter Rates transform requires exactly 5 mapping lines (Currency Code, Starting Date, Exchange Rate Amount, Rel. Exch. Rate Amount, Relational Currency Code). Found %1 active lines.';
        LineCount: Integer;
    begin
        // --- Step 1: Read property names from mapping lines in Position order ---
        // The mapping must have exactly 5 Input lines. Their JSON Property Names
        // (or Headlines) define what keys appear in the flat output JSON.
        ExMap.Reset();
        ExMap.SetRange("Report No.", pMapHeader."Nr.");
        ExMap.SetFilter("HISAPI Skip", '<>%1', true);
        ExMap.SetRange("Field Type", ExMap."Field Type"::Input);
        ExMap.SetCurrentKey("Report No.", Position);
        if not ExMap.FindSet() then
            Error(MissingLineErr, 0);

        LineCount := 0;
        repeat
            LineCount += 1;
            case LineCount of
                1:
                    PropCurrencyCode := Mapper.GetJsonPropertyName(ExMap);
                2:
                    PropStartingDate := Mapper.GetJsonPropertyName(ExMap);
                3:
                    PropExchRateAmt := Mapper.GetJsonPropertyName(ExMap);
                4:
                    PropRelExchRateAmt := Mapper.GetJsonPropertyName(ExMap);
                5:
                    PropRelCurrCode := Mapper.GetJsonPropertyName(ExMap);
            end;
        until (ExMap.Next() = 0) or (LineCount = 5);

        if LineCount < 5 then
            Error(MissingLineErr, LineCount);

        // --- Step 2: Parse the raw API response ---
        if not RootToken.ReadFrom(pRawResponse) then
            Error(ParseErr, pRawResponse);
        RootObj := RootToken.AsObject();

        if not RootObj.Get('base', BaseToken) then
            Error(ParseErr, 'missing "base"');
        BaseCurrency := BaseToken.AsValue().AsText();

        if not RootObj.Get('date', DateToken) then
            Error(ParseErr, 'missing "date"');
        RateDate := DateToken.AsValue().AsText();

        if not RootObj.Get('rates', RatesToken) then
            Error(ParseErr, 'missing "rates"');
        RatesObj := RatesToken.AsObject();

        // --- Step 3: One flat record per currency ---
        Clear(pResult);
        foreach CurrencyCode in RatesObj.Keys do begin
            RatesObj.Get(CurrencyCode, RateToken);
            RateValue := RateToken.AsValue().AsDecimal();

            Clear(RecordObj);
            RecordObj.Add(PropCurrencyCode, CurrencyCode);
            RecordObj.Add(PropStartingDate, RateDate);
            RecordObj.Add(PropExchRateAmt, '1');
            RecordObj.Add(PropRelExchRateAmt, Format(RateValue, 0, '<Sign><Integer><Decimals><Comma,.>'));
            RecordObj.Add(PropRelCurrCode, BaseCurrency);
            pResult.Add(RecordObj);
        end;

        exit(pResult.Count > 0);
    end;
}
