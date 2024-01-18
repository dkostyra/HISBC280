table 5056446 "HISEmployee Field/T"
{
    Caption = 'Employee Field';
    Description = 'GrEmplField';

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
        }
        field(2; Description; Text[80])
        {
            Caption = 'Description';
        }
        field(3; "Description 2"; Text[10])
        {
            Caption = 'Description 2';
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
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.", Rec."No.");
        if GrEmplFieldLine.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Ref. E-Field Day Targ.AbsDay/H", Rec."No.");
        if GrTimeAcc.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Ref. Empl-Field Abs/Empl/Targ.", Rec."No.");
        if GrTimeAcc.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."If Empl. Field/Individual (1)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."If Empl. Field/Individual (2)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."If Empl. Field/Individual (3)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."If Empl. Field/Individual (4)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."Empl. Field/Individual (1)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."Empl. Field/Individual (2)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."Empl. Field/Individual (3)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."Empl. Field/Individual (4)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."Then Empl.Field/Individual (5)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrCASE.Reset;
        GrCASE.SetRange(GrCASE."Then Empl.Field/Individual (6)", Rec."No.");
        if GrCASE.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
        end;
        GrAlgorithm.Reset;
        GrAlgorithm.SetRange(GrAlgorithm."Empl. Field/Individual", Rec."No.");
        if GrAlgorithm.Find('-') then begin
            Error(TgError001, GrEmplFieldLine.TableCaption, GrEmplFieldLine."Employee No.");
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
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrUserLine2: Record "User Line Vol.2/T";
        GrEmployee: Record "Employee/T";
        GrEmplFieldLine: Record "Employee Field Line/T";
        TgError001: Label 'This record is still allocated to table %1 with key %2 and thus cannot be deleted.';
        GrTimeAcc: Record "Time Account/T";
        GrCASE: Record "CASE/T";
        GrAlgorithm: Record "Algorithm/T";
        GrAccessGroupLineOF: Record "Access Group Line Org-Form/T";
}

