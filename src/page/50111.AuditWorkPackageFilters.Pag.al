#pragma implicitwith disable
page 50111 "HISAudit Work Package Filters"
{
    ApplicationArea = All;
    Caption = 'Work Package Filter';
    PageType = List;
    SourceTable = "HISAudit Work Package Filter";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Audit Code"; Rec."Audit Code")
                {
                    Visible = false;
                }
                field("Work Package Code"; Rec."Work Package Code") { }
                field("Min. Net Amount"; Rec."Min. Net Amount") { }
            }
        }
    }
}

#pragma implicitwith restore
