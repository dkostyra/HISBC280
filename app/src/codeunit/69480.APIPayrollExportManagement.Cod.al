codeunit 69480 "HISAPIPayrollExportManagement"
{
    // OnPrem: Diese Codeunit funktioniert mit Windows Authentication und NavUserPassword
    // Keine Änderungen für OnPrem erforderlich - Auth wird auf API-Page-Ebene gehandhabt
    // Business-Logik bleibt identisch zu SOAP-Version (Codeunit 50203)
    
    var
        HISMgt: Codeunit HISManagement;
        NoRecordsFoundErr: Label 'No records found for export';
        ParameterErr: Label 'The Parameter AccountingUnit and PeriodDate must have a value';
        InvalidDateFormatErr: Label 'Invalid date format. Expected format: MMYYYY';
        InterfaceNotActiveErr: Label 'SAP Interface is not active';
        WrongAccountingUnitErr: Label 'Accounting Unit does not match. Expected: %1, Received: %2';

    /// <summary>
    /// Führt den Payroll Export aus und gibt das Ergebnis als JSON zurück
    /// </summary>
    procedure ExecutePayrollExport(AccountingUnit: Code[10]; PeriodDate: Text; var ResultJson: JsonObject)
    var
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        PayrollDataBuffer: Record HISSAPPayrollDataExpBuffer;
        PayrollDataArray: JsonArray;
        DateLoc: Date;
        RecordCount: Integer;
    begin
        // Parameter validieren
        ValidateParameters(AccountingUnit, PeriodDate);

        // Setup prüfen
        SAPInterfaceSetup.Get();
        ValidateSetup(SAPInterfaceSetup, AccountingUnit);

        // Protokollierung
        HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'Starting Payroll Export via API', 0);

        // Datum konvertieren
        DateLoc := ConvertPeriodDate(PeriodDate);

        // Daten abrufen und in JSON konvertieren
        PayrollDataBuffer.SetRange("In Period", DateLoc);
        PayrollDataBuffer.SetFilter(Value, '<>%1', 0);

        if not PayrollDataBuffer.FindSet() then begin
            HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'Error: No Data found', 0);
            Commit();
            Error(NoRecordsFoundErr);
        end;

        // Daten in JSON Array konvertieren
        repeat
            AddPayrollDataToArray(PayrollDataBuffer, PayrollDataArray);
            RecordCount += 1;
        until PayrollDataBuffer.Next() = 0;

        // JSON Response erstellen
        BuildJsonResponse(ResultJson, PayrollDataArray, RecordCount, AccountingUnit, PeriodDate);

        // Erfolgs-Protokollierung
        HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer,
            StrSubstNo('%1 Records exported', RecordCount), 0);
    end;

    /// <summary>
    /// Gibt die Payroll Daten für einen bestimmten Zeitraum zurück
    /// </summary>
    procedure GetPayrollData(AccountingUnit: Code[10]; PeriodDate: Text; var PayrollDataBuffer: Record HISSAPPayrollDataExpBuffer): Boolean
    var
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        DateLoc: Date;
    begin
        ValidateParameters(AccountingUnit, PeriodDate);

        SAPInterfaceSetup.Get();
        ValidateSetup(SAPInterfaceSetup, AccountingUnit);

        DateLoc := ConvertPeriodDate(PeriodDate);

        PayrollDataBuffer.SetRange("In Period", DateLoc);
        PayrollDataBuffer.SetFilter(Value, '<>%1', 0);

        exit(PayrollDataBuffer.FindSet());
    end;

    local procedure ValidateParameters(AccountingUnit: Code[10]; PeriodDate: Text)
    begin
        if (PeriodDate = '') or (PeriodDate = '000000') or (AccountingUnit = '') then
            Error(ParameterErr);

        if StrLen(PeriodDate) <> 6 then
            Error(InvalidDateFormatErr);
    end;

    local procedure ValidateSetup(var SAPInterfaceSetup: Record "HISSAP Interface Setup"; AccountingUnit: Code[10])
    begin
        if not SAPInterfaceSetup."SAP Interface active" then
            Error(InterfaceNotActiveErr);

        if SAPInterfaceSetup."Accounting Unit" <> AccountingUnit then
            Error(WrongAccountingUnitErr, SAPInterfaceSetup."Accounting Unit", AccountingUnit);

        SAPInterfaceSetup.CheckInterfaceAdmin();
    end;

    local procedure ConvertPeriodDate(PeriodDate: Text): Date
    var
        DayLoc: Integer;
        MonthLoc: Integer;
        YearLoc: Integer;
    begin
        // Format: MMYYYY
        DayLoc := 1;
        Evaluate(MonthLoc, CopyStr(PeriodDate, 1, 2));
        Evaluate(YearLoc, CopyStr(PeriodDate, 3, 4));

        exit(DMY2Date(DayLoc, MonthLoc, YearLoc));
    end;

    local procedure AddPayrollDataToArray(var PayrollDataBuffer: Record HISSAPPayrollDataExpBuffer; var PayrollDataArray: JsonArray)
    var
        PayrollDataObject: JsonObject;
        CancelledText: Text;
    begin
        PayrollDataObject.Add('payType', PayrollDataBuffer."Pay Type");
        PayrollDataObject.Add('employeeNo', PayrollDataBuffer."Employee No.");
        PayrollDataObject.Add('date', Format(PayrollDataBuffer.Date, 0, '<Year4><Month,2><Day,2>'));
        PayrollDataObject.Add('value', FormatValue(PayrollDataBuffer.Value));

        if PayrollDataBuffer.Cancelled then
            CancelledText := 'X'
        else
            CancelledText := '';
        PayrollDataObject.Add('cancelled', CancelledText);

        PayrollDataArray.Add(PayrollDataObject);
    end;

    local procedure FormatValue(Value: Decimal): Text
    var
        ValueText: Text;
    begin
        ValueText := Format(Value, 0, '<Sign><Integer><Decimals>');
        ValueText := DelChr(ValueText, '=', ' ');
        exit(ValueText);
    end;

    local procedure BuildJsonResponse(var ResultJson: JsonObject; PayrollDataArray: JsonArray; RecordCount: Integer; AccountingUnit: Code[10]; PeriodDate: Text)
    begin
        ResultJson.Add('success', true);
        ResultJson.Add('recordCount', RecordCount);
        ResultJson.Add('accountingUnit', AccountingUnit);
        ResultJson.Add('periodDate', PeriodDate);
        ResultJson.Add('exportTimestamp', CurrentDateTime);
        ResultJson.Add('payrollData', PayrollDataArray);
    end;
}
