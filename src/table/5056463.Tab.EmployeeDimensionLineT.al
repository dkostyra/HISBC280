table 5056463 "HISEmployee Dimension Line/T"
{
    Caption = 'Employee Dimension Line';
    Description = 'GrEmplDimLine';

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
            TableRelation = "Employee/T"."No.";
        }
        field(2; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(3; "Dimension Value"; Code[20])
        {
            Caption = 'Dimension Value';
            NotBlank = true;
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Code"),
                                                                      DimensionValue = FIELD ("Dimension Value"));
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(100; Name; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Employee No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Dimension Value Description"; Text[250])
        {
            CalcFormula = Lookup ("DimensionValue/TM".DimensionDescription WHERE (DimensionCode = FIELD ("Dimension Code"),
                                                                                 DimensionValue = FIELD ("Dimension Value")));
            Caption = 'Dimension Value Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "From Date"; Date)
        {
            Caption = 'From Date';
        }
        field(210; "To Date"; Date)
        {
            Caption = 'To Date';
        }
        field(9990; RecordDateModify; Date)
        {
            Caption = 'RecordDateModify';
            Editable = false;
        }
        field(9991; RecordTimeModify; Time)
        {
            Caption = 'RecordTimeModify';
            Editable = false;
        }
        field(9992; RecordUserNoModify; Code[50])
        {
            Caption = 'RecordUserNoModify';
            Editable = false;
            TableRelation = "User Setup"."User ID";
            ValidateTableRelation = false;
        }
    }

    keys
    {
        key(Key1; "Employee No.", "Dimension Code", "Dimension Value", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        Rec.RecordDateModify := Today;
        Rec.RecordTimeModify := Time;
        Rec.RecordUserNoModify := UpperCase(UserId);
    end;

    trigger OnModify()
    var
        LiKey: Integer;
        LcRecType: Code[2];
        LcEmplField: Code[20];
        LcOldInput: Code[20];
        LcOldOrder: Code[20];
        LcOldTask: Code[20];
        LcOldDimension1: Code[20];
        LcOldDimension2: Code[20];
        LcOldDimension3: Code[20];
        LcOldDimension4: Code[20];
        LcNewInput: Code[20];
        LcNewOrder: Code[20];
        LcNewTask: Code[20];
        LcNewDimension1: Code[20];
        LcNewDimension2: Code[20];
        LcNewDimension3: Code[20];
        LcNewDimension4: Code[20];
        LcmAddOn: array[3] of Code[20];
        LnmAddOn: array[2] of Decimal;
        LbFlag: Boolean;
        LbPreProc: Boolean;
        LdDate: Date;
    begin
        Rec.RecordDateModify := Today;
        Rec.RecordTimeModify := Time;
        Rec.RecordUserNoModify := UpperCase(UserId);
    end;

    trigger OnRename()
    begin
        Rec.RecordDateModify := Today;
        Rec.RecordTimeModify := Time;
        Rec.RecordUserNoModify := UpperCase(UserId);
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
}

