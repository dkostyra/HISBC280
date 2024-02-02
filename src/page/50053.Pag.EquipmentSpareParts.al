page 50053 "HISEquipment Spare Parts"
{
    PageType = List;
    SourceTable = "HISEquipment Spare Part";
    SourceTableView = SORTING("Equipment No.", Code)
                      WHERE("Equipment No." = CONST(0));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
    }

    actions
    {
    }
}

