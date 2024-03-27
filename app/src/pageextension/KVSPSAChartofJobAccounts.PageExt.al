pageextension 50184 HISKVSPSAChartOfJobAccounts extends "KVSPSAChart of Job Accounts"
{
    layout
    {
        addafter(CommitmentLCY)
        {
            field(HISAmtRcdNotInvLCY; Rec."HISAmt. Rcd. Not Inv. (LCY)")
            {
                ApplicationArea = All;
            }
        }
    }
}

