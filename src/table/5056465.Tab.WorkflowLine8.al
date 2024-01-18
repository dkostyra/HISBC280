table 5056465 "HISWorkflow Line/8"
{
    Caption = 'Workflow Line';
    Description = 'GrWorkflowLine8';

    fields
    {
        field(1; "Workflow No."; Code[20])
        {
            Caption = 'Workflow No.';
            NotBlank = true;
            TableRelation = "Workflow/8"."Workflow No.";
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
        field(5; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(100; "Approval Level No."; Code[20])
        {
            Caption = 'Approval Level No.';
            TableRelation = "Approval Level/8"."Approval Level No.";
        }
        field(110; "Approval Level Description"; Text[250])
        {
            CalcFormula = Lookup ("Approval Level/8".Description WHERE ("Approval Level No." = FIELD ("Approval Level No.")));
            Caption = 'Approval Level Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "Escalation Level"; Option)
        {
            CalcFormula = Lookup ("Approval Level/8"."Escalation Level" WHERE ("Approval Level No." = FIELD ("Approval Level No.")));
            Caption = 'Escalation Level';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,Level 1,Level 2,Level 3,Level 4,Level 5,Level 6,Level 7,Level 8,Level 9,Level 10';
            OptionMembers = " ","Level 1","Level 2","Level 3","Level 4","Level 5","Level 6","Level 7","Level 8","Level 9","Level 10";
        }
        field(300; "Employee Group No"; Code[20])
        {
            CalcFormula = Lookup ("Approval Level/8"."Employee Group No" WHERE ("Approval Level No." = FIELD ("Approval Level No.")));
            Caption = 'Employee Group No';
            Editable = false;
            FieldClass = FlowField;
        }
        field(310; "Employee Group Descr"; Text[250])
        {
            CalcFormula = Lookup ("Employee Group/8".Description WHERE ("Employee Group No." = FIELD ("Employee Group No")));
            Caption = 'Employee Group Descr';
            Editable = false;
            FieldClass = FlowField;
        }
        field(400; "Level Passed No. Optional"; Integer)
        {
            BlankZero = true;
            CalcFormula = Lookup ("Approval Level/8"."Level Passed No. Optional" WHERE ("Approval Level No." = FIELD ("Approval Level No.")));
            Caption = 'Level Passed No. Optional';
            Editable = false;
            FieldClass = FlowField;
        }
        field(410; "Level Passed No. Mandantory"; Integer)
        {
            BlankZero = true;
            CalcFormula = Lookup ("Approval Level/8"."Level Passed No. Mandantory" WHERE ("Approval Level No." = FIELD ("Approval Level No.")));
            Caption = 'Level Passed No. Mandantory';
            Editable = false;
            FieldClass = FlowField;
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
        key(Key1; "Workflow No.", Type, "Dimension Code", "Dimension Value", "Line No.")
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
}

