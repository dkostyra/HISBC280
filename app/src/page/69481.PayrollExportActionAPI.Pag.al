page 69481 "HISPayroll Export Action API"
{
    // OnPrem: Unterstützt Windows Authentication und NavUserPassword
    // Keine OAuth-Konfiguration erforderlich
    // POST URL: http://<server>:<port>/<instance>/api/his/sap/v1.0/companies(<id>)/payrollExportActions(0)/Microsoft.NAV.ExecuteExport
    // Request Body: {"AccountingUnit":"1000","PeriodDate":"012024"}
    PageType = API;
    APIPublisher = 'his';
    APIGroup = 'sap';
    APIVersion = 'v1.0';
    EntityName = 'payrollExportAction';
    EntitySetName = 'payrollExportActions';
    SourceTable = "Integer";
    SourceTableTemporary = true;
    DelayedInsert = true;
    InsertAllowed = true;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(number; Rec.Number)
                {
                    Caption = 'Number';
                }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        // Dummy Insert für POST-Request
        exit(true);
    end;

    [ServiceEnabled]
    procedure ExecuteExport(AccountingUnit: Code[10]; PeriodDate: Text) ExportResult: Text
    var
        PayrollExportMgt: Codeunit "HISAPIPayrollExportManagement";
        ResultJson: JsonObject;
        ResultText: Text;
    begin
        PayrollExportMgt.ExecutePayrollExport(AccountingUnit, PeriodDate, ResultJson);
        ResultJson.WriteTo(ResultText);
        exit(ResultText);
    end;
}
