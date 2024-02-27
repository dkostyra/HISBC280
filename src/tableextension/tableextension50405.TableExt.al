tableextension 50405 "HISCDC Purch. Doc. Match" extends "CDC Purch. Doc. Match"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2022-02-18  psc  HOER46-5     Field added: 50000
    //                                   Key added: Document Type,Purch. Doc. Type,Purch. Doc. No.,Purch. Line No.
    fields
    {
        field(50000; "HISDocument Type"; Option)
        {
            Caption = 'Document Type';
            DataClassification = CustomerContent;
            Description = 'KVS001.psc';
            OptionCaption = 'Default,Order Confirmation';
            OptionMembers = Default,"Order Confirmation";
        }
    }
    // keys
    // {
    //     key(Key1; "Document Type", "Purch. Doc. Type", "Purch. Doc. No.", "Purch. Line No.")
    //     {
    //         SumIndexFields = Quantity, "Direct Unit Cost";
    //     }
    // }
}
