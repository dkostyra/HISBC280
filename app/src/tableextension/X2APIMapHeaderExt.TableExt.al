tableextension 50189 "HISX2API MapHeader Ext" extends "HISExcel Mapping Header"
{
    fields
    {
        field(50000; "HISAPI Enabled"; Boolean)
        {
            Caption = 'API Enabled';
            DataClassification = CustomerContent;
            ToolTip = 'Enables this mapping for use via the X2API interface. Has no effect on Excel/CSV/XML export or import.';
        }
        field(50001; "HISAPI Endpoint Code"; Code[20])
        {
            Caption = 'API Endpoint Code';
            DataClassification = CustomerContent;
            ToolTip = 'Unique identifier used to reference this mapping from an API connection. Must be unique across all mappings.';
        }
        field(50002; "HISAPI Direction"; Option)
        {
            Caption = 'API Direction';
            DataClassification = CustomerContent;
            OptionCaption = 'Export,Import,Both';
            OptionMembers = Export,Import,Both;
            ToolTip = 'Controls which operations are permitted via API. Export = read from BC, Import = write to BC, Both = read and write.';
        }
    }
}
