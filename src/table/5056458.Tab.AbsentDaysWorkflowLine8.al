table 5056458 "HISAbsent Days Workflow Line/8"
{
    Caption = 'Absent Days Workflow Line';
    Description = 'GrADWorkflowLine8';

    fields
    {
        field(1; "Process No."; Integer)
        {
            Caption = 'Process No.';
            NotBlank = true;
            TableRelation = "Absent Days Workflow/8"."Process No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(100; "Approver No."; Code[20])
        {
            Caption = 'Approver No.';
            TableRelation = "Employee/T"."No.";
        }
        field(110; "Approver Name"; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Approver No.")));
            Caption = 'Approver Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "Escalation Level"; Option)
        {
            Caption = 'Escalation Level';
            OptionCaption = ' ,Level 1,Level 2,Level 3,Level 4,Level 5,Level 6,Level 7,Level 8,Level 9,Level 10';
            OptionMembers = " ","Level 1","Level 2","Level 3","Level 4","Level 5","Level 6","Level 7","Level 8","Level 9","Level 10";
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
        field(500; Approval; Option)
        {
            Caption = 'Approval';
            OptionCaption = ' ,yes,no,later';
            OptionMembers = " ",yes,no,later;
        }
        field(600; "Date of Approval"; Date)
        {
            Caption = 'Date of Approval';
        }
        field(610; "Time of Approval"; Time)
        {
            Caption = 'Time of Approval';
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
        key(Key1; "Process No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        LcTimeAcc: Code[10];
        LdBegActYear: Date;
        LdEndActYear: Date;
        LnRemVac: Decimal;
        LbFlag: Boolean;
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
        GuStdServices: Codeunit "StandardServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
}

