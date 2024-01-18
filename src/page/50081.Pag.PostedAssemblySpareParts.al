page 50081 "HISPosted Assembly Spare Parts"
{
    Caption = 'Posted Assembly Spare Parts';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Posted Assembly Spare Part";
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
            }
        }
    }

    actions
    {
    }

    var
        AssHeader: Record "Assembly Header";
}

