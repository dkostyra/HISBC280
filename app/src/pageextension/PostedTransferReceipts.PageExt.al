pageextension 50322 HISPostedTransferReceipts extends "Posted Transfer Receipts"
{
    layout
    {
        addlast(Control1)
        {
            field("HISTransfer Order No."; Rec."Transfer Order No.")
            {
                ApplicationArea = All;
            }
        }
    }
}
