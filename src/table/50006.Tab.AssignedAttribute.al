table 50006 "HISAssigned Attribute"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS027  2019-11-12  DAKO    100046691/947 New.
    // 002 HIS101  2020-07-29  DAKO    HWS1112      New Table Relation to Work Package
    // 003 HIS     2022-05-12  DAKO    Merge        New Fields "Department Name" & "Department Name 2"

    Caption = 'Assigned Attribute';
    DrillDownPageID = "Assigned Attributes";
    LookupPageID = "Assigned Attributes";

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
            TableRelation = IF ("Table No." = CONST(23)) Vendor
            ELSE
            IF ("Table No." = CONST(5026269)) "KVSPSAWork Package";
        }
        field(3; "Sub Reference"; Integer)
        {
            Caption = 'Sub Reference';
        }
        field(4; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            TableRelation = Attribute.Code WHERE("Table No." = FIELD("Table No."));
        }
        field(5; Description; Text[30])
        {
            CalcFormula = Lookup(Attribute.Description WHERE(Code = FIELD(Code)));
            Caption = 'Attribute Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Description 2"; Text[30])
        {
            CalcFormula = Lookup(Attribute."Description 2" WHERE(Code = FIELD(Code)));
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
        field(20; "Department Name"; Text[50])
        {
            CalcFormula = Lookup("Responsibility Center".Name WHERE(Code = FIELD(Department)));
            Caption = 'Department Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Department Name 2"; Text[50])
        {
            CalcFormula = Lookup("Responsibility Center"."Name 2" WHERE(Code = FIELD(Department)));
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

    fieldgroups
    {
    }

    var
        gTableNo: Integer;
        gReference: Code[20];
        gSubReference: Integer;
}

