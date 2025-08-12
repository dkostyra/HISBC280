pageextension 50642 HISCDCPurchInvoiceMatch extends "CDC Purch. Invoice Match"
{
    layout
    {
        modify(ReceiptLines)
        {
            Enabled = PurchReceiptLinesVisible;
            Visible = PurchReceiptLinesVisible;
        }
    }

    trigger OnOpenPage()
    var
        CDCDocumentCategory: Record "CDC Document Category";
    begin
        PurchReceiptLinesVisible :=
            not (CDCDocumentCategory.Get(Rec."Document Category Code") and
                (CDCDocumentCategory."HISDocument Type" = Enum::HISCDCDocumentType::OrderConfirmation));
    end;

    var
        PurchReceiptLinesVisible: Boolean;
}
