page 50080 "HISAssembly Spare Parts"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Assembly Spare Part";
    SourceTableView = SORTING ("No.", Type, "Line No.")
                      ORDER(Ascending)
                      WHERE (Type = CONST ("Spare Part"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {

                    trigger OnValidate()
                    begin
                        /*
                        IF AssHeader.GET("No.") THEN BEGIN
                          "Location Code" := AssHeader."Location Code";
                        END;
                        */

                    end;
                }
                field("Bin Code"; "Bin Code")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Item Description 2"; "Item Description 2")
                {
                }
                field(Quantity; Quantity)
                {

                    trigger OnValidate()
                    begin
                        if Type = Type::"Spare Part" then
                            if AssHeader.Get(AssHeader."Document Type"::Order, "No.") then
                                "Total Quantity" := AssHeader."Quantity to Assemble (Base)" * Quantity;
                    end;
                }
                field("Total Quantity"; "Total Quantity")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }

    var
        AssHeader: Record "Assembly Header";
}

