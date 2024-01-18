table 5056445 "HISUser Line Vol.2/T"
{
    Caption = 'User Line Vol.2 ';
    DataCaptionFields = "User No.";
    Description = 'GrUserLine2';
    DrillDownPageID = "User List Vol.1/T";
    LookupPageID = "User List Vol.1/T";

    fields
    {
        field(1; "User No."; Code[50])
        {
            Caption = 'User No.';
            NotBlank = true;
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(2000; "TP/Variable Pos. Active (1-57)"; Boolean)
        {
            Caption = 'TP/Variable Pos. Active (1-57)';
        }
        field(2100; "TP/Output FDC-Entries Inactive"; Boolean)
        {
            Caption = 'TP/Output FDC-Entries Inactive';
        }
        field(2110; "TP/Coming Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Coming Orig. VarPos';
        }
        field(2111; "TP/Coming Act. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Coming Act. VarPos';
        }
        field(2112; "TP/Coming Targ. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Coming Targ. VarPos';
        }
        field(2115; "TP/Leaving Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Leaving Orig. VarPos';
        }
        field(2116; "TP/Leaving Act. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Leaving Act. VarPos';
        }
        field(2117; "TP/Leaving Targ. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Leaving Targ. VarPos';
        }
        field(2120; "TP/Errand Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Errand Orig. VarPos';
        }
        field(2125; "TP/Department Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Department Orig. VarPos';
        }
        field(2130; "TP/Break Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Break Orig. VarPos';
        }
        field(2131; "TP/Break Act. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Break Act. VarPos';
        }
        field(2135; "TP/Access Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Access Orig. VarPos';
        }
        field(2140; "TP/Info Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Info Orig. VarPos';
        }
        field(2150; "TP/Order Beg.Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order Beg.Orig. VarPos';
        }
        field(2170; "TP/Order Beg. Orig. PAR VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order Beg. Orig. PAR VarPos';
        }
        field(2180; "TP/Order End Orig. PAR VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order End Orig. PAR VarPos';
        }
        field(2190; "TP/Order Beg. Orig. COL VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order Beg. Orig. COL VarPos';
        }
        field(2200; "TP/Order End Orig. COL VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order End Orig. COL VarPos';
        }
        field(2210; "TP/Quantity Header VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Quantity Header VarPos';
        }
        field(2220; "TP/Quantity AddInfo VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Quantity AddInfo VarPos';
        }
        field(2230; "TP/Split Dept Parallel VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Split Dept Parallel VarPos';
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
        key(Key1; "User No.", "Line No.")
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
        GrUserLine2: Record "User Line Vol.2/T";
}

