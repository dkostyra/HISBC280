table 5056462 "HISEmployee Workflow Line/8"
{
    Caption = 'Employee Workflow Line';
    Description = 'GrEmplWorkflowLine8';

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
            TableRelation = "Employee/T"."No.";
        }
        field(2; "Workflow No."; Code[20])
        {
            Caption = 'Workflow No.';
            NotBlank = true;
            TableRelation = "Workflow/8"."Workflow No.";
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            NotBlank = true;
            OptionCaption = ' ,Absent Days,Absent Days/Hours,Time Corrections,Missing Times,Overtimes,Modifying File Data,Applications,Confirmation of handing out equipment,Confirmation of participating training courses,Confirmation of receiving official informations,Free assignment of ToDo''s';
            OptionMembers = " ","Absent Days","Absent Days/Hours","Time Corrections","Missing Times",Overtimes,"Modifying File Data",Applications,"Confirmation of handing out equipment","Confirmation of participating training courses","Confirmation of receiving official informations","Free assignment of ToDo's";
        }
        field(4; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(5; "Dimension Value"; Code[20])
        {
            Caption = 'Dimension Value';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Code"),
                                                                      DimensionValue = FIELD ("Dimension Value"));
        }
        field(6; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(100; Name; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Employee No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Dimension Value Description"; Text[250])
        {
            CalcFormula = Lookup ("DimensionValue/TM".DimensionDescription WHERE (DimensionCode = FIELD ("Dimension Code"),
                                                                                 DimensionValue = FIELD ("Dimension Value")));
            Caption = 'Dimension Value Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(120; "Workflow Description"; Text[250])
        {
            CalcFormula = Lookup ("Workflow/8".Description WHERE ("Workflow No." = FIELD ("Workflow No.")));
            Caption = 'Workflow Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(130; "Workflow Description 2"; Text[30])
        {
            CalcFormula = Lookup ("Workflow/8"."Description 2" WHERE ("Workflow No." = FIELD ("Workflow No.")));
            Caption = 'Workflow Description 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "From Date"; Date)
        {
            Caption = 'From Date';
        }
        field(210; "To Date"; Date)
        {
            Caption = 'To Date';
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
        key(Key1; "Employee No.", "Workflow No.", Type, "Dimension Code", "Dimension Value", "Line No.")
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
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
}

