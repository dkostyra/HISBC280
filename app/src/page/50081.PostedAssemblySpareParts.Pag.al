page 50081 HISPostedAssemblySpareParts
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Posted Assembly Spare Parts';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "HISPosted Assembly Spare Part";
    SourceTableView = sorting("No.", Type, "Line No.")
                      order(ascending)
                      where(Type = const(HISAssemblySparePartType::SparePart));

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Item No."; Rec."Item No.") { }
                field("Bin Code"; Rec."Bin Code") { }
                field("Item Description"; Rec."Item Description") { }
                field("Item Description 2"; Rec."Item Description 2") { }
                field(Quantity; Rec.Quantity)
                {
                    trigger OnValidate()
                    var
                        AssemblyHeader: Record "Assembly Header";
                    begin
                        if Rec.Type = Enum::HISAssemblySparePartType::SparePart then
                            if AssemblyHeader.Get(AssemblyHeader."Document Type"::Order, Rec."No.") then
                                Rec."Total Quantity" := AssemblyHeader."Quantity to Assemble (Base)" * Rec.Quantity;
                    end;
                }
            }
        }
    }
}
