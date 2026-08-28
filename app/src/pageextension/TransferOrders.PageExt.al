pageextension 50200 "HISTransfer Orders" extends "Transfer Orders"
{
    layout
    {
        addafter(Status)
        {
            field(HISWorkStatus; Rec.HISWorkStatus)
            {
                ApplicationArea = All;
                Caption = 'Work Status';
            }
            field("HISShipping Contact"; Rec."HISShipping Contact")
            {
                ApplicationArea = All;
                Caption = 'Shipping Contact';
            }
        }
    }
    // Ticket#200188890 Start
    actions
    {
        addlast(Navigation)
        {
            action(HISTransferOrderArchive)
            {
                ApplicationArea = All;
                Caption = 'Transfer Order Archive';
                Image = Archive;
                RunObject = page HISTransferOrderArchiveList;
                RunPageLink = "No." = field("No.");
                ToolTip = 'Shows archived versions of this transfer order.';
            }
        }
        addlast(Category_Report)
        {
            actionref(HISTransferOrderArchiveRef; HISTransferOrderArchive)
            {
            }
        }
    }
    // Ticket#200188890 End
}