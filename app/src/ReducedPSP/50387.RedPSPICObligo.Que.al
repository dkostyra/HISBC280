query 50387 HISRedPSPICObligo
{
    Caption = 'Reduced WBS IC Obligo Lines';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(JobICObligoLine; "KVSPSAJob IC Obligo Line")
        {
            DataItemTableFilter = Type = const("Work Package");

            filter(Job_No; "Job No.") { }
            column(Work_Package_Code; "No.") { }
            column(Phase_Code; "Phase Code") { }
            column(Task_Code; "Task Code") { }
            column(Step_Code; "Step Code") { }
            column(Quantity_Base; "Quantity (Base)") { Method = Sum; }
            column(Total_Price_LCY; "Total Price (LCY)") { Method = Sum; }
        }
    }
}
