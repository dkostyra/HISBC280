query 50386 HISRedPSPStockLiabilityUsage
{
    Caption = 'Reduced WBS Stock Commitment (Usage)';
    Description = 'HOER83-101: value entries with usage entry whose source value entry has a job, see CalcStockLiability on KVSPSAJobPSPLine';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(ValueEntry; "Value Entry")
        {
            DataItemTableFilter = "KVSPSAUsage Entry No." = filter(<> 0);

            filter(Job_No; "KVSPSAJob No.") { }
            filter(Posting_Date; "Posting Date") { }
            column(Work_Package_Code; "KVSPSAWork Package Code") { }
            column(Phase_Code; "KVSPSAPhase Code") { }
            column(Task_Code; "KVSPSATask Code") { }
            column(Step_Code; "KVSPSAStep Code") { }
            column(Cost_Amount_Current; "KVSPSACost Amount (Current)") { Method = Sum; }

            dataitem(SourceValueEntry; "Value Entry")
            {
                DataItemLink = "Entry No." = ValueEntry."KVSPSAUsage Entry No.";
                DataItemTableFilter = "Job No." = filter(<> '');
                SqlJoinType = InnerJoin;

                filter(Source_Job_No; "Job No.") { }
            }
        }
    }
}
