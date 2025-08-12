tableextension 50129 HISKVSPSAJobAccScheduleLine extends "KVSPSAJob Acc. Schedule Line"
{
    fields
    {
        field(50000; HISIncludeInProjectControl; Boolean)
        {
            Caption = 'Include in Project Control';
            DataClassification = CustomerContent;
        }
        field(50610; HISAdditionType; Enum HISAdditionType)
        {
            Caption = 'Addition Type';
            DataClassification = CustomerContent;
        }
    }
}
