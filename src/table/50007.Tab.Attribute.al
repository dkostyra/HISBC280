table 50007 HISAttribute
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS027  2019-11-12  DAKO    100046691/947 New.

    Caption = 'Attribute';
    DrillDownPageID = Attributes;
    LookupPageID = Attributes;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; "Table No."; Integer)
        {
            Caption = 'Table No.';
        }
        field(10; "Description 2"; Text[30])
        {
            Caption = 'Description 2';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        Evaluate("Table No.", GetFilter("Table No."));
    end;
}

