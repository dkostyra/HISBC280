page 50111 "HISAudit Work Package Filters"
{
    Caption = 'Work Package Filter';
    PageType = List;
    SourceTable = "Audit Work Package Filter";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Audit Code"; "Audit Code")
                {
                    Visible = false;
                }
                field("Work Package Code"; "Work Package Code")
                {
                }
                field("Min. Net Amount"; "Min. Net Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}

