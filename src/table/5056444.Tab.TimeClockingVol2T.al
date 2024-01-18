table 5056444 "HISTime Clocking Vol.2/T"
{
    Caption = 'Time Clocking Vol.2';
    Description = 'GrTimeClock2';

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
            TableRelation = "Employee/T"."No.";
        }
        field(2; "Current Date"; Date)
        {
            Caption = 'Current Date';
            NotBlank = true;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(4; Name; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Employee No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; Weekday; Text[31])
        {
            CalcFormula = Lookup (Date."Period Name" WHERE ("Period Type" = CONST (Date),
                                                           "Period Start" = FIELD ("Current Date")));
            Caption = 'Weekday';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Record Type"; Option)
        {
            Caption = 'Record Type';
            OptionCaption = ' ,Coming,Leaving,Errand,Department,Break,Access,Inquiry,Info,Order Begin Serial,Order Begin Parallel,Order End Parallel,Order Begin Collect,Order End Collect,Order startet,Order finished,Quantity,Scrap,Scrap Code,Serial No.,Lot No.,Presence Time';
            OptionMembers = " ",Coming,Leaving,Errand,Department,"Break",Access,Inquiry,Info,"Order Begin Serial","Order Begin Parallel","Order End Parallel","Order Begin Collect","Order End Collect","Order startet","Order finished",Quantity,Scrap,"Scrap Code","Serial No.","Lot No.","Presence Time";
        }
        field(11; Clocking; Time)
        {
            Caption = 'Clocking';
        }
        field(20; "GPS Plus Code"; Code[20])
        {
            Caption = 'GPS Plus Code';
        }
        field(21; "GPS Plus Code Location"; Text[80])
        {
            Caption = 'GPS Plus Code Location';
        }
        field(30; "Decimal Degree Latitude"; Decimal)
        {
            Caption = 'Decimal Degree Latitude';
        }
        field(31; "Decimal Degree Longitude"; Decimal)
        {
            Caption = 'Decimal Degree Longitude';
        }
        field(40; "DMS Latitude Geographic"; Option)
        {
            Caption = 'DMS Latitude Geographic';
            OptionCaption = ' ,North,South';
            OptionMembers = " ",North,South;
        }
        field(41; "DMS Latitude Degrees"; Decimal)
        {
            Caption = 'DMS Latitude Degrees';
        }
        field(42; "DMS Latitude Minutes"; Decimal)
        {
            Caption = 'DMS Latitude Minutes';
        }
        field(43; "DMS Latitude Seconds"; Decimal)
        {
            Caption = 'DMS Latitude Seconds';
        }
        field(50; "DMS Longitude Geographic"; Option)
        {
            Caption = 'DMS Longitude Geographic';
            OptionCaption = ' ,North,South';
            OptionMembers = " ",North,South;
        }
        field(51; "DMS Longitude Degrees"; Decimal)
        {
            Caption = 'DMS Longitude Degrees';
        }
        field(52; "DMS Longitude Minutes"; Decimal)
        {
            Caption = 'DMS Longitude Minutes';
        }
        field(53; "DMS Longitude Seconds"; Decimal)
        {
            Caption = 'DMS Longitude Seconds';
        }
    }

    keys
    {
        key(Key1; "Employee No.", "Current Date", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

