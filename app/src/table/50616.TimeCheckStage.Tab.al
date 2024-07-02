table 50616 "HISTime Check Stage"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     73           Created

    Caption = 'Time Check Stage';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "From Minimum Working Time (H.)"; Decimal)
        {
            BlankZero = false;
            Caption = 'From Minimum Working Time (H.)';
            DecimalPlaces = 0 : 2;
            MaxValue = 24;
            MinValue = 0;
            NotBlank = false;
        }
        field(10; "Minimum Break (H.)"; Decimal)
        {
            Caption = 'Minimum Break (H.)';
            DecimalPlaces = 0 : 2;
            MaxValue = 24;
            MinValue = 0;
        }
        field(11; Allowed; Boolean)
        {
            Caption = 'Allowed';
            InitValue = true;
        }
    }

    keys
    {
        key(Key1; "From Minimum Working Time (H.)")
        {
            Clustered = true;
        }
    }
}
