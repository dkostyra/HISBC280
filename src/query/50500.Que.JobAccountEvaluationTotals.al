query 50500 "Job Account Evaluation Totals"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     77           created (Demo only...)

    Caption = 'Job Account Evaluation Totals';

    elements
    {
        dataitem(Job_Account; "KVSPSAJob Account")
        {
            filter(Job_Filter; "Job Filter")
            {
            }
            filter(Date_Filter; "Date Filter")
            {
            }
            column(Sum_Commitment_LCY; "Commitment (LCY)")
            {
                Method = Sum;
            }
            column(Sum_Amt_Rcd_Not_Inv_LCY; "HISAmt. Rcd. Not Inv. (LCY)")
            {
                Method = Sum;
            }
        }
    }
}

