codeunit 50203 "HISSAP Execute Payroll Export"
{
    var
        C_NoRecordsFoundError: Label 'No records found for export';
        C_ParameterErr: Label 'The Paramter DatePar and AccUnitPar must have a value';
        C_XMLError: Label 'The imported XML structure could not be transfered.';

    procedure ExportPayrollData(AccUnitPar: Code[10]; DatePar: Text; var ExportPayrollDataVar: XmlPort "HISExport Payroll Data"): Boolean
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

        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            SAPInterfaceSetupLoc.TestField("SAP Interface active", true);
            exit(false);
        end else
            if SAPInterfaceSetupLoc."Accounting Unit" <> AccUnitPar then begin
                SAPInterfaceSetupLoc.TestField("Accounting Unit", AccUnitPar);
                exit(false);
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
        if SAPPayrollDataExpBufferLoc.FindSet(false) then begin
            ExportPayrollDataVar.SetTableView(SAPPayrollDataExpBufferLoc);
            if ExportPayrollDataVar.Export() then
                exit(true)
            else begin
                Error(C_XMLError);
                exit(false);
            end;
        end else begin
            Error(C_NoRecordsFoundError);
            exit(false);
        end;
    end;
}
