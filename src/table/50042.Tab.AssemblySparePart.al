table 50042 "HISAssembly Spare Part"
{
    Caption = 'Assembly Spare Part';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Spare Part,Coverage';
            OptionMembers = "Spare Part",Coverage;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Type = Type::"Spare Part" then
                    if Item.Get("Item No.") then begin
                        "Item Description" := Item.Description;
                        "Item Description 2" := Item."Description 2";
                    end;
            end;
        }
        field(5; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
        }
        field(6; "Item Description 2"; Text[50])
        {
            Caption = 'Item Description 2';
        }
        field(7; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(9; "Bin Code"; Code[10])
        {
            Caption = 'Bin Code';
            TableRelation = Bin.Code;
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(11; "Unit of Measure"; Code[20])
        {
            Caption = 'Unit of Measure';
            TableRelation = "Unit of Measure".Code;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(12; Position; Integer)
        {
            Caption = 'Pos';
        }
        field(13; Dimension; Text[30])
        {
            Caption = 'Dimension';
        }
        field(14; Weight; Decimal)
        {
            Caption = 'Weight';
            DecimalPlaces = 0 : 2;
        }
        field(15; Description; Text[80])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "No.", Type, "Line No.")
        {
            Clustered = true;
        }
    }
}
