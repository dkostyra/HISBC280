codeunit 50206 "HISExecute Absence Data Export"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     133          Created
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS030  2019-11-20  DAKO                 Align Filtering Absence Data to SAP Delete - Logic
    //                                              New Parameter DateRangePar to define Export Range
    //                                              Write Error in Protocol Table


    trigger OnRun()
    begin
    end;

    var
        C_ParameterError: Label 'The Paramter StartDatePar must have a value.';
        C_NoRecordsFoundError: Label 'No records found for export';
        C_XMLError: Label 'The imported XML structure could not be transfered.';
        HISMgt: Codeunit "HIS Management";
        D_ParameterError: Label 'Der Parameter DateRangePar muss einen Wert enthalten.';
        Text001: Label 'Es konnte kein Periodenende berechnet werden.';

    procedure ExportAbsenceData(AccUnitPar: Code[10]; EmployeeNoPar: Code[10]; StartDatePar: Text; DateRangePar: Text; var ExportAbsenceDataVar: XMLport "HISExport Absence Data"): Boolean
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        SAPAbsenceExportBufferLoc: Record "HISSAP Absence Export Buffer";
        UserSetupLoc: Record "User Setup";
        DateLoc: Date;
        DayLoc: Integer;
        MonthLoc: Integer;
        YearLoc: Integer;
        DateFrom: Date;
        DateTo: Date;
        iDateRange: Integer;
        StartDayMonth: Text;
        StartDayYear: Text;
    begin
        SAPInterfaceSetupLoc.Get;
        SAPInterfaceSetupLoc.TestField("Accounting Unit");
        DateRangePar := DelChr(DateRangePar, '<', '0');
        HISMgt.InsertSAPProtocol('ABSDATA', 1, 0, StrSubstNo('Incoming Request %1 %2', StartDatePar, DateRangePar), 0);  //HIS030.dako++
        Commit;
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
            HISMgt.InsertSAPProtocol('ABSDATA', 1, 0, 'StartDatePar not valid', 0);  //HIS030.dako++
            Commit;
            Error(C_ParameterError);

            exit(false);
        end;
        //dako++
        if DateRangePar = '' then begin
            HISMgt.InsertSAPProtocol('ABSDATA', 1, 0, 'DateRangePar missing', 0);  //HIS030.dako++
            Commit;
            Error(D_ParameterError);
            exit(false);
        end;
        //dako--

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
        DateFrom := CalcDate(StrSubstNo('-%1M', DateRangePar), DateLoc);
        DateTo := GetLastDayOfMonth(DateLoc);
        HISMgt.InsertSAPProtocol('ABSDATA', 1, 0, StrSubstNo('Serving Request in Range %1..%2', DateFrom, DateTo), 0);  //HIS030.dako++
        Commit;
        //dako--
        //HIS030.Dako--
        if EmployeeNoPar <> '' then begin
            EmployeeNoPar := DelChr(EmployeeNoPar, '<', '0');
            SAPAbsenceExportBufferLoc.SetRange("Employee No.", EmployeeNoPar);
        end;
        //HIS030.dako++
        SAPAbsenceExportBufferLoc.SetFilter("To Date", '%1..', DateFrom);
        SAPAbsenceExportBufferLoc.SetFilter("From Date", '..%1', DateTo);
        //HIS030.dako--
        if SAPAbsenceExportBufferLoc.FINDSET(FALSE) then begin
            ExportAbsenceDataVar.SetTableView(SAPAbsenceExportBufferLoc);
            if ExportAbsenceDataVar.Export then begin
                HISMgt.InsertSAPProtocol('ABSDATA', 1, 0, StrSubstNo('%1 Records exported', SAPAbsenceExportBufferLoc.Count), 0);  //HIS030.dako++
                Commit;
                exit(true);
            end else begin
                HISMgt.InsertSAPProtocol('ABSDATA', 1, 0, 'Error when parsing Data to xml Port', 0);  //HIS030.dako++
                Commit;
                Error(C_XMLError);
                exit(false);
            end;
        end else begin
            HISMgt.InsertSAPProtocol('ABSDATA', 1, 0, StrSubstNo('No Data in Filter %1', SAPAbsenceExportBufferLoc.GetFilters), 0);  //HIS030.dako++
            Commit;
            Error(C_NoRecordsFoundError);
            exit(false);
        end;
    end;

    local procedure GetLastDayOfMonth(pDate: Date): Date
    var
        rDate: Record Date;
    begin
        //HIS030.dako++
        rDate.SetRange("Period Type", rDate."Period Type"::Month);
        rDate.SetRange("Period Start", pDate);
        if rDate.FindFirst then
            exit(rDate."Period End")
        else
            Error(Text001);
        //HIS030.dako--
    end;
}

