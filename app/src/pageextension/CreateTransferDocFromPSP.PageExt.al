pageextension 50291 HISCreateTransferDocFromPSP extends KVSPSACreateTransferDocFromPSP
{
    layout
    {
        addafter(LocationCode)
        {
            field("HISBin Code"; Rec."Bin Code")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}
