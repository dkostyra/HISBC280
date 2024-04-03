tableextension 50048 "HISGeneral Posting Setup" extends "General Posting Setup"
{
    fields
    {
        field(50000; HISDirectCostCapacityAccount; Code[20])
        {
            Caption = 'Direct Cost Capacity Account';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                CheckGLAcc(HISDirectCostCapacityAccount);
            end;
        }
        field(50001; "HISOverhead Capacity Account"; Code[20])
        {
            Caption = 'Overhead Capacity Account';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                CheckGLAcc("HISOverhead Capacity Account");
            end;
        }
        field(50002; HISRevaluationInvAdjmtAcc; Code[20])
        {
            Caption = 'Revaluation Inv. Adjmt. Acc.';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                CheckGLAcc(HISRevaluationInvAdjmtAcc);
            end;
        }
        field(50003; HISPhysInventoryAdjmtAccount; Code[20])
        {
            Caption = 'Phys. Inventory Adjmt. Account';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                CheckGLAcc(HISPhysInventoryAdjmtAccount);
            end;
        }
    }
}
