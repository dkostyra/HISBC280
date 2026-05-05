// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-04-02  AnMa    200183583    Feld "Refernce Unit Code" au 20 verlängert

table 50100 HISRefUnitPostingSetup
{
    Caption = 'Ref. Unit Posting Setup';
    DataCaptionFields = "Reference Unit Code";
    DataClassification = CustomerContent;
    DrillDownPageId = HISRefUnitPostingSetup;
    LookupPageId = HISRefUnitPostingSetup;

    fields
    {
        field(1; "Reference Unit Code"; Code[20]) //HIS Ticket#200183583
        {
            Caption = 'Reference Unit Code';
            NotBlank = true;
            TableRelation = KVSPSAResGroupUnitOfMeasure.Code;
        }
        field(2; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            NotBlank = true;
        }
        field(3; "Resource Group No."; Code[20])
        {
            Caption = 'Resource Group No.';
            NotBlank = true;
            TableRelation = "Resource Group";
            trigger OnValidate()
            var
                KVSPSAResGroupUnitOfMeasure: Record KVSPSAResGroupUnitOfMeasure;
            begin
                KVSPSAResGroupUnitOfMeasure.SetRange("Resource Group No.", Rec."Resource Group No.");
                if KVSPSAResGroupUnitOfMeasure.FindFirst() then
                    Rec."Reference Unit Code" := KVSPSAResGroupUnitOfMeasure.Code;
            end;
        }
        field(4; "Resp. Center identical"; Boolean)
        {
            Caption = 'Responsibilty Center identical';
        }
        field(5; "Admin. Project Code"; Boolean)
        {
            Caption = 'Administration Project Code';
        }
        field(6; "Proj. Acc. Direct Cost"; Code[20])
        {
            Caption = 'Proj. Acc. Direct Cost';
            TableRelation = "Project Acc. Ledger Entry COA";
            //"KVSPSAJob Account";
        }
        field(7; "Proj. Acc. Overhead Cost"; Code[20])
        {
            Caption = 'Proj. Acc. Overhead Cost';
            TableRelation = "Project Acc. Ledger Entry COA";
        }
        field(8; "Car Share"; Decimal)
        {
            BlankZero = true;
            Caption = 'Car Share';
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(9; "Proj. Acc. Car Share"; Code[20])
        {
            Caption = 'Proj. Acc. Car Share';
            TableRelation = "Project Acc. Ledger Entry COA";
        }
        field(10; "Cost Type Direct Cost"; enum HISCostDistributionMethod)
        {
            Caption = 'Cost Type Direct Cost';
            InitValue = Variable;

            trigger OnValidate()
            begin
                if Rec."Cost Type Direct Cost" <> Enum::HISCostDistributionMethod::"Mixed" then
                    Rec."Fix % Direct Cost" := 0;
            end;
        }
        field(11; "Fix % Direct Cost"; Integer)
        {
            Caption = 'Fix % Direct Cost';
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                if Rec."Cost Type Direct Cost" <> enum::HISCostDistributionMethod::"Mixed" then begin
                    Message(Msg_NoInputNec);
                    REc."Fix % Direct Cost" := 0;
                end;
            end;
        }
        field(12; "Cost Type Overhead Cost"; enum HISCostDistributionMethod)
        {
            Caption = 'Cost Type Overhead Cost';
            trigger OnValidate()
            begin
                if Rec."Cost Type Overhead Cost" <> enum::HISCostDistributionMethod::"Mixed" then
                    Rec."Fix % Overhead Cost" := 0;
            end;
        }
        field(13; "Fix % Overhead Cost"; Integer)
        {
            Caption = 'Fix % Overhead Cost';
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                if REc."Cost Type Overhead Cost" <> Enum::HISCostDistributionMethod::Mixed then begin
                    Message(Msg_NoInputNec);
                    Rec."Fix % Overhead Cost" := 0;
                end;
            end;
        }
        field(14; "Cost Type Car Share"; enum HISCostDistributionMethod)
        {
            Caption = 'Cost Type Car Share';

            trigger OnValidate()
            begin
                if Rec."Cost Type Car Share" <> Enum::HISCostDistributionMethod::Mixed then
                    Rec."Fix % Car Share" := 0;
            end;
        }
        field(15; "Fix % Car Share"; Integer)
        {
            Caption = 'Fix % Car Share';
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                if Rec."Cost Type Car Share" <> Enum::HISCostDistributionMethod::Mixed then begin
                    Message(Msg_NoInputNec);
                    Rec."Fix % Car Share" := 0;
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

    var
        Msg_NoInputNec: Label 'This input is not necessary.';

    internal procedure GetRefUnitPostingSetup(RefUnitCode: Code[10]; StartingDate: Date; ResGr: Code[20]; Dim1Code: Code[20]; Dim2Code: Code[20]; var RefUnitPostingSetup: Record HISRefUnitPostingSetup): Boolean
    var
        RespCenterDim1, RespCenterDim2 : Record "Cost Acc. Default Dim. COA";
        DimValue: Record "Dimension Value";
        GLSetup: Record "General Ledger Setup";
        ProjAccSetup: Record "Project Account Setup COA";
    begin
        GLSetup.Get();
        ProjAccSetup.Get();
        ProjAccSetup.TestField(HISDimCodeResponsibilityCent);

        RefUnitPostingSetup.SetRange(RefUnitPostingSetup."Reference Unit Code", RefUnitCode);
        RefUnitPostingSetup.SetFilter(RefUnitPostingSetup."Starting Date", '<=%1', StartingDate);
        RefUnitPostingSetup.SetRange(RefUnitPostingSetup."Resource Group No.", ResGr);

        RefUnitPostingSetup.SetRange(RefUnitPostingSetup."Resp. Center identical", false);
        if RespCenterDim1.Get(GLSetup."Global Dimension 1 Code", Dim1Code, ProjAccSetup.HISDimCodeResponsibilityCent) then
            if RespCenterDim2.Get(GLSetup."Global Dimension 2 Code", Dim2Code, ProjAccSetup.HISDimCodeResponsibilityCent) then
                if RespCenterDim1."Dimension Value Code" = RespCenterDim2."Dimension Value Code" then
                    RefUnitPostingSetup.SetRange(RefUnitPostingSetup."Resp. Center identical", true);

        RefUnitPostingSetup.SetRange(RefUnitPostingSetup."Admin. Project Code", false);
        if DimValue.Get(GLSetup."Global Dimension 2 Code", Dim2Code) then
            if DimValue."HISAdmin. Project Code" then
                RefUnitPostingSetup.SetRange(RefUnitPostingSetup."Admin. Project Code", true);

        if RefUnitPostingSetup.FindLast() then
            exit(true);
        exit(false);
    end;
}
