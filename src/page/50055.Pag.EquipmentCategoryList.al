page 50055 "HISEquipment Category List"
{
    Caption = 'Equipment Category List';
    PageType = List;
    SourceTable = "HISEquipment Category";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec."Code") { }
                field(Description; Rec.Description) { }
            }
        }
    }

    actions
    {
    }
}

