tableextension 50095 HISKVSKBASalesOrderType extends KVSKBASalesOrderType
{
    fields
    {
        field(50000; HISHandymanOrderType; Enum GSG_HandymanOrderType)
        {
            Caption = 'Handyman Order Type';
            DataClassification = CustomerContent;
        }
        field(50001; HISKVSPSAJobType; Code[10])
        {
            Caption = 'Job Type';
            DataClassification = CustomerContent;
            TableRelation = "KVSPSAJob Type";
        }
    }
}