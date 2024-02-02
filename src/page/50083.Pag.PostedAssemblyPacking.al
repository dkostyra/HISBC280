#pragma implicitwith disable
page 50083 "HISPosted Assembly Packing"
{
    Caption = 'Posted Assembly Packing';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "HISPosted Assembly Spare Part";
    SourceTableView = SORTING("No.", Type, "Line No.")
                      ORDER(Ascending)
                      WHERE(Type = CONST(Coverage));

    layout
    {
        area(content)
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

    actions
    {
    }
}

#pragma implicitwith restore

