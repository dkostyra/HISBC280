pageextension 50154 HISTransferOrder extends "Transfer Order"
{
    layout
    {
        addlast(factboxes)
        {
            part(PSPCommentSheetView; HISTransferOrderCommentFactbox)
            {
                ApplicationArea = all;
                Caption = 'Comments', Comment = 'Bemerkungen';
                Provider = TransferLines;
                UpdatePropagation = Both;
                SubPageLink =
                    "Document No." = field("Document No."),
                    "Line No." = field("Line No.");
            }
        }
    }
}