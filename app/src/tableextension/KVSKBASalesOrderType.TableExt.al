tableextension 50095 HISKVSKBASalesOrderType extends KVSKBASalesOrderType
{
    fields
    {
        field(50000; HISHandymanOrderType; Enum GSG_HandymanOrderType)
        {
            Caption = 'Handyman Order Type';
            DataClassification = CustomerContent;
        }
    }
}