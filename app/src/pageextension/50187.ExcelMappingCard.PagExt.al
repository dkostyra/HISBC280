pageextension 50269 "HISX2API MapCard Ext" extends "HISExcel Mapping Card"
{
    layout
    {
        addlast(Content)
        {
            group(APISettings)
            {
                Caption = 'API Settings';

                field("HISAPI Enabled"; Rec."HISAPI Enabled")
                {
                    ApplicationArea = All;
                    ToolTip = 'When enabled, this mapping can be used as source or target in an X2API Connection.';
                }
                field("HISAPI Endpoint Code"; Rec."HISAPI Endpoint Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Short code used to identify this mapping in API connections.';
                }
                field("HISAPI Direction"; Rec."HISAPI Direction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Controls whether this mapping may be used for export (read), import (write), or both.';
                }
            }
        }
    }
}
