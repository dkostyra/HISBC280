query 50382 HISRedPSPSalesLine
{
    Caption = 'Reduced WBS Sales Lines';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(SalesLine; "Sales Line")
        {
            DataItemTableFilter = "Document Type" = filter(Quote | Order | Invoice);

            filter(Job_No; "Job No.") { }
            column(Work_Package_Code; "KVSPSAWork Package Code") { }
            column(Phase_Code; "KVSPSAPhase Code") { }
            column(Task_Code; "KVSPSATask Code") { }
            column(Step_Code; "KVSPSAStep Code") { }
            column(Document_Type; "Document Type") { }
            column(Line_Amount; "Line Amount") { Method = Sum; }
            column(Order_Backlog; KVSPSAOrderBacklog) { Method = Sum; }
        }
    }
}
