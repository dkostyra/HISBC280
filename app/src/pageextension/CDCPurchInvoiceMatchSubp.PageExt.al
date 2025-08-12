pageextension 50643 HISCDCPurchInvoiceMatchSubp extends "CDC Purch. Invoice Match Subp."
{
    layout
    {
        addafter(Quantity)
        {
            field("HISVendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
            }
        }
    }
}
