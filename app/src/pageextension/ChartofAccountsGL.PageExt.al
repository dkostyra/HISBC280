pageextension 50097 HISChartOfAccountsGL extends "Chart of Accounts (G/L)"
{
    layout
    {
        addafter("Consol. Credit Acc.")
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
