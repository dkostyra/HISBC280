tableextension 50190 "HISX2API MapLine Ext" extends "HISExcel Mapping"
{
    fields
    {
        field(50000; "HISJSON Property Name"; Text[80])
        {
            Caption = 'JSON Property Name';
            DataClassification = CustomerContent;
            ToolTip = 'Property name used in the JSON payload for API export/import. Falls back to Headline if empty. Use camelCase for REST conventions, e.g. "postingDate".';
        }
        field(50001; "HISAPI Skip"; Boolean)
        {
            Caption = 'API Skip';
            DataClassification = CustomerContent;
            ToolTip = 'When enabled, this field is excluded from API export and import. All other mapping behaviour (Excel, CSV, XML) is unaffected.';
        }
    }
}
