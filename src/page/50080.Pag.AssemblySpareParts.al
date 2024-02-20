#pragma implicitwith disable
page 50080 "HISAssembly Spare Parts"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'HISAssembly Spare Parts';
    PageType = ListPart;
    SourceTable = "HISAssembly Spare Part";
    SourceTableView = sorting("No.", Type, "Line No.")
                      order(ascending)
                      where(Type = const("Spare Part"));
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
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
                field("Total Quantity"; Rec."Total Quantity")
                {
                    Visible = false;
                }
            }
        }
    }

    var
        AssHeader: Record "Assembly Header";
}

#pragma implicitwith restore
