pageextension 50296 "HISX2API MapSubpage Ext" extends "HISExcel Mapping Subpage"
{
    layout
    {
        addlast(RepeaterCtrl)
        {
            field("HISJSON Property Name"; Rec."HISJSON Property Name")
            {
                ApplicationArea = All;
                ToolTip = 'JSON property name used in API payloads. Falls back to Headline when empty.';
            }
            field("HISAPI Skip"; Rec."HISAPI Skip")
            {
                ApplicationArea = All;
                ToolTip = 'When enabled, this field is excluded from API export and import. Excel/CSV/XML behaviour is unchanged.';
            }
        }
    }
}
