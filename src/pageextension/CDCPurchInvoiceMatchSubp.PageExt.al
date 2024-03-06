#pragma implicitwith disable
pageextension 50643 "HISCDCPurchInvoiceMatchSubp." extends "CDC Purch. Invoice Match Subp."
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS142  2020-10-27  DAKO    100061406    New Field "Vendor Item No."
    layout
    {
        addafter(Quantity)
        {
            field("HISVendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
    }
}

#pragma implicitwith restore
