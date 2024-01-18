table 5056467 "HISEmployee Group Line/8"
{
    Caption = 'Employee Group Line';
    Description = 'GrEmplGroupLine8';

    fields
    {
        field(1; "Employee Group No."; Code[20])
        {
            Caption = 'Employee Group No.';
            NotBlank = true;
            TableRelation = "Employee Group/8"."Employee Group No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(100; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            TableRelation = "Employee/T"."No.";
        }
        field(110; "Employee Name"; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Employee No.")));
            Caption = 'Employee Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(300; "Type of Approver"; Option)
        {
            Caption = 'Type of Approver';
            OptionCaption = 'Optional Approver,Mandatory Approver';
            OptionMembers = "Optional Approver","Mandatory Approver";
        }
        field(310; "Sole Approver"; Boolean)
        {
            Caption = 'Sole Approver';
        }
        field(320; "Substitute-Approver"; Boolean)
        {
            Caption = 'Substitute-Approver';
        }
        field(330; "Cancel-Permission"; Boolean)
        {
            Caption = 'Cancel-Permission';
        }
        field(500; "Timeout Management active"; Boolean)
        {
            Caption = 'Timeout Management active';
        }
        field(510; "Timeout Number Working Days"; Integer)
        {
            Caption = 'Timeout Number Working Days';
        }
        field(520; "Timeout Number Calender Days"; Integer)
        {
            Caption = 'Timeout Number Calender Days';
        }
        field(530; "Timeout Time Ending Time"; Time)
        {
            Caption = 'Timeout Time Ending Time';
        }
        field(540; "Timeout Result"; Option)
        {
            Caption = 'Timeout Result';
            OptionCaption = ' ,Approval,Rejection,Neutral,Substitute';
            OptionMembers = " ",Approval,Rejection,Neutral,Substitute;
        }
        field(600; "Substitute-Employee No."; Code[20])
        {
            Caption = 'Substitute-Employee No.';
            TableRelation = "Employee/T"."No.";
        }
        field(610; "Substitute-Employee Name"; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Substitute-Employee No.")));
            Caption = 'Substitute-Employee Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(650; "Substitute-Empl.Group No"; Code[20])
        {
            Caption = 'Substitute-Empl.Group No';
        }
        field(660; "Substitute-Empl.Group Descr"; Text[250])
        {
            CalcFormula = Lookup ("Employee Group/8".Description WHERE ("Employee Group No." = FIELD ("Substitute-Empl.Group No")));
            Caption = 'Substitute-Empl.Group Descr';
            Editable = false;
            FieldClass = FlowField;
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
        key(Key1; "Employee Group No.", "Line No.")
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
        GrUserLineTM: Record "UserLine/TM";
        TgError999: Label 'Modifying not allowed for this user';
}

