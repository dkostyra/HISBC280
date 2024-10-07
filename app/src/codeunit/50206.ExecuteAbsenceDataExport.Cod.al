codeunit 50206 "HISExecute Absence Data Export"
{
    var
        HISMgt: Codeunit "HIS Management";
        C_NoRecordsFoundError: Label 'No records found for export';
        C_ParameterError: Label 'The Paramter StartDatePar must have a value.';
        C_XMLError: Label 'The imported XML structure could not be transfered.';
        D_ParameterError: Label 'Der Parameter DateRangePar muss einen Wert enthalten.';
        Text001: Label 'Es konnte kein Periodenende berechnet werden.';

    procedure ExportAbsenceData(AccUnitPar: Code[10]; EmployeeNoPar: Code[10]; StartDatePar: Text; DateRangePar: Text; var ExportAbsenceDataVar: XmlPort "HISExport Absence Data"): Boolean
    var
        SAPAbsenceExportBufferLoc: Record "HISSAP Absence Export Buffer";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        UserSetupLoc: Record "User Setup";
        DateFrom: Date;
        DateLoc: Date;
        DateTo: Date;
        DayLoc: Integer;
        MonthLoc: Integer;
        YearLoc: Integer;
        StartDayMonth: Text;
        StartDayYear: Text;
        IncomingRequestLbl: Label 'Incoming Request %1 %2';
        ServingRequestLbl: Label 'Serving Request in Range %1..%2';
        RecsExportedLbl: Label '%1 Records exported';
        NoDataLbl: Label 'No Data in Filter %1';
        ParsingErrorLbl: Label 'Error when parsing Data to xml Port';
    begin
        SAPInterfaceSetupLoc.Get();
        SAPInterfaceSetupLoc.TestField("Accounting Unit");
        DateRangePar := DelChr(DateRangePar, '<', '0');
        HISMgt.InsertSAPProtocol(
            'ABSDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer,
            StrSubstNo(IncomingRequestLbl, StartDatePar, DateRangePar), 0);
        Commit();
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            SAPInterfaceSetupLoc.TestField("SAP Interface active", true);
            exit(false);
        end;

        if SAPInterfaceSetupLoc."Accounting Unit" <> AccUnitPar then begin
            SAPInterfaceSetupLoc.TestField("Accounting Unit", AccUnitPar);
            exit(false);
        end;

        UserSetupLoc.Get(UserId);
        if not UserSetupLoc."HISSAP Interface Administrator" then begin
            UserSetupLoc.TestField("HISSAP Interface Administrator", true);
            exit(false);
        end;

        if (StartDatePar = '') or (StartDatePar = '00000000') then begin
            HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'StartDatePar not valid', 0);  //HIS030.dako++
            Commit();
            Error(C_ParameterError);
        end;
        if DateRangePar = '' then begin
            HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'DateRangePar missing', 0);  //HIS030.dako++
            Commit();
            Error(D_ParameterError);
        end;

        // Convert StartDatePar from DataType text to date
        // Format value for StartDatePar = YYYYMMDD
        DayLoc := 1;  //HIS030.dako-m
        MonthLoc := 0;
        YearLoc := 0;
        StartDayMonth := CopyStr(StartDatePar, 1, 2);
        StartDayYear := CopyStr(StartDatePar, 4, 4);

        StartDayMonth := DelChr(StartDayMonth, '<', '0');
        Evaluate(MonthLoc, StartDayMonth);
        Evaluate(YearLoc, StartDayYear);
        DateLoc := DMY2Date(DayLoc, MonthLoc, YearLoc);
#pragma warning disable AA0217
        DateFrom := CalcDate(StrSubstNo('<-%1M>', DateRangePar), DateLoc);
#pragma warning restore
        DateTo := GetLastDayOfMonth(DateLoc);
        HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, StrSubstNo(ServingRequestLbl, DateFrom, DateTo), 0);  //HIS030.dako++
        Commit();
        if EmployeeNoPar <> '' then begin
            EmployeeNoPar := DelChr(EmployeeNoPar, '<', '0');
            SAPAbsenceExportBufferLoc.SetRange("Employee No.", EmployeeNoPar);
        end;
        SAPAbsenceExportBufferLoc.SetFilter("To Date", '%1..', DateFrom);
        SAPAbsenceExportBufferLoc.SetFilter("From Date", '..%1', DateTo);
        //HIS030.dako--
        if SAPAbsenceExportBufferLoc.FindSet(false) then begin
            ExportAbsenceDataVar.SetTableView(SAPAbsenceExportBufferLoc);
            if ExportAbsenceDataVar.Export() then begin
                HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, StrSubstNo(RecsExportedLbl, SAPAbsenceExportBufferLoc.Count), 0);  //HIS030.dako++
                Commit();
                exit(true);
            end else begin
                HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, ParsingErrorLbl, 0);  //HIS030.dako++
                Commit();
                Error(C_XMLError);
            end;
        end else begin
            HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, StrSubstNo(NoDataLbl, SAPAbsenceExportBufferLoc.GetFilters), 0);  //HIS030.dako++
            Commit();
            Error(C_NoRecordsFoundError);
        end;
    end;

    local procedure GetLastDayOfMonth(pDate: Date): Date
    var
        rDate: Record Date;
    begin
        rDate.SetRange("Period Type", rDate."Period Type"::Month);
        rDate.SetRange("Period Start", pDate);
        if rDate.FindFirst() then
            exit(rDate."Period End")
        else
            Error(Text001);
    end;
}
