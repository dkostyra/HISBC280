pageextension 50018 HISAssemblyBOM extends "Assembly BOM"
{
    layout
    {
        addafter(Description)
        {
            field(HISItemDescription2; Item."Description 2")
            {
                ApplicationArea = All;
                Caption = 'Description 2';
                Editable = false;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if not Item.Get(Rec."No.") then
            Clear(Item);
    end;

    var
        Item: Record Item;
}
