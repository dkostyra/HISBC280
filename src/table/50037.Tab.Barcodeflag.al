table 50037 "HISBarcode flag"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-26  stw                  Created for ECM Bridge

    Caption = 'Barcode flag';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Barcode; Code[20])
        {
            Caption = 'Barcode';
        }
        field(2; SessionID; Integer)
        {
            Caption = 'SessionID';
        }
        field(10; TableID; Integer)
        {
            Caption = 'TableID';
        }
        field(11; Position; Text[250])
        {
            Caption = 'Position';
        }
        field(20; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
    }

    keys
    {
        key(Key1; Barcode, SessionID)
        {
            Clustered = true;
        }
    }
}
