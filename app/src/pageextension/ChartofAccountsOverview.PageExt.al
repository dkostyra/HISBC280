pageextension 50098 HISChartOfAccountsOverview extends "Chart of Accounts Overview"
{
    layout
    {
        addafter("Budgeted Amount")
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
