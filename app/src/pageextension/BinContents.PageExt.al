pageextension 50317 HISBinContents extends "Bin Contents"
{
    layout
    {
        addafter("Item No.")
        {
            field(HISItemDescription; Rec."HISItem Description")
            {
                ApplicationArea = All;
            }
        }
    }
}
