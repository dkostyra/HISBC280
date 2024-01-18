page 50082 "HISAssembly Packing"
{
    AutoSplitKey = true;
    Caption = 'Assembly Packing';
    PageType = ListPart;
    SourceTable = "Assembly Spare Part";
    SourceTableView = SORTING ("No.", Type, "Line No.")
                      ORDER(Ascending)
                      WHERE (Type = CONST (Coverage));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Position; Position)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field(Dimension; Dimension)
                {
                }
                field(Weight; Weight)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}

