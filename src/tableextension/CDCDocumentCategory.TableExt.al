tableextension 50396 "HISCDC Document Category" extends "CDC Document Category"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2022-02-14  psc  HOER46-5     Fields added: 50000 - 50001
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
        field(50001; "HISFieldmapping for ECM"; Integer)
        {
            Caption = 'Fieldmapping for ECM';
            DataClassification = CustomerContent;
            Description = 'KVS001.psc';
            // ToDo : Fielmapping TableRelation
            //TableRelation = "Fieldmapping Header"."Entry No.";
        }
    }
}
