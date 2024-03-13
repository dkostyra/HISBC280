tableextension 50156 "HISKVSPSAEvaluation Template" extends "KVSPSAEvaluation Template"
{
    fields
    {
        field(50000; "HISShow in Job Evaluation"; Boolean)
        {
            Caption = 'Show in Job Evaluation';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50610; "HISAddition Type"; enum HISAdditionType)
        {
            Caption = 'Addition Type';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';

        }
    }
}
