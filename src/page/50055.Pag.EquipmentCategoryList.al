page 50055 "HISEquipment Category List"
{
    ApplicationArea = All;
    Caption = 'Equipment Category List';
    PageType = List;
    SourceTable = "HISEquipment Category";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec."Code") { }
                field(Description; Rec.Description) { }
            }
        }
    }
}
