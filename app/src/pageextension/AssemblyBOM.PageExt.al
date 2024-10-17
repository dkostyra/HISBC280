pageextension 50018 "HISAssembly BOM" extends "Assembly BOM"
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

    var
        Item: Record Item;

}
