page 50055 "HISEquipment Category List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Equipment Category List';
    PageType = List;
    SourceTable = "HISEquipment Category";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Code"; Rec."Code") { }
                field(Description; Rec.Description) { }
            }
        }
    }
}
