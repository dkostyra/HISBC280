page 50045 EquipmentLocationList
{
    ApplicationArea = All;
    Caption = 'Equipment Location';
    PageType = List;
    SourceTable = "Equipment Location";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Responsible Name"; Rec."Responsible Name")
                {
                }
                field("Responsible No."; Rec."Responsible No.")
                {
                }
                field("Whse. Clerk Name"; Rec."Whse. Clerk Name")
                {
                }
                field("Whse. Clerk No."; Rec."Whse. Clerk No.")
                {
                }
            }
        }
    }
}
