#pragma implicitwith disable
page 50082 "HISAssembly Packing"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Assembly Packing';
    PageType = ListPart;
    SourceTable = "HISAssembly Spare Part";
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
