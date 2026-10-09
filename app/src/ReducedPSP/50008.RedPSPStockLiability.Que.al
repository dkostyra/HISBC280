query 50008 HISRedPSPStockLiability
{
    Caption = 'Reduced WBS Stock Commitment';
    Description = 'HOER83-101: value entries without usage entry, see CalcStockLiability on KVSPSAJobPSPLine';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(ValueEntry; "Value Entry")
        {
            DataItemTableFilter = "KVSPSAUsage Entry No." = const(0);

            filter(Job_No; "KVSPSAJob No.") { }
            filter(Posting_Date; "Posting Date") { }
            column(Work_Package_Code; "KVSPSAWork Package Code") { }
            column(Phase_Code; "KVSPSAPhase Code") { }
            column(Task_Code; "KVSPSATask Code") { }
            column(Step_Code; "KVSPSAStep Code") { }
            column(Cost_Amount_Current; "KVSPSACost Amount (Current)") { Method = Sum; }
        }
    }
}
