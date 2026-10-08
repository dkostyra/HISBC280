query 50383 HISRedPSPPurchLine
{
    Caption = 'Reduced WBS Purchase Lines';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(PurchaseLine; "Purchase Line")
        {
            DataItemTableFilter = "Document Type" = filter(Order | Invoice);

            filter(Job_No; "Job No.") { }
            column(Work_Package_Code; "KVSPSAWork Package Code") { }
            column(Phase_Code; "KVSPSAPhase Code") { }
            column(Task_Code; "KVSPSATask Code") { }
            column(Step_Code; "KVSPSAStep Code") { }
            column(Document_Type; "Document Type") { }
            column(Type; Type) { }
            column(WBS_Commitment_Active; KVSPSAWBSCommitmentActive) { }
            column(Outstanding_Amt_Ex_VAT_LCY; "Outstanding Amt. Ex. VAT (LCY)") { Method = Sum; }
            column(A_Rcd_Not_Inv_Ex_VAT_LCY; "A. Rcd. Not Inv. Ex. VAT (LCY)") { Method = Sum; }
            column(Outst_Amt_With_OH_Lvl1_LCY; HISOutstAmtWithOHLvl1LCY) { Method = Sum; }
            column(Outst_Amt_With_OH_Lvl2_LCY; HISOutstAmtWithOHLvl2LCY) { Method = Sum; }
        }
    }
}
