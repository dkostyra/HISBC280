codeunit 50203 "HISSAP Execute Payroll Export"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     132          Created
    //                         534          Bugfix


    trigger OnRun()
    begin
    end;

    var
        C_ParameterErr: Label 'The Paramter DatePar and AccUnitPar must have a value';
        C_XMLError: Label 'The imported XML structure could not be transfered.';
        C_NoRecordsFoundError: Label 'No records found for export';

    procedure ExportPayrollData(AccUnitPar: Code[10]; DatePar: Text; var ExportPayrollDataVar: XMLport "HISExport Payroll Data"): Boolean
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        SAPPayrollDataExpBufferLoc: Record "SAP Payroll Data Exp. Buffer";
        UserSetupLoc: Record "User Setup";
        DateLoc: Date;
        DayLoc: Integer;
        MonthLoc: Integer;
        YearLoc: Integer;
    begin
        if (DatePar = '') or
           (DatePar = '000000') or
           (AccUnitPar = '')
        then begin
            Error(C_ParameterErr);
            exit(false);
        end;

        SAPInterfaceSetupLoc.Get;
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            SAPInterfaceSetupLoc.TestField("SAP Interface active", true);
            exit(false);
        end else begin
            if SAPInterfaceSetupLoc."Accounting Unit" <> AccUnitPar then begin
                SAPInterfaceSetupLoc.TestField("Accounting Unit", AccUnitPar);
                exit(false);
            end;
        end;

        UserSetupLoc.Get(UserId);
        if not UserSetupLoc."HISSAP Interface Administrator" then begin
            UserSetupLoc.TestField("HISSAP Interface Administrator", true);
            exit(false);
        end;

        // Convert DatePar from DataType text to date
        // Format value for DatePar = MMYYYY
        DayLoc := 1;
        MonthLoc := 0;
        YearLoc := 0;
        Evaluate(MonthLoc, CopyStr(DatePar, 1, 2));
        Evaluate(YearLoc, CopyStr(DatePar, 3, 6));
        DateLoc := DMY2Date(DayLoc, MonthLoc, YearLoc);

        SAPPayrollDataExpBufferLoc.SetRange("In Period", DateLoc);
        if SAPPayrollDataExpBufferLoc.FINDSET(FALSE) then begin
            ExportPayrollDataVar.SetTableView(SAPPayrollDataExpBufferLoc);
            if ExportPayrollDataVar.Export then begin
                exit(true);
            end else begin
                Error(C_XMLError);
                exit(false);
            end;
        end else begin
            Error(C_NoRecordsFoundError);
            exit(false);
        end;
    end;
}

