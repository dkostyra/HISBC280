codeunit 50203 "HISSAP Execute Payroll Export"
{
    var
        HISMgt: Codeunit "HIS Management";
        C_NoRecordsFoundError: Label 'No records found for export';
        C_ParameterErr: Label 'The Paramter DatePar and AccUnitPar must have a value';
        C_XMLError: Label 'The imported XML structure could not be transfered.';

    procedure ExportPayrollData(AccUnitPar: Code[10]; DatePar: Text; var ExportPayrollDataVar: XmlPort "HISExport Payroll Data"): Boolean
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        SAPPayrollDataExpBufferLoc: Record "SAP Payroll Data Exp. Buffer";
        DateLoc: Date;
        DayLoc: Integer;
        MonthLoc: Integer;
        YearLoc: Integer;
    begin
        if (DatePar = '') or
           (DatePar = '000000') or
           (AccUnitPar = '')
        then
            Error(C_ParameterErr);
        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            SAPInterfaceSetupLoc.TestField("SAP Interface active", true);
            exit(false);
        end else
            if SAPInterfaceSetupLoc."Accounting Unit" <> AccUnitPar then begin
                SAPInterfaceSetupLoc.TestField("Accounting Unit", AccUnitPar);
                exit(false);
            end;

        SAPInterfaceSetupLoc.CheckInterfaceAdmin();
        HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'Starting Payroll Export', 0);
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
                HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'Error: XMLPort failed.', 0);
                Commit();
                Error(C_XMLError);
            end;
        end else begin
            HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'Error: No Data found', 0);
            Commit();
            Error(C_NoRecordsFoundError);
        end;
    end;
}
