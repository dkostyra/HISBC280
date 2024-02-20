table 50206 "HISSAP Absence Export Buffer"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     0132         Created

    Caption = 'SAP Absence Export Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
            Editable = false;
        }
        field(10; "Cause of Absence Code"; Code[10])
        {
            Caption = 'Cause of Absence Code';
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
        field(20; "From Date"; Date)
        {
            Caption = 'From Date';
            Editable = false;
        }
        field(21; "To Date"; Date)
        {
            Caption = 'To Date';
            Editable = false;
        }
        field(25; "Day Count"; Decimal)
        {
            Caption = 'Day Count';
            Editable = false;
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
