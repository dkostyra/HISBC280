table 5056452 "HISPermission Role Line/T"
{
    Caption = 'Permission Role Line';
    Description = 'GrPermRoleLine';

    fields
    {
        field(1; "Permission Role No."; Code[20])
        {
            Caption = 'Permission Role No.';
            NotBlank = true;
            TableRelation = "Permission Role/T"."Permission Role No.";
        }
        field(2; "Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(100; "Object Type"; Option)
        {
            Caption = 'Object Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query';
            OptionMembers = TableData,"Table",,"Report",,"Codeunit","XMLport",MenuSuite,"Page","Query";
        }
        field(110; "Object ID"; Integer)
        {
            Caption = 'Object ID';
        }
        field(120; "Object Name"; Text[250])
        {
            Caption = 'Object Name';
            Editable = false;
        }
        field(130; "Object Caption"; Text[250])
        {
            Caption = 'Object Caption';
            Editable = false;
        }
        field(140; "Object Grouping"; Code[80])
        {
            Caption = 'Object Grouping';
        }
        field(150; "Object Grouping Proposal"; Code[80])
        {
            Caption = 'Object Grouping Proposal';
            Editable = false;
        }
        field(200; "Permission Type"; Option)
        {
            Caption = 'Permission Type';
            OptionCaption = 'read/write,read,blocked';
            OptionMembers = "read/write",read,blocked;
        }
        field(300; Source; Option)
        {
            Caption = 'Source';
            Editable = false;
            OptionCaption = 'VI+TM,VI,TM,WF';
            OptionMembers = "VI+TM",VI,TM,WF;
        }
        field(310; "Object Grouping Old DEU"; Text[250])
        {
            Caption = 'Object Grouping Old DEU';
            Editable = false;
        }
        field(320; "Object Grouping Old ENU"; Text[250])
        {
            Caption = 'Object Grouping Old ENU';
            Editable = false;
        }
        field(400; "Ignore Access only TV-User"; Boolean)
        {
            Caption = 'Ignore Access only TV-User';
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
        key(Key1; "Permission Role No.", "Line No.")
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

