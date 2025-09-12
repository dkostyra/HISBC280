tableextension 50098 HISInventoryPostingSetup extends "Inventory Posting Setup"
{
    fields
    {
        field(50000; "HISConsumption Account No."; Code[20])
        {
            Caption = 'Consumption Account No.';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unsupported - replaced by CKL Lagerwert +';
            ObsoleteState = Pending;
            ObsoleteTag = '12.09.2025';
        }
        field(50001; HISAccNoChangefSemifinGoods; Code[20])
        {
            Caption = 'Acc. No. Change for Semifin. Goods';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unsupported - replaced by CKL Lagerwert +';
            ObsoleteState = Pending;
            ObsoleteTag = '12.09.2025';
            ;
        }
        field(50002; HISAccNoChangefFinishedGoods; Code[20])
        {
            Caption = 'Acc. No. Change for Finished Goods';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unsupported - replaced by CKL Lagerwert +';
            ObsoleteState = Pending;
            ObsoleteTag = '12.09.2025';
            ;
        }
        field(50003; "HISMfg. Overhead Account No."; Code[20])
        {
            Caption = 'Mfg. Overhead Account No.';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unsupported - replaced by CKL Lagerwert +';
            ObsoleteState = Pending;
            ObsoleteTag = '12.09.2025';
        }
    }
}
