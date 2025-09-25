tableextension 50114 HISTempVisionSetupVol3TVX extends TempVisionSetupVol3TVX
{
    fields
    {
        field(50020; "HISGE/Export Agiles"; Boolean)
        {
            Caption = 'GE/Export Agiles';
            DataClassification = CustomerContent;
        }
        field(50021; "HISGE/Agiles Superior"; Boolean)
        {
            Caption = 'GE/Agiles Superior';
            DataClassification = CustomerContent;
        }

    }
}
