page 50001 "Cost Center Responsibilities"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw     260          Created
    // 
    // HIS
    // ---
    // 001 2022-05-18  DAKO    Merge        New Field "Purchase Order Type"
    // 002 2023-02-28  DAKO                 New Field "Dimension Name"

    Caption = 'Cost Center Responsibilities';
    PageType = List;
    SourceTable = "Cost Center Responsibility";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Dimension Code"; "Dimension Code")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension Name"; "Global Dimension Name")
                {
                }
                field("Purchase Order Type"; "Purchase Order Type")
                {
                }
                field("Person Responsible"; "Person Responsible")
                {
                }
                field("Responsible Name"; "Responsible Name")
                {
                }
                field("Person Responsible Substitute"; "Person Responsible Substitute")
                {
                }
                field("Responsible Substitute Name"; "Responsible Substitute Name")
                {
                }
                field("HISRelease Limit Code"; "HISRelease Limit Code")
                {
                }
                field("HISRelease Limit Amount"; "HISRelease Limit Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}

