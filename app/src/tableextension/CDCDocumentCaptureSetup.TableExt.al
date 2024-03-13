tableextension 50395 "HISCDC Document Capture Setup" extends "CDC Document Capture Setup"
{
    fields
    {
        field(50000; "HISFieldmapping Guar. Cust."; Integer)
        {
            Caption = 'Fieldmapping Guarantee Statement Customer';
            DataClassification = CustomerContent;
            Description = 'KVS002.TEN';
            // ToDo : Fieldmapping Tablerelation
            //TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(50001; "HISFieldmapping Guar. Vend."; Integer)
        {
            Caption = 'Fieldmapping Guarantee Statement Vendor';
            DataClassification = CustomerContent;
            Description = 'KVS002.TEN';
            // TODO FieldMapping ECM
            // TableRelation = "Fieldmapping Header"."Entry No.";
        }
    }
}
