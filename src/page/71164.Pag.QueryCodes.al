#pragma implicitwith disable
page 71164 "HISQuery Codes"
{
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         14.02.12 sk     created

    Caption = 'Query Codes';
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "HISQuery Code";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field("Allowance %"; Rec."Allowance %") { }
            }
        }
    }

    actions
    {
    }
}

#pragma implicitwith restore

