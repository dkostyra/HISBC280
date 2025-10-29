table 50041 HISNonstockItemImport
{
    Caption = 'NonstockItemImport';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Manufacturer Code"; Code[10])
        {
            Caption = 'Manufacturer Code';
            //TableRelation = Manufacturer.Code;
        }
        field(3; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            //TableRelation = Vendor."No.";

        }
        field(4; "Vendor Item No."; Code[50])
        {
            Caption = 'Vendor Item No.';

        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
            Editable = true;

        }
        field(6; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
            //TableRelation = "Unit of Measure";

        }
        field(7; "Published Cost"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Published Cost';

        }
        field(8; "Negotiated Cost"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Negotiated Cost';

        }
        field(9; "Unit Price"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Price';

        }
        field(10; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 5;

        }
        field(11; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 5;

        }
        field(15; "Bar Code"; Code[20])
        {
            Caption = 'Bar Code';

        }
        field(16; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item."No.";

        }
        field(17; "Item No. Series"; Code[20])
        {
            Caption = 'Item No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(97; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(98; "Item Templ. Code"; Code[20])
        {
            Caption = 'Item Template Code';
            TableRelation = "Item Templ.";
        }
        field(50000; "HISDescription 2"; Text[50])
        {
            Caption = 'Description 2';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }

        field(50002; HISGTIN; Text[20])
        {
            Caption = 'GTIN';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50003; HISObsolete; Boolean)
        {
            Caption = 'Obsolete';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50004; HISTreated; Boolean)
        {
            Caption = 'Treated';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50010; "HISCreation DateTime"; DateTime)
        {
            Caption = 'Creation DateTime';
            DataClassification = CustomerContent;
            Description = 'HIS';
            Editable = false;
        }
        field(50020; "HISQty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DataClassification = CustomerContent;
            BlankZero = true;
        }
        field(50021; "HISPrice Unit of Measure"; Decimal)
        {
            Caption = 'Price Unit of Measure';
            DataClassification = CustomerContent;
            BlankZero = true;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(key2; HISTreated)
        {

        }
    }
}