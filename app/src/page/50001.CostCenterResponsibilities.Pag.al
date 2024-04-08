page 50001 "Cost Center Responsibilities"
{
    ApplicationArea = All;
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
    SourceTable = "HISCost Center Responsibility";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Dimension Code"; Rec."Dimension Code") { }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code") { }
                field("Global Dimension Name"; Rec."Global Dimension Name") { }
                field("Purchase Order Type"; Rec."Purchase Order Type") { }
                field("Person Responsible"; Rec."Person Responsible") { }
                field("Responsible Name"; Rec."Responsible Name") { }
                field("Person Responsible Substitute"; Rec."Person Responsible Substitute") { }
                field("Responsible Substitute Name"; Rec."Responsible Substitute Name") { }
                field("HISRelease Limit Code"; Rec."HISRelease Limit Code") { }
                field("HISRelease Limit Amount"; Rec."HISRelease Limit Amount") { }
            }
        }
    }
}
