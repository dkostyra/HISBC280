query 50003 HISTotalValuesBudgetLine
{
    Caption = 'Total Values for Budget Lines';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(KVSPSA_Job_Budget_Line; "KVSPSA Job Budget Line")
        {
            DataItemTableFilter = "HISBudget Calculation" = const(true);

            filter(Job_No_; "Job No.") { }
            filter(Job_Budget_Name; "Job Budget Name") { }
            filter(Version_No_; "Version No.") { }
            filter(PSP_Line_No_; "PSP Line No.") { }

            dataitem(KVSPSA_Job_Budget_Entry; "KVSPSA Job Budget Entry")
            {
                DataItemLink =
                    "Job No." = KVSPSA_Job_Budget_Line."Job No.",
                    "Job Budget Name" = KVSPSA_Job_Budget_Line."Job Budget Name",
                    "Version No." = KVSPSA_Job_Budget_Line."Version No.",
                    "PSP Line No." = KVSPSA_Job_Budget_Line."PSP Line No.",
                    "Line No." = KVSPSA_Job_Budget_Line."Line No.";
                DataItemTableFilter = "Sales Budget" = const(false);

                // Date filter is applied directly on the entry date (a FlowFilter cannot be used in DataItemLink)
                filter(Date_Filter; Date) { }

                column(Total_Cost__LCY_; "Total Cost (LCY)") { Method = Sum; }
                column(Total_Price__LCY_; "Total Price (LCY)") { Method = Sum; }
                column(Line_Discount_Amount__LCY_; "Line Discount Amount (LCY)") { Method = Sum; }
                column(Total_Price__ICY_; "Total Price (ICY)") { Method = Sum; }
                column(Line_Discount_Amount__ICY_; "Line Discount Amount (ICY)") { Method = Sum; }
            }


        }
    }
}