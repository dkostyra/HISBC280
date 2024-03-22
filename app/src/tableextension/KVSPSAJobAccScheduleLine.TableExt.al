tableextension 50129 HISKVSPSAJobAccScheduleLine extends "KVSPSAJob Acc. Schedule Line"
{
    fields
    {
        field(50000; "HISInclude in Project Control"; Boolean)
        {
            Caption = 'Include in Project Control';
            DataClassification = CustomerContent;
        }
        field(50610; "HISAddition Type"; enum HISAdditionType)
        {
            Caption = 'Addition Type';
            DataClassification = CustomerContent;
        }
    }
}
