query 50001 "Budget Line Fields Diff. Sums"
{
    // HIS, Copy Of Original Budget Line Fields Sum!

    Caption = 'Budget Line Fields Sums';

    elements
    {
        dataitem(PSA_Job_Budget_Line; "KVSPSA Job Budget Line")
        {
            filter(Job_No; "Job No.")
            {
            }
            filter(Job_Budget_Name; "Job Budget Name")
            {
            }
            filter(Version_No; "Version No.")
            {
            }
            filter(PSP_Line_No; "PSP Line No.")
            {
            }
            filter(Type; Type)
            {
            }
            filter(Budget_Calculation; "HISBudget Calculation")
            {
            }
            column(Sum_Total_Price_LCY; "Total Price (LCY)")
            {
                Method = Sum;
            }
            column(Sum_Total_Cost_LCY; "Total Cost (LCY)")
            {
                Method = Sum;
            }
            column(Sum_Quantity_Base; "Quantity (Base)")
            {
                Method = Sum;
            }
            column(Sum_Line_Discount_Amount_LCY; "Line Discount Amount (LCY)")
            {
                Method = Sum;
            }
            column(Sum_Total_Price_ICY; "Total Price (ICY)")
            {
                Method = Sum;
            }
            column(Sum_Line_Discount_Amount_ICY; "Line Discount Amount (ICY)")
            {
                Method = Sum;
            }
        }
    }
}

