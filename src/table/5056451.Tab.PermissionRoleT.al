table 5056451 "HISPermission Role/T"
{
    Caption = 'Permission Role';
    Description = 'GrPermRole';

    fields
    {
        field(1; "Permission Role No."; Code[20])
        {
            Caption = 'Permission Role No.';
            NotBlank = true;
        }
        field(5000; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(5010; Description2; Text[30])
        {
            Caption = 'Description2';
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
        key(Key1; "Permission Role No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        GrUserLine.Reset;
        GrUserLine.SetRange(GrUserLine."Transfer from Permission Role", "Permission Role No.");
        if GrUserLine.Find('-') then
            Error(TgError001, GrUserLine.TableCaption, GrUserLine."User No.", GrUserLine."Line No.");

        GrPermRoleLine.Reset;
        GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", Rec."Permission Role No.");
        if GrPermRoleLine.Find('-') then begin
            GrPermRoleLine.DeleteAll;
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
        GrUserLine: Record "User Line Vol.1/T";
        GrUserLineTM: Record "UserLine/TM";
        GrPermRoleLine: Record "Permission Role Line/T";
        GrEmplAppl: Record "EmployeeApplication/TM";
}

