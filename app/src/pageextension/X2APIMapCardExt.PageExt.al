pageextension 50555 "HISX2API MapCard Ext" extends "HISExcel Mapping Card"
{
    layout
    {
        addlast(Content)
        {
            group(HISAPISettings)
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
                field("HISAPI JSON Transform"; Rec."HISAPI JSON Transform")
                {
                    ApplicationArea = All;
                    ToolTip = 'Applies a built-in transformation to the raw API response. Use "Frankfurter Rates" for the Frankfurter exchange rate API to convert the nested rates object into one flat record per currency.';
                }
                field("HISAPI Debug Mode"; Rec."HISAPI Debug Mode")
                {
                    ApplicationArea = All;
                    ToolTip = 'When enabled, the outgoing payload and the raw API response are shown in a preview dialog before import. Use during setup to verify data before it is written to BC.';
                }
            }
        }
    }
}
