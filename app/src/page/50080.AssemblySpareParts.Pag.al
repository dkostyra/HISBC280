page 50080 "HISAssembly Spare Parts"
{
    ApplicationArea = All;
    UsageCategory = None;
    AutoSplitKey = true;
    Caption = 'Assembly Spare Parts';
    PageType = ListPart;
    SourceTable = "HISAssembly Spare Part";
    SourceTableView = sorting("No.", Type, "Line No.")
                      order(ascending)
                      where(Type = const(SparePart));
    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Item No."; Rec."Item No.")
                {
                    trigger OnValidate()
                    var
                        AssHeader: Record "Assembly Header";
                    begin
                        if AssHeader.Get(enum::"Assembly Document Type"::Order, Rec."No.") then
                            Rec."Location Code" := AssHeader."Location Code";
                    end;
                }
                field("Bin Code"; Rec."Bin Code") { }
                field("Item Description"; Rec."Item Description") { }
                field("Item Description 2"; Rec."Item Description 2") { }
                field(Quantity; Rec.Quantity)
                {
                    trigger OnValidate()
                    begin
                        if Rec.Type = Enum::HISAssemblySparePartType::SparePart then
                            if AssHeader.Get(enum::"Assembly Document Type"::Order, Rec."No.") then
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
