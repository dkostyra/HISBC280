table 5050375 "HISCRK Staff Car Mileage Entry"
{
    Caption = 'TE-Staff Car Mileage Entry';

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            NotBlank = true;
        }
        field(1000; "Account No."; Code[20])
        {
            Caption = 'Account No.';
            NotBlank = true;
        }
        field(1010; "Part Account No."; Integer)
        {
            Caption = 'Part Account No.';
            NotBlank = true;
        }
        field(1020; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(1030; posted; Boolean)
        {
            Caption = 'posted';
        }
        field(1040; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            TableRelation = "CRK Employee";
        }
        field(2000; "Voucher Type"; Code[20])
        {
            Caption = 'Voucher Type';
            TableRelation = "CRK Voucher Type";
        }
        field(2010; "Document Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(4000; "Staff Car"; Code[20])
        {
            Caption = 'Staff Car';
            TableRelation = "CRK Voucher Type" WHERE (Category = CONST ("Staff Car"));
        }
        field(4010; "Drive Type"; Option)
        {
            Caption = 'Drive Type';
            OptionCaption = 'Business,Private,Commuting';
            OptionMembers = Business,Private,Commuting;
        }
        field(4020; "Staff Car Description"; Text[50])
        {
            CalcFormula = Lookup ("CRK Voucher Type".Description WHERE ("No." = FIELD ("Staff Car")));
            Caption = 'Staff Car Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4030; Kilometers; Decimal)
        {
            Caption = 'Kilometers';
        }
        field(4040; "Mileage Departure"; Decimal)
        {
            Caption = 'Mileage Departure';
        }
        field(4050; "Mileage Arrival"; Decimal)
        {
            Caption = 'Mileage Arrival';
        }
        field(6000; "Created At"; DateTime)
        {
            Caption = 'Created At';
            Editable = false;
        }
        field(6010; "Created By"; Code[50])
        {
            Caption = 'Created By';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Staff Car", "Mileage Arrival")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Created At" := CurrentDateTime();
        "Created By" := CopyStr(UserId(), 1, MaxStrLen("Created By"));
    end;

    [Scope('Internal')]
    procedure InsertNewEntryFromPartAccountLine(pPartAccountLine: Record "CRK Part Account Line"; pPosted: Boolean)
    var
        lOtherTableHooks: Codeunit "CRK Other Table Hooks";
    begin
        lOtherTableHooks.NewStaffCarEntryFromPartAccountLine(pPartAccountLine, pPosted);
    end;
}

