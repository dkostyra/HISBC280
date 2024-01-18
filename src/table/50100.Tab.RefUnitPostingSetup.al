table 50100 "HISRef. Unit Posting Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-10  stw     1015         Created

    Caption = 'Ref. Unit Posting Setup';
    DataCaptionFields = "Reference Unit Code";
    DrillDownPageID = "Ref. Unit Posting Setup";
    LookupPageID = "Ref. Unit Posting Setup";

    fields
    {
        field(1; "Reference Unit Code"; Code[10])
        {
            Caption = 'Reference Unit Code';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "Reference Unit";
        }
        field(2; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(3; "Resource Group No."; Code[20])
        {
            Caption = 'Resource Group No.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "Resource Group";
        }
        field(4; "Resp. Center identical"; Boolean)
        {
            Caption = 'Responsibilty Center identical';
            DataClassification = CustomerContent;
        }
        field(5; "Admin. Project Code"; Boolean)
        {
            Caption = 'Administration Project Code';
            DataClassification = CustomerContent;
        }
        field(6; "Proj. Acc. Direct Cost"; Code[20])
        {
            Caption = 'Proj. Acc. Direct Cost';
            DataClassification = CustomerContent;
            TableRelation = "Project Account";
        }
        field(7; "Proj. Acc. Overhead Cost"; Code[20])
        {
            Caption = 'Proj. Acc. Overhead Cost';
            DataClassification = CustomerContent;
            TableRelation = "Project Account";
        }
        field(8; "Car Share"; Decimal)
        {
            BlankZero = true;
            Caption = 'Car Share';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(9; "Proj. Acc. Car Share"; Code[20])
        {
            Caption = 'Proj. Acc. Car Share';
            DataClassification = CustomerContent;
            TableRelation = "Project Account";
        }
        field(10; "Cost Type Direct Cost"; Option)
        {
            Caption = 'Cost Type Direct Cost';
            DataClassification = CustomerContent;
            InitValue = Variable;
            OptionCaption = 'Fix,Variable,Mixed %';
            OptionMembers = Fix,Variable,"Mixed %";

            trigger OnValidate()
            begin
                if "Cost Type Direct Cost" <> "Cost Type Direct Cost"::"Mixed %" then
                    "Fix % Direct Cost" := 0;
            end;
        }
        field(11; "Fix % Direct Cost"; Integer)
        {
            Caption = 'Fix % Direct Cost';
            DataClassification = CustomerContent;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                if "Cost Type Direct Cost" <> "Cost Type Direct Cost"::"Mixed %" then begin
                    Message(Msg_NoInputNec);
                    "Fix % Direct Cost" := 0;
                end;
            end;
        }
        field(12; "Cost Type Overhead Cost"; Option)
        {
            Caption = 'Cost Type Overhead Cost';
            DataClassification = CustomerContent;
            OptionCaption = 'Fix,Variable,Mixed %';
            OptionMembers = Fix,Variable,"Mixed %";

            trigger OnValidate()
            begin
                if "Cost Type Overhead Cost" <> "Cost Type Overhead Cost"::"Mixed %" then
                    "Fix % Overhead Cost" := 0;
            end;
        }
        field(13; "Fix % Overhead Cost"; Integer)
        {
            Caption = 'Fix % Overhead Cost';
            DataClassification = CustomerContent;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                if "Cost Type Overhead Cost" <> "Cost Type Overhead Cost"::"Mixed %" then begin
                    Message(Msg_NoInputNec);
                    "Fix % Overhead Cost" := 0;
                end;
            end;
        }
        field(14; "Cost Type Car Share"; Option)
        {
            Caption = 'Cost Type Car Share';
            DataClassification = CustomerContent;
            OptionCaption = 'Fix,Variable,Mixed %';
            OptionMembers = Fix,Variable,"Mixed %";

            trigger OnValidate()
            begin
                if "Cost Type Car Share" <> "Cost Type Car Share"::"Mixed %" then
                    "Fix % Car Share" := 0;
            end;
        }
        field(15; "Fix % Car Share"; Integer)
        {
            Caption = 'Fix % Car Share';
            DataClassification = CustomerContent;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                if "Cost Type Car Share" <> "Cost Type Car Share"::"Mixed %" then begin
                    Message(Msg_NoInputNec);
                    "Fix % Car Share" := 0;
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Reference Unit Code", "Starting Date", "Resource Group No.", "Resp. Center identical", "Admin. Project Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Msg_NoInputNec: Label 'This input is not necessary.';

    [Scope('Internal')]
    procedure GetRefUnitPostingSetup(RefUnitCode: Code[10]; StartingDate: Date; ResGr: Code[20]; Dim1Code: Code[20]; Dim2Code: Code[20]; var RefUnitPostingSetup: Record "Ref. Unit Posting Setup"): Boolean
    var
        GLSetup: Record "General Ledger Setup";
        ProjAccSetup: Record "Project Account Setup";
        DimValue: Record "Dimension Value";
        RespCenterDim1: Record "Cost Acc. Default Dimension";
        RespCenterDim2: Record "Cost Acc. Default Dimension";
    begin
        GLSetup.Get;
        ProjAccSetup.Get;
        ProjAccSetup.TestField("Dim. Code Responsibility Cent.");

        with RefUnitPostingSetup do begin
            SetRange("Reference Unit Code", RefUnitCode);
            SetFilter("Starting Date", '<=%1', StartingDate);
            SetRange("Resource Group No.", ResGr);

            SetRange("Resp. Center identical", false);
            if RespCenterDim1.Get(GLSetup."Global Dimension 1 Code", Dim1Code, ProjAccSetup."Dim. Code Responsibility Cent.") then begin
                if RespCenterDim2.Get(GLSetup."Global Dimension 2 Code", Dim2Code, ProjAccSetup."Dim. Code Responsibility Cent.") then begin
                    if RespCenterDim1."Dimension Value Code" = RespCenterDim2."Dimension Value Code" then
                        SetRange("Resp. Center identical", true);
                end;
            end;

            SetRange("Admin. Project Code", false);
            if DimValue.Get(GLSetup."Global Dimension 2 Code", Dim2Code) then begin
                if DimValue."Admin. Project Code" then
                    SetRange("Admin. Project Code", true);
            end;

            if RefUnitPostingSetup.FindLast then
                exit(true);
        end;
        exit(false);

    end;
}

