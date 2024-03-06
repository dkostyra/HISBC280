pageextension 50285 "HISCRK Voucher Type Chart" extends "CRK Voucher Type Chart"
{
    //Unsupported feature: Property Insertion (RefreshOnActivate) on ""CRK Voucher Type Chart"(Page 5050254)".

    layout
    {
        //Unsupported feature: Property Deletion (Visible) on ""Pay Type Payment"(Control 1113400009)".

        //Unsupported feature: Property Deletion (Visible) on ""Pay Type Payment Reverse"(Control 1113400007)".

        addafter(BlockedFld)
        {
            field(HISShowAtDocumentEntry; Rec.ShowAtDocumentEntry)
            {
                ApplicationArea = All;
                ToolTip = 'This tick can be used to determine whether or not this document type is displayed in the selection when entering the document type.';
                Visible = false;
            }
        }
    }
}
