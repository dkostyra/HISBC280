page 50083 "HISPosted Assembly Packing"
{
    Caption = 'Posted Assembly Packing';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Posted Assembly Spare Part";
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

