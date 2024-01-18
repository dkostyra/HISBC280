table 5056461 "HISApproval Level/8"
{
    Caption = 'Approval Level';
    Description = 'GrApprLevel8';

    fields
    {
        field(1; "Approval Level No."; Code[20])
        {
            Caption = 'Approval Level No.';
            NotBlank = true;
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(3; "Description 2"; Text[30])
        {
            Caption = 'Description 2';
        }
        field(100; "Escalation Level"; Option)
        {
            Caption = 'Escalation Level';
            OptionCaption = ' ,Level 1,Level 2,Level 3,Level 4,Level 5,Level 6,Level 7,Level 8,Level 9,Level 10';
            OptionMembers = " ","Level 1","Level 2","Level 3","Level 4","Level 5","Level 6","Level 7","Level 8","Level 9","Level 10";
        }
        field(200; "Employee Group No"; Code[20])
        {
            Caption = 'Employee Group No';
            TableRelation = "Employee Group/8"."Employee Group No.";
        }
        field(210; "Employee Group Descr"; Text[250])
        {
            CalcFormula = Lookup ("Employee Group/8".Description WHERE ("Employee Group No." = FIELD ("Employee Group No")));
            Caption = 'Employee Group Descr';
            Editable = false;
            FieldClass = FlowField;
        }
        field(300; "Level Passed No. Optional"; Integer)
        {
            BlankZero = true;
            Caption = 'Level Passed No. Optional';
        }
        field(310; "Level Passed No. Mandantory"; Integer)
        {
            BlankZero = true;
            Caption = 'Level Passed No. Mandantory';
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
            OptionCaption = ' ,Approval,Rejection,Neutral';
            OptionMembers = " ",Approval,Rejection,Neutral;
        }
        field(900; "Escalation Method"; Option)
        {
            Caption = 'Escalation Method';
            OptionCaption = ' ,All approvers at once,All approvers per workflow at once,All approvers per level at once,All approvers per level in queue of employee group';
            OptionMembers = " ","All approvers at once","All approvers per workflow at once","All approvers per level at once","All approvers per level in queue of employee group";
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
            TableRelation = "User Line Vol.1/T"."User No.";
        }
    }

    keys
    {
        key(Key1; "Approval Level No.")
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
        TgError001: Label 'This record is still allocated to table %1 with key %2 and thus cannot be deleted.';
}

