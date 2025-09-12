tableextension 50048 HISGeneralPostingSetup extends "General Posting Setup"
{
    fields
    {
        field(50000; HISDirectCostCapacityAccount; Code[20])
        {
            Caption = 'Direct Cost Capacity Account';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unsupported - replaced by CKL Lagerwert +';
            ObsoleteState = Pending;
            ObsoleteTag = '12.09.2025';
        }
        field(50001; "HISOverhead Capacity Account"; Code[20])
        {
            Caption = 'Overhead Capacity Account';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unsupported - replaced by CKL Lagerwert +';
            ObsoleteState = Pending;
            ObsoleteTag = '12.09.2025';
        }
        field(50002; HISRevaluationInvAdjmtAcc; Code[20])
        {
            Caption = 'Revaluation Inv. Adjmt. Acc.';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unsupported - replaced by CKL Lagerwert +';
            ObsoleteState = Pending;
            ObsoleteTag = '12.09.2025';
        }
        field(50003; HISPhysInventoryAdjmtAccount; Code[20])
        {
            Caption = 'Phys. Inventory Adjmt. Account';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unsupported - replaced by CKL Lagerwert +';
            ObsoleteState = Pending;
            ObsoleteTag = '12.09.2025';
        }
    }
}
