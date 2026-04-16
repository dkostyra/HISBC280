// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-04-09  200181063  AnMa    neues Feld "HISOnHoldUserID"

tableextension 50075 "HISVendor Ledger Entry" extends "Vendor Ledger Entry"
{
    fields
    {
        field(50000; HISOnHoldUserID; Code[50])
        {
            Caption = 'On Hold (User ID)';
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
}