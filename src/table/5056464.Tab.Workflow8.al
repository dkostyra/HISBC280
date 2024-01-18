table 5056464 "HISWorkflow/8"
{
    Caption = 'Workflow';
    Description = 'GrWorkflow8';

    fields
    {
        field(1; "Workflow No."; Code[20])
        {
            Caption = 'Workflow No.';
            NotBlank = true;
        }
        field(2; Type; Option)
        {
            Caption = 'Type';
            NotBlank = true;
            OptionCaption = ' ,Absent Days,Absent Days/Hours,Time Corrections,Missing Times,Overtimes,Modifying File Data,Applications,Confirmation of handing out equipment,Confirmation of participating training courses,Confirmation of receiving official informations,Free assignment of ToDo''s';
            OptionMembers = " ","Absent Days","Absent Days/Hours","Time Corrections","Missing Times",Overtimes,"Modifying File Data",Applications,"Confirmation of handing out equipment","Confirmation of participating training courses","Confirmation of receiving official informations","Free assignment of ToDo's";
        }
        field(3; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(4; "Dimension Value"; Code[20])
        {
            Caption = 'Dimension Value';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Code"),
                                                                      DimensionValue = FIELD ("Dimension Value"));
        }
        field(100; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(110; "Description 2"; Text[30])
        {
            Caption = 'Description 2';
        }
        field(200; "Dimension Value Description"; Text[250])
        {
            CalcFormula = Lookup ("DimensionValue/TM".DimensionDescription WHERE (DimensionCode = FIELD ("Dimension Code"),
                                                                                 DimensionValue = FIELD ("Dimension Value")));
            Caption = 'Dimension Value Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(300; "Level-Messaging"; Option)
        {
            Caption = 'Level-Messaging';
            OptionCaption = ' ,Cascading,All';
            OptionMembers = " ",Cascading,All;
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
        key(Key1; "Workflow No.", Type, "Dimension Code", "Dimension Value")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        GrEmplWorkflowLine8.Reset;
        GrEmplWorkflowLine8.SetRange(GrEmplWorkflowLine8."Workflow No.", Rec."Workflow No.");
        if GrEmplWorkflowLine8.Find('-') then begin
            Error(TgError001, GrEmplWorkflowLine8.TableCaption, GrEmplWorkflowLine8."Employee No.", GrEmplWorkflowLine8."Line No.");
        end;

        GrWorkflowLine8.Reset;
        GrWorkflowLine8.SetRange(GrWorkflowLine8."Workflow No.", Rec."Workflow No.");
        if GrWorkflowLine8.Find('-') then begin
            GrWorkflowLine8.DeleteAll;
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
        GrWorkflowLine8: Record "Workflow Line/8";
        TgError001: Label 'This record is still allocated to table %1 with the keys %2 and %3 and thus cannot be deleted.';
        GrEmplWorkflowLine8: Record "Employee Workflow Line/8";
}

