pageextension 50642 "HISCDC Purch. Invoice Match" extends "CDC Purch. Invoice Match"
{

    layout
    {
        modify(ReceiptLines)
        {
            Enabled = PurchReceiptLinesVisible;
            Visible = PurchReceiptLinesVisible;
        }
    }

    var
        PurchReceiptLinesVisible: Boolean;

    trigger OnOpenPage()
    var
        CDCDocumentCategory: record "CDC Document Category";
    begin
        PurchReceiptLinesVisible :=
            not (CDCDocumentCategory.Get(Rec."Document Category Code") and
                (CDCDocumentCategory."HISDocument Type" = CDCDocumentCategory."HISDocument Type"::"Order Confirmation"));
    end;
}
