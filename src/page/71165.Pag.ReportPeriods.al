#pragma implicitwith disable
page 71165 "HISReport Periods"
{
    ApplicationArea = All;
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         14.02.12 sk     created
    // 01         12.06.12 JHO    Name of Text Constant changed in accordance with coding guide

    Caption = 'Report Periods';
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "HISReport Period";

    layout
    {
        area(Content)
        {
            group(Options)
            {
                Caption = 'Options';
                repeater(Control56000)
                {
                    ShowCaption = false;
                    field("Report Period"; Rec."Report Period")
                    {
                    }
                    field("Use for report"; Rec."Use for report")
                    {
                    }
                    field("Report Name"; Rec."Report Name")
                    {
                    }
                    field("From No. of days"; Rec."From No. of days")
                    {
                    }
                    field("To No. of days"; Rec."To No. of days")
                    {
                    }
                    field(Description; Rec.Description)
                    {
                    }
                }
            }
        }
    }

    local procedure CodeSelectSortOnPush()
    begin
    end;

    local procedure ReportSelectSortOnValidate()
    begin
    end;

    local procedure CodeSelectSortOnValidate()
    begin
    end;
}

#pragma implicitwith restore
