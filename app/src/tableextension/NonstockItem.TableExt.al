tableextension 50094 "HISNonstock Item" extends "Nonstock Item"
{
    fields
    {
        field(50000; "HISDescription 2"; Text[50])
        {
            Caption = 'Description 2';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50001; "HISVendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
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

    trigger OnBeforeInsert()
    begin
        Rec."HISCreation DateTime" := CurrentDateTime;
    end;
}
