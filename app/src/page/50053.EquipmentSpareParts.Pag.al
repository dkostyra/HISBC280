page 50053 "HISEquipment Spare Parts"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Equipment Spare Parts';
    PageType = List;
    SourceTable = "HISEquipment Spare Part";
    SourceTableView = sorting("No.", "Code", "Line No.")
                      where("Equipment No." = const(0));
    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
    }
}
