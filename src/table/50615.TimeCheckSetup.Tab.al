table 50615 "HISTime Check Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     73           Created
    //                         85           New Field "Default Time Source"
    //                         138          New Field "Warning On Days Without Cap."
    //                         1573         New Field "Auto Release on Posting"

    Caption = 'Time Check Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = false;
        }
        field(10; "Time Check Activated"; Boolean)
        {
            Caption = 'Time Check Activated';
        }
        field(20; "Default Start Time ZDE"; Time)
        {
            Caption = 'Default Start Time ZDE';
        }
        field(21; "Default End Time ZDE"; Time)
        {
            Caption = 'Default End Time ZDE';
        }
        field(22; "Default Break in hrs."; Decimal)
        {
            Caption = 'Default Break in hrs.';
            DecimalPlaces = 0 : 2;
        }
        field(23; "Default Time Source"; Option)
        {
            Caption = 'Default Time Source';
            OptionCaption = 'None,Setup,Work Template,TempVision';
            OptionMembers = None,Setup,"Work Template",TempVision;
        }
        field(24; "Warning On Days Without Cap."; Boolean)
        {
            Caption = 'Warning On Days Without Capacity';
        }
        field(25; "Auto Release on Posting"; Boolean)
        {
            Caption = 'Auto Release on Posting';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}
