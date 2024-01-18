page 50207 "HISPayroll Data Buffer List"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     296          Created

    Caption = 'Payroll Data Buffer List';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "SAP Payroll Data Exp. Buffer";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No."; "Line No.")
                {
                }
                field("Pay Type"; "Pay Type")
                {
                }
                field("Employee No."; "Employee No.")
                {
                }
                field("Date"; Date)
                {
                }
                field(Value; Value)
                {
                }
                field(Cancelled; Cancelled)
                {
                }
                field("Cancel Date"; "Cancel Date")
                {
                }
                field("Cancel Time"; "Cancel Time")
                {
                }
                field("In Period"; "In Period")
                {
                }
                field("Record Origin"; "Record Origin")
                {
                    Editable = false;
                }
                field(Comment; Comment)
                {
                }
            }
        }
    }

    actions
    {
    }
}

