table 5056457 "HISAbsent Days Workflow/8"
{
    Caption = 'Absent Days Workflow';
    Description = 'GrADWorkflow8';

    fields
    {
        field(1; "Process No."; Integer)
        {
            Caption = 'Process No.';
            NotBlank = true;
        }
        field(10; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
            TableRelation = "Employee/T"."No.";
        }
        field(20; Name; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Employee No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "From Date"; Date)
        {
            Caption = 'From Date';
        }
        field(40; "To Date"; Date)
        {
            Caption = 'To Date';
        }
        field(100; "TA No. Absent Day 1"; Code[10])
        {
            Caption = 'TA No. Absent Day 1';
            TableRelation = "Time Account/T"."No." WHERE ("Class (Absent Days)" = CONST (Application));
        }
        field(110; "TA Descr. Absent Day 1"; Text[50])
        {
            CalcFormula = Lookup ("Time Account/T".Description WHERE ("No." = FIELD ("TA No. Absent Day 1")));
            Caption = 'TA Descr. Absent Day 1';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "TA No. Absent Day 2"; Code[10])
        {
            Caption = 'TA No. Absent Day 2';
            TableRelation = "Time Account/T"."No." WHERE ("Class (Absent Days)" = CONST (Application));
        }
        field(210; "TA Descr. Absent Day 2"; Text[50])
        {
            CalcFormula = Lookup ("Time Account/T".Description WHERE ("No." = FIELD ("TA No. Absent Day 2")));
            Caption = 'TA Descr. Absent Day 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(500; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(510; "Dimension Value"; Code[20])
        {
            Caption = 'Dimension Value';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Code"),
                                                                      DimensionValue = FIELD ("Dimension Value"));
        }
        field(520; "Dimension Value Description"; Text[250])
        {
            CalcFormula = Lookup ("DimensionValue/TM".DimensionDescription WHERE (DimensionCode = FIELD ("Dimension Code"),
                                                                                 DimensionValue = FIELD ("Dimension Value")));
            Caption = 'Dimension Value Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(600; "Status Workflow"; Option)
        {
            Caption = 'Status Workflow';
            OptionCaption = ' ,Open,Rejected,Approved,Cancelled,Dummy';
            OptionMembers = " ",Open,Rejected,Approved,Cancelled,Dummy;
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
        key(Key1; "Process No.")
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
        GuExpServices: Codeunit "ExportServices (L/BDE/Term)/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        GrEmployee: Record "Employee/T";
        GrEmplFieldLine: Record "Employee Field Line/T";
        GrTimeAcc: Record "Time Account/T";
        GrTimeAcc1: Record "Time Account/T";
        GrTimePlan: Record "Time Planning/T";
        GrATAppl: Record "Absent Time Application/T";
        GiMTLineNo: Integer;
}

