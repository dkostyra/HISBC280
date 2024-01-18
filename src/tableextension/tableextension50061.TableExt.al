tableextension 50061 HIStableextension50061 extends "Assembly Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     920          New Fields 50000 + 50001 Net Weight, Total Weight
    fields
    {
        field(50000; "HISNet Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'KVS001.stw';
            MinValue = 0;
        }
        field(50001; "HISTotal Weight"; Decimal)
        {
            Caption = 'Total Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'KVS001.stw';
            Editable = false;
        }
    }
}

