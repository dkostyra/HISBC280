tableextension 50089 "HISProd.Order Component" extends "Prod. Order Component"
{
    // #1..64
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw    923          Insert new field 50000 "Total Weight" (Decimal)
    fields
    {
        field(50000; "HISTotal Net Weight"; Decimal)
        {
            Caption = 'Total Net Weight';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
    }
}
