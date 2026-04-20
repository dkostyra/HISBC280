page 69480 "HISPayroll Export API"
{
    // OnPrem: Unterstützt Windows Authentication und NavUserPassword
    // Keine OAuth-Konfiguration erforderlich
    // URL: http://<server>:<port>/<instance>/api/his/sap/v1.0/companies(<id>)/payrollExports
    PageType = API;
    APIPublisher = 'his';
    APIGroup = 'sap';
    APIVersion = 'v1.0';
    EntityName = 'payrollExport';
    EntitySetName = 'payrollExports';
    DelayedInsert = true;
    SourceTable = HISSAPPayrollDataExpBuffer;
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(systemId; Rec.SystemId)
                {
                    Caption = 'System ID';
                    Editable = false;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(payType; Rec."Pay Type")
                {
                    Caption = 'Pay Type';
                }
                field(employeeNo; Rec."Employee No.")
                {
                    Caption = 'Employee No.';
                }
                field("date"; Rec.Date)
                {
                    Caption = 'Date';
                }
                field(value; Rec.Value)
                {
                    Caption = 'Value';
                }
                field(cancelled; Rec.Cancelled)
                {
                    Caption = 'Cancelled';
                }
                field(inPeriod; Rec."In Period")
                {
                    Caption = 'In Period';
                }
            }
        }
    }
}
