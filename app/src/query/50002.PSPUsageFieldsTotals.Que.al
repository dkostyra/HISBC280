query 50002 HISPSPUsageFieldsTotals
{
    Caption = 'WBS Usage Field Totals for HIS';
    Description = 'Copy from Query 5025851, extended with HIS Fields';

    elements
    {
        dataitem(PSA_Job_PSP_Line; KVSPSAJobPSPLine)
        {
            DataItemTableFilter =
                Type = const("Work Package");

            filter(Job_No; "Job No.") { }
            filter(Job_Budget_Name; "Job Budget Name") { }
            filter(Version_No; "Version No.") { }
            filter(Line_No; "Line No.") { }
            filter(Date_Filter; "Date Filter") { }
            column(Sum_Commitment_w_OH_Lvl_1_LCY; HISCommitmentWithOHLvl1LCY)
            {
                Method = Sum;
            }
            column(Sum_Commitment_w_OH_Lvl_2_LCY; HISCommitmentWithOHLvl2LCY)
            {
                Method = Sum;
            }
        }
    }
}