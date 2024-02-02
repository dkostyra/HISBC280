tableextension 50117 HIStableextension50117 extends KVSPSAJobAccountSetupNew
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     1015         new field: 50100 Dim. Code Responsibility Cent. (Code20)
    fields
    {
        field(50100; "HISDim. Code Responsibility Cent."; Code[20])
        {
            Caption = 'Dimension Code Responsibility Center';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = Dimension;
        }
    }
}

