#pragma implicitwith disable
page 50081 "HISPosted Assembly Spare Parts"
{
    Caption = 'Posted Assembly Spare Parts';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "HISPosted Assembly Spare Part";
    SourceTableView = SORTING("No.", Type, "Line No.")
                      ORDER(Ascending)
                      WHERE(Type = CONST("Spare Part"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.") { }
                field("Bin Code"; Rec."Bin Code") { }
                field("Item Description"; Rec."Item Description") { }
                field("Item Description 2"; Rec."Item Description 2") { }
                field(Quantity; Rec.Quantity)
                {

                    trigger OnValidate()
                    begin
                        if Rec.Type = Rec.Type::"Spare Part" then
                            if AssHeader.Get(AssHeader."Document Type"::Order, Rec."No.") then
                                Rec."Total Quantity" := AssHeader."Quantity to Assemble (Base)" * Rec.Quantity;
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

#pragma implicitwith restore

