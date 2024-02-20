table 50401 "Post. Job Shipment Pallet Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     932          Created

    Caption = 'Post. Job Shipment Pallet Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Internal Job Order,Job Shipment';
            OptionMembers = "Internal Job Order","Job Shipment";
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; Position; Text[10])
        {
            Caption = 'Position';
        }
        field(11; Quantity; Integer)
        {
            Caption = 'Quantity';
        }
        field(12; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";
        }
        field(13; "Unit of Measure"; Text[10])
        {
            Caption = 'Unit of Measure';
            Editable = false;
        }
        field(14; Measures; Text[30])
        {
            Caption = 'Measures';
        }
        field(15; Weight; Decimal)
        {
            Caption = 'Weight';
            DecimalPlaces = 2 : 2;
        }
        field(16; Description; Text[200])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
