table 5056466 "HISEmployee Group/8"
{
    Caption = 'Employee Group';
    Description = 'GrEmplGroup8';

    fields
    {
        field(1; "Employee Group No."; Code[20])
        {
            Caption = 'Employee Group No.';
            NotBlank = true;
        }
        field(100; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(110; "Description 2"; Text[30])
        {
            Caption = 'Description2';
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
            TableRelation = "User Setup"."User ID";
            ValidateTableRelation = false;
        }
    }

    keys
    {
        key(Key1; "Employee Group No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        GrWorkflowLine8.Reset;
        GrWorkflowLine8.SetRange(GrWorkflowLine8."Employee Group No", Rec."Employee Group No.");
        if GrWorkflowLine8.Find('-') then begin
            Error(TgError001, GrWorkflowLine8.TableCaption, GrWorkflowLine8."Workflow No.", GrWorkflowLine8."Line No.");
        end;

        GrApprLevel8.Reset;
        GrApprLevel8.SetRange(GrApprLevel8."Employee Group No", Rec."Employee Group No.");
        if GrApprLevel8.Find('-') then begin
            Error(TgError001, GrApprLevel8.TableCaption, GrApprLevel8."Approval Level No.", GrApprLevel8."Employee Group No");
        end;

        GrEmplGroupLine8.Reset;
        GrEmplGroupLine8.SetRange(GrEmplGroupLine8."Employee Group No.", Rec."Employee Group No.");
        if GrEmplGroupLine8.Find('-') then begin
            GrEmplGroupLine8.DeleteAll;
        end;
    end;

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
        TgError001: Label 'This record is still allocated to table %1 with the keys %2 and %3 and thus cannot be deleted.';
        GrEmplGroupLine8: Record "Employee Group Line/8";
        GrWorkflowLine8: Record "Workflow Line/8";
        GrApprLevel8: Record "Approval Level/8";
}

