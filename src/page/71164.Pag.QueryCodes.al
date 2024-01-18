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
    SourceTable = "Query Code";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Allowance %"; "Allowance %")
                {
                }
            }
        }
    }

    actions
    {
    }
}

