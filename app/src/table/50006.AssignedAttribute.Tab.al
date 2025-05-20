table 50006 "HISAssigned Attribute"
{
    Caption = 'Assigned Attribute';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISAssigned Attributes";
    LookupPageId = "HISAssigned Attributes";

    fields
    {
        field(1; "Table No."; Integer)
        {
            Caption = 'Table No.';
            NotBlank = true;
        }
        field(2; Reference; Code[20])
        {
            Caption = 'Reference';
            NotBlank = true;
            TableRelation =
            if ("Table No." = const(Database::Vendor)) Vendor
            else
            if ("Table No." = const(Database::"KVSPSAWork Package")) "KVSPSAWork Package";
        }
        field(3; "Sub Reference"; Integer)
        {
            Caption = 'Sub Reference';
        }
        field(4; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            TableRelation = HISAttribute.Code where("Table No." = field("Table No."));
        }
        field(5; Description; Text[30])
        {
            CalcFormula = lookup(HISAttribute.Description where(Code = field(Code)));
            Caption = 'Attribute Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Description 2"; Text[30])
        {
            CalcFormula = lookup(HISAttribute."Description 2" where(Code = field(Code)));
            Caption = 'Attribute Description 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; Department; Code[10])
        {
            Caption = 'Work Center';
            TableRelation = "Responsibility Center".Code;
        }
        field(9; "Individual Description"; Text[50])
        {
            Caption = 'Description';
        }
        field(20; "Department Name"; Text[100])
        {
            CalcFormula = lookup("Responsibility Center".Name where(Code = field(Department)));
            Caption = 'Department Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Department Name 2"; Text[50])
        {
            CalcFormula = lookup("Responsibility Center"."Name 2" where(Code = field(Department)));
            Caption = 'Department Name 2';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Table No.", Reference, "Sub Reference", "Code", Department)
        {
            Clustered = true;
        }
    }
}
