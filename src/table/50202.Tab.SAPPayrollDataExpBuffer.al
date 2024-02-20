table 50202 "SAP Payroll Data Exp. Buffer"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     0131         Created
    //                         0296         New Fields:
    //                                       - "Record Origin"
    //                                       - "Comment"

    Caption = 'SAP Pmt. Relevant Exp. Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
            Editable = false;
        }
        field(10; "Pay Type"; Code[10])
        {
            Caption = 'Pay Type';
            Editable = false;
        }
        field(15; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            Editable = false;
            TableRelation = Employee;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(20; "Date"; Date)
        {
            Caption = 'Date';
            Editable = false;
        }
        field(25; Value; Decimal)
        {
            Caption = 'Value';
            Editable = false;
        }
        field(40; Cancelled; Boolean)
        {
            Caption = 'Cancelled';
            Editable = false;
        }
        field(41; "Cancel Date"; Date)
        {
            Caption = 'Cancel Date';
            Editable = false;
        }
        field(42; "Cancel Time"; Time)
        {
            Caption = 'Cancel Time';
            Editable = false;
        }
        field(43; "In Period"; Date)
        {
            Caption = 'In Period';
            Editable = false;
        }
        field(44; "Record Origin"; Option)
        {
            Caption = 'Record Origin';
            OptionCaption = ' ,Travel Expenses,TempVision';
            OptionMembers = " ","Travel Expenses",TempVision;
        }
        field(45; Comment; Text[50])
        {
            Caption = 'Comment';
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }
    }
}
