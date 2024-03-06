#pragma implicitwith disable
page 50083 "HISPosted Assembly Packing"
{
    ApplicationArea = All;
    Caption = 'Posted Assembly Packing';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "HISPosted Assembly Spare Part";
    SourceTableView = sorting("No.", Type, "Line No.")
                      order(ascending)
                      where(Type = const(Coverage));

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Position; Rec.Position) { }
                field(Quantity; Rec.Quantity) { }
                field("Unit of Measure"; Rec."Unit of Measure") { }
                field(Dimension; Rec.Dimension) { }
                field(Weight; Rec.Weight) { }
                field(Description; Rec.Description) { }
            }
        }
    }
}

#pragma implicitwith restore
