page 50053 "HISEquipment Spare Parts"
{
    ApplicationArea = All;
    Caption = 'HISEquipment Spare Parts';
    PageType = List;
    SourceTable = "HISEquipment Spare Part";
    SourceTableView = sorting("Equipment No.", Code)
                      where("Equipment No." = const(0));
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
    }
}
