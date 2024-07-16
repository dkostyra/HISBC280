table 50020 "HISEPlan Item Im-/Export"
{
    Caption = 'EPlan Item Im-/Export';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = false;
            Caption = 'Entry No.';
        }
        field(2; "EPlan No."; Code[250])
        {
            Caption = 'Item No.';
            Description = 'Artikelnummer';

            trigger OnValidate()
            begin
                EPlanManagement.CheckItemsForLine(Rec);
            end;
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'NAV Item No.';
            Description = 'ERP Nummer';
            TableRelation = Item."No.";
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                EPlanManagement.CheckItemsForLine(Rec);
            end;
        }
        field(4; "Vendor Item No."; Code[250])
        {
            Caption = 'Vendor Item No.';
            Description = 'Bestellnummer';
        }
        field(5; "Description 2"; Text[250])
        {
            Caption = 'Type No.';
            Description = 'Typnummer';
        }
        field(6; "Vendor Short"; Text[250])
        {
            Caption = 'Vendor Short';
            Description = 'Hersteller kurz';
        }
        field(7; Vendor; Text[250])
        {
            Caption = 'Vendor Long';
            Description = 'Hersteller lang';

            trigger OnValidate()
            begin
                EPlanManagement.CheckItemsForLine(Rec);
            end;
        }
        field(8; "EPlan Description"; Text[250])
        {
            Caption = 'Description';
            Description = 'Bezeichnung 1';
        }
        field(9; "EPlan Description ENU"; Text[250])
        {
            Caption = 'Description ENU';
            Description = 'Bezeichnung 1 ENU';
        }
        field(10; "Eplan Description 2"; Text[250])
        {
            Caption = 'Description 2';
            Description = 'Bezeichnung 2';
        }
        field(11; "Eplan Description 2 ENU"; Text[250])
        {
            Caption = 'Description 2 ENU';
            Description = 'Bezeichnung 2 ENU';
        }
        field(12; "Spare Part"; Text[100])
        {
            Caption = 'Spare Part';
            Description = 'Ersatzteil';
        }
        field(13; "Unit of Measure"; Text[30])
        {
            Caption = 'Unit of Measure';
            Description = 'Mengeneinheit';

            trigger OnValidate()
            begin
                EPlanManagement.CheckItemsForLine(Rec);
            end;
        }
        field(14; Blocked; Boolean)
        {
            Caption = 'Blocked';
            Description = 'Auslaufartikel';
        }
        field(100; Direction; Enum HISEplanDirection)
        {
            Caption = 'Direction';
        }
        field(101; Treated; Boolean)
        {
            Caption = 'Treated';
        }
        field(150; "Creation DateTime"; DateTime)
        {
            Caption = 'Creation DateTime';
        }
        field(151; "Creation UserID"; Code[50])
        {
            Caption = 'Creation User ID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            Editable = false;
        }
        field(152; "No. of Errors"; Integer)
        {
            CalcFormula = count("HISEPlan Log" where(Type = const(Error),
                                                   "Item No." = field("Item No."),
                                                   "Import Entry No." = field("Entry No.")));
            Caption = 'No. of Errors';
            Editable = false;
            FieldClass = FlowField;
        }
        field(153; "Ignore Error"; Boolean)
        {
            Caption = 'Ignore Error';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        "Creation DateTime" := CurrentDateTime;
#pragma warning disable AA0139        
        "Creation UserID" := UserId;
#pragma warning restore AA0139        
    end;

    var
        EPlanManagement: Codeunit "HISEPlan Mgt";
}
