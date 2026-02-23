table 50102 HISInspection
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Test Object"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(2; Department; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; ID; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Serial Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Inspection Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Next Inspection"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Inspection Passed"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Device Manufacturer"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Inspection Interval (Month)"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Equipment No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Processing Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = " ",Processed,"Equipment Not Found","Test Entry Not Found","Already Passed";
        }
        field(12; "Test Type"; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = "HISEquipment Test Type".Code;
        }
    }

    keys
    {
        key(PK; "Equipment No.")
        {
            Clustered = true;
        }
    }
}
