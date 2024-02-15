tableextension 50048 HIStableextension50048 extends "General Posting Setup"
{
    // #1..23
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-05-12  stw     HOER46-95    Implement Inventory Change Posting (New Fields 50000-50003)
    fields
    {
        field(50000; "HISDirectCostCapacityAccount"; Code[20])
        {
            Caption = 'Direct Cost Capacity Account';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                // START KVS001.stw
                CheckGLAcc("HISDirectCostCapacityAccount");
                // STOP KVS001.stw
            end;
        }
        field(50001; "HISOverhead Capacity Account"; Code[20])
        {
            Caption = 'Overhead Capacity Account';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                // START KVS001.stw
                CheckGLAcc("HISOverhead Capacity Account");
                // STOP KVS001.stw
            end;
        }
        field(50002; "HISRevaluationInvAdjmtAcc"; Code[20])
        {
            Caption = 'Revaluation Inv. Adjmt. Acc.';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                // START KVS001.stw
                CheckGLAcc("HISRevaluationInvAdjmtAcc");
                // STOP KVS001.stw
            end;
        }
        field(50003; "HISPhysInventoryAdjmtAccount"; Code[20])
        {
            Caption = 'Phys. Inventory Adjmt. Account';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                // START KVS001.stw
                CheckGLAcc("HISPhysInventoryAdjmtAccount");
                // STOP KVS001.stw
            end;
        }
    }
}

