tableextension 50095 "HISNonstock Item Setup" extends "Nonstock Item Setup"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS263  2021-05-18  DAKO    200050702    New Field "Item Nos." and new Option No. Format "Item No Series"
    fields
    {
        modify("No. Format")
        {
            //Unsupported feature: Property Modification (OptionString) on ""No. Format"(Field 2)".

            Description = 'HIS: Extend OptionString + Caption';
            OptionCaption = 'Vendor Item No.,Mfr. + Vendor Item No.,Vendor Item No. + Mfr.,Entry No.,,,Item No. Series';
        }
        field(50000; "HISItem Nos."; Code[20])
        {
            Caption = 'Item Nos.';
            DataClassification = CustomerContent;
            Description = 'HIS New';
            TableRelation = "No. Series";
        }
    }
}
