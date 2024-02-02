#pragma implicitwith disable
page 50082 "HISAssembly Packing"
{
    AutoSplitKey = true;
    Caption = 'Assembly Packing';
    PageType = ListPart;
    SourceTable = "HISAssembly Spare Part";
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

