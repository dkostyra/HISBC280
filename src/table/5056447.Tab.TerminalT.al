table 5056447 "HISTerminal/T"
{
    Caption = 'Terminal';
    Description = 'GrTerminal';

    fields
    {
        field(1; "No."; Code[10])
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
        field(100; "Group Address (A..Z)"; Code[1])
        {
            Caption = 'Group Address (A..Z)';
        }
        field(105; "Device Address (A..Z)"; Code[1])
        {
            Caption = 'Device Address (A..Z)';
        }
        field(110; "Group No. (1..9)"; Integer)
        {
            Caption = 'Group No. (1..9)';
        }
        field(115; "Device No. (1..9)"; Integer)
        {
            Caption = 'Device No. (1..9)';
        }
        field(120; "Terminal Key"; Text[30])
        {
            Caption = 'Terminal Key';
        }
        field(125; "Group Address (Alphanum.)"; Text[1])
        {
            Caption = 'Group Address (Alphanum.)';
        }
        field(130; "Device Address (Alphanum.)"; Text[1])
        {
            Caption = 'Device Address (Alphanum.)';
        }
        field(135; "File Record Check (Star)"; Boolean)
        {
            Caption = 'File Record Check (Star)';
        }
        field(140; "Bedas 9290"; Boolean)
        {
            Caption = 'Bedas 9290';
        }
        field(145; "Status Access Control"; Text[50])
        {
            Caption = 'Status Access Control';
        }
        field(150; "Rec.Type Access (A0) in Change"; Option)
        {
            Caption = 'Rec.Type Access (A0) in Change';
            OptionCaption = ' ,Coming (B1),Leaving (B2),Coming (B1)/Leaving (B2)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Coming (B1)/Leaving (B2)";
        }
        field(155; "Rec. Type Def."; Option)
        {
            Caption = 'Rec. Type Def.';
            OptionCaption = ' ,Break Begin,Break End';
            OptionMembers = " ","Break Begin","Break End";
        }
        field(160; "Destination File Filesend.Dat"; Option)
        {
            Caption = 'Destination File Filesend.Dat';
            OptionCaption = 'Filesend.Dat1,Filesend.Dat2,Filesend.Dat3';
            OptionMembers = "Filesend.Dat1","Filesend.Dat2","Filesend.Dat3";
        }
        field(300; "Access Clocking End Term-No."; Code[10])
        {
            Caption = 'Access Clocking End Term-No.';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Terminal));
        }
        field(305; "Access protected area"; Boolean)
        {
            Caption = 'Access protected area';
        }
        field(310; "Access (A0) Copy"; Option)
        {
            Caption = 'Access (A0) Copy';
            OptionCaption = ' ,Coming (B1),Leaving (B2)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)";
        }
        field(315; "Access Org-Form"; Option)
        {
            Caption = 'Access Org-Form';
            OptionCaption = 'All,Employee,Department,Division,Activity,Company,Pay Group,Group 1,Group 2,Group 3,Time Object';
            OptionMembers = All,Employee,Department,Division,Activity,Company,"Pay Group","Group 1","Group 2","Group 3","Time Object";
        }
        field(320; "Access Org-Val. from"; Code[20])
        {
            Caption = 'Access Org-Val. from';
            TableRelation = IF ("Access Org-Form" = CONST (Employee)) "Employee/T"."No."
            ELSE
            IF ("Access Org-Form" = CONST (Department)) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department))
            ELSE
            IF ("Access Org-Form" = CONST (Division)) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Division))
            ELSE
            IF ("Access Org-Form" = CONST (Activity)) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Activity))
            ELSE
            IF ("Access Org-Form" = CONST (Company)) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Company))
            ELSE
            IF ("Access Org-Form" = CONST ("Pay Group")) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Pay Group"))
            ELSE
            IF ("Access Org-Form" = CONST ("Group 1")) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Group 1"))
            ELSE
            IF ("Access Org-Form" = CONST ("Group 2")) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Group 2"))
            ELSE
            IF ("Access Org-Form" = CONST ("Group 3")) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Group 3"))
            ELSE
            IF ("Access Org-Form" = CONST ("Time Object")) "Time Object/T"."No.";
            ValidateTableRelation = false;
        }
        field(325; "Access Org-Val. until"; Code[20])
        {
            Caption = 'Access Org-Val. until';
            TableRelation = IF ("Access Org-Form" = CONST (Employee)) "Employee/T"."No."
            ELSE
            IF ("Access Org-Form" = CONST (Department)) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department))
            ELSE
            IF ("Access Org-Form" = CONST (Division)) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Division))
            ELSE
            IF ("Access Org-Form" = CONST (Activity)) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Activity))
            ELSE
            IF ("Access Org-Form" = CONST (Company)) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Company))
            ELSE
            IF ("Access Org-Form" = CONST ("Pay Group")) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Pay Group"))
            ELSE
            IF ("Access Org-Form" = CONST ("Group 1")) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Group 1"))
            ELSE
            IF ("Access Org-Form" = CONST ("Group 2")) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Group 2"))
            ELSE
            IF ("Access Org-Form" = CONST ("Group 3")) "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Group 3"))
            ELSE
            IF ("Access Org-Form" = CONST ("Time Object")) "Time Object/T"."No.";
            ValidateTableRelation = false;
        }
        field(330; "Access Org-Group No."; Code[20])
        {
            Caption = 'Access Org-Group No.';
            TableRelation = "Organization Group/T"."No.";
        }
        field(335; "Access Org-Form NOT"; Boolean)
        {
            Caption = 'Access Org-Form NOT';
        }
        field(340; "Access Coming+Dept. optional"; Code[10])
        {
            Caption = 'Access Coming+Dept. optional';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(345; "Access Leaving optional"; Boolean)
        {
            Caption = 'Access Leaving optional';
        }
        field(350; "Coming (B1)+Department (B4)"; Boolean)
        {
            Caption = 'Coming (B1)+Department (B4)';
        }
        field(355; "TP/Rounding Inactive"; Boolean)
        {
            Caption = 'TP/Rounding Inactive';
        }
        field(360; "Ref. Department (B4)"; Code[10])
        {
            Caption = 'Ref. Department (B4)';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(365; "Ref. Department (Own)"; Boolean)
        {
            Caption = 'Ref. Department (Own)';
        }
        field(500; "P1 Ref. from Department"; Code[10])
        {
            Caption = 'P1 Ref. from Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(505; "Q1 Ref. to Department"; Code[10])
        {
            Caption = 'Q1 Ref. to Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(510; "P2 Ref. from Department"; Code[10])
        {
            Caption = 'P2 Ref. from Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(515; "Q2 Ref. to Department"; Code[10])
        {
            Caption = 'Q2 Ref. to Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(520; "P3 Ref. from Department"; Code[10])
        {
            Caption = 'P3 Ref. from Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(525; "Q3 Ref. to Department"; Code[10])
        {
            Caption = 'Q3 Ref. to Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(530; "P4 Ref. from Department"; Code[10])
        {
            Caption = 'P4 Ref. from Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(535; "Q4 Ref. to Department"; Code[10])
        {
            Caption = 'Q4 Ref. to Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(540; "P5 Ref. from Department"; Code[10])
        {
            Caption = 'P5 Ref. from Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(545; "Q5 Ref. to Department"; Code[10])
        {
            Caption = 'Q5 Ref. to Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(550; "P6 Ref. from Department"; Code[10])
        {
            Caption = 'P6 Ref. from Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(555; "Q6 Ref. to Department"; Code[10])
        {
            Caption = 'Q6 Ref. to Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(560; "P7 Ref. from Department"; Code[10])
        {
            Caption = 'P7 Ref. from Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(565; "Q7 Ref. to Department"; Code[10])
        {
            Caption = 'Q7 Ref. to Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(570; "P8 Ref. from Department"; Code[10])
        {
            Caption = 'P8 Ref. from Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(575; "Q8 Ref. to Department"; Code[10])
        {
            Caption = 'Q8 Ref. to Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(580; "P9 Ref. from Department"; Code[10])
        {
            Caption = 'P9 Ref. from Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(585; "Q9 Ref. to Department"; Code[10])
        {
            Caption = 'Q9 Ref. to Department';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST (Department));
        }
        field(600; "First Break/Coming to Access"; Boolean)
        {
            Caption = 'First Break/Coming to Access';
        }
        field(605; "Last Break/Leaving to Access"; Boolean)
        {
            Caption = 'Last Break/Leaving to Access';
        }
        field(610; "First/Last Break to Access"; Boolean)
        {
            Caption = 'First/Last Break to Access';
        }
        field(615; "Soft-Terminal allocation check"; Boolean)
        {
            Caption = 'Soft-Terminal allocation check';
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
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Terminal No.", Rec."No.");
        if GrEmplFieldLine.Find('-') then begin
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
        TgError001: Label 'This record is still allocated to table %1 with key %2 and thus cannot be deleted.';
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrUserLine2: Record "User Line Vol.2/T";
        GrEmplFieldLine: Record "Employee Field Line/T";
}

