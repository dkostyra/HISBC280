tableextension 50160 "HISPSAPostedJobEvalTemplateLi" extends KVSPSAPostedJobEvalTemplateLi
{
    fields
    {
        field(50610; "HISAddition Type"; Option)
        {
            Caption = 'Addition Type';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            OptionCaption = 'Normal,Level 1,Administration,Sales,Risk,Interest,Level 2,Total With Level 2';
            OptionMembers = Normal,"Level 1",Administration,Sales,Risk,Interest,"Level 2","Total With Level 2";
        }

    }
}
