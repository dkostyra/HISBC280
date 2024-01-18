table 5056459 "HISAbsent Days Approval/8"
{
    Caption = 'Absent Days Approval';
    Description = 'GrADApproval8';

    fields
    {
        field(1; "Approver No."; Code[20])
        {
            Caption = 'Approver No.';
            NotBlank = true;
            TableRelation = "Employee/T"."No.";
        }
        field(2; "Process No."; Integer)
        {
            Caption = 'Process No.';
            NotBlank = true;
        }
        field(10; "Approver Name"; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Approver No.")));
            Caption = 'Approver Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Employee No."; Code[20])
        {
            CalcFormula = Lookup ("Absent Days Workflow/8"."Employee No." WHERE ("Process No." = FIELD ("Process No.")));
            Caption = 'Employee No.';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Employee/T"."No.";
        }
        field(110; Name; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Employee No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "From Date"; Date)
        {
            CalcFormula = Lookup ("Absent Days Workflow/8"."From Date" WHERE ("Process No." = FIELD ("Process No.")));
            Caption = 'From Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(210; "To Date"; Date)
        {
            CalcFormula = Lookup ("Absent Days Workflow/8"."To Date" WHERE ("Process No." = FIELD ("Process No.")));
            Caption = 'To Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(300; "TA No. Absent Day 1"; Code[10])
        {
            CalcFormula = Lookup ("Absent Days Workflow/8"."TA No. Absent Day 1" WHERE ("Process No." = FIELD ("Process No.")));
            Caption = 'TA No. Absent Day 1';
            Editable = false;
            FieldClass = FlowField;
        }
        field(310; "TA Descr. Absent Day 1"; Text[50])
        {
            CalcFormula = Lookup ("Time Account/T".Description WHERE ("No." = FIELD ("TA No. Absent Day 1")));
            Caption = 'TA Descr. Absent Day 1';
            Editable = false;
            FieldClass = FlowField;
        }
        field(400; "TA No. Absent Day 2"; Code[10])
        {
            CalcFormula = Lookup ("Absent Days Workflow/8"."TA No. Absent Day 2" WHERE ("Process No." = FIELD ("Process No.")));
            Caption = 'TA No. Absent Day 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(410; "TA Descr. Absent Day 2"; Text[50])
        {
            CalcFormula = Lookup ("Time Account/T".Description WHERE ("No." = FIELD ("TA No. Absent Day 2")));
            Caption = 'TA Descr. Absent Day 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(500; "Dimension Code"; Code[20])
        {
            CalcFormula = Lookup ("Absent Days Workflow/8"."Dimension Code" WHERE ("Process No." = FIELD ("Process No.")));
            Caption = 'Dimension Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(510; "Dimension Value"; Code[20])
        {
            CalcFormula = Lookup ("Absent Days Workflow/8"."Dimension Value" WHERE ("Process No." = FIELD ("Process No.")));
            Caption = 'Dimension Value';
            Editable = false;
            FieldClass = FlowField;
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
            CalcFormula = Lookup ("Absent Days Workflow/8"."Status Workflow" WHERE ("Process No." = FIELD ("Process No.")));
            Caption = 'Status Workflow';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,Open,Rejected,Approved,Cancelled,Dummy';
            OptionMembers = " ",Open,Rejected,Approved,Cancelled,Dummy;
        }
        field(1000; "Escalation Level"; Option)
        {
            CalcFormula = Lookup ("Absent Days Workflow Line/8"."Escalation Level" WHERE ("Process No." = FIELD ("Process No."),
                                                                                         "Approver No." = FIELD ("Approver No.")));
            Caption = 'Escalation Level';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,Level 1,Level 2,Level 3,Level 4,Level 5,Level 6,Level 7,Level 8,Level 9,Level 10';
            OptionMembers = " ","Level 1","Level 2","Level 3","Level 4","Level 5","Level 6","Level 7","Level 8","Level 9","Level 10";
        }
        field(1100; "Type of Approver"; Option)
        {
            CalcFormula = Lookup ("Absent Days Workflow Line/8"."Type of Approver" WHERE ("Process No." = FIELD ("Process No."),
                                                                                         "Approver No." = FIELD ("Approver No.")));
            Caption = 'Type of Approver';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = 'Optional Approver,Mandatory Approver';
            OptionMembers = "Optional Approver","Mandatory Approver";
        }
        field(1110; "Sole Approver"; Boolean)
        {
            CalcFormula = Lookup ("Absent Days Workflow Line/8"."Sole Approver" WHERE ("Process No." = FIELD ("Process No."),
                                                                                      "Approver No." = FIELD ("Approver No.")));
            Caption = 'Sole Approver';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1120; "Substitute-Approver"; Boolean)
        {
            CalcFormula = Lookup ("Absent Days Workflow Line/8"."Substitute-Approver" WHERE ("Process No." = FIELD ("Process No."),
                                                                                            "Approver No." = FIELD ("Approver No.")));
            Caption = 'Substitute-Approver';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1130; "Cancel-Permission"; Boolean)
        {
            CalcFormula = Lookup ("Absent Days Workflow Line/8"."Cancel-Permission" WHERE ("Process No." = FIELD ("Process No."),
                                                                                          "Approver No." = FIELD ("Approver No.")));
            Caption = 'Cancel-Permission';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1200; Approval; Option)
        {
            CalcFormula = Lookup ("Absent Days Workflow Line/8".Approval WHERE ("Process No." = FIELD ("Process No."),
                                                                               "Approver No." = FIELD ("Approver No.")));
            Caption = 'Approval';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,yes,no,later';
            OptionMembers = " ",yes,no,later;
        }
        field(1300; "Date of Approval"; Date)
        {
            CalcFormula = Lookup ("Absent Days Workflow Line/8"."Date of Approval" WHERE ("Process No." = FIELD ("Process No."),
                                                                                         "Approver No." = FIELD ("Approver No.")));
            Caption = 'Date of Approval';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1310; "Time of Approval"; Time)
        {
            CalcFormula = Lookup ("Absent Days Workflow Line/8"."Time of Approval" WHERE ("Process No." = FIELD ("Process No."),
                                                                                         "Approver No." = FIELD ("Approver No.")));
            Caption = 'Time of Approval';
            Editable = false;
            FieldClass = FlowField;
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
        key(Key1; "Approver No.", "Process No.")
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
    var
        LiKey: Integer;
        LcRecType: Code[2];
        LcEmplField: Code[20];
        LcOldInput: Code[20];
        LcOldOrder: Code[20];
        LcOldTask: Code[20];
        LcOldDimension1: Code[20];
        LcOldDimension2: Code[20];
        LcOldDimension3: Code[20];
        LcOldDimension4: Code[20];
        LcNewInput: Code[20];
        LcNewOrder: Code[20];
        LcNewTask: Code[20];
        LcNewDimension1: Code[20];
        LcNewDimension2: Code[20];
        LcNewDimension3: Code[20];
        LcNewDimension4: Code[20];
        LcmAddOn: array[3] of Code[20];
        LnmAddOn: array[2] of Decimal;
        LbFlag: Boolean;
        LbPreProc: Boolean;
        LdDate: Date;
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
        GuTermServices: Codeunit "TerminalServices/T";
        GuProcServices: Codeunit "ProcessingServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        GrEmployee: Record "Employee/T";
        GrTimeAcc: Record "Time Account/T";
        GrEmplFieldLine: Record "Employee Field Line/T";
        GrEmplFieldLine1: Record "Employee Field Line/T";
        GrTimeEntry: Record "Time Entry/T";
        GrATAppl: Record "Absent Time Application/T";
        TgError001: Label 'Reference to Substitute/Superior only possible once';
        TgError002: Label 'The input of the Must/Can-Definition is necessary';
        TgError003: Label 'Must/Can-Definition only possible once';
        GiLineNo: Integer;
        TgError004: Label 'An employee should not be rented multiple in one period - do you want to continue?';
        GbApplicationHasBeenApprovedOrRejected: Boolean;
        TgConstPLAN: Label 'PLAN';
        TgConstTIMECORRECTIONLINE: Label 'TIMECORRECTIONLINE';
        TgConstWORKFLOWLINE: Label 'WORKFLOWLINE';
}

