pageextension 50136 HISCEMExpenseManagementSetup extends "CEM Expense Management Setup"
{
    layout
    {
        addlast(PerDiem)
        {
            field(HISPayTypeExpenseAllowance; Rec.HISPayTypeExpenseAllowance) { ApplicationArea = All; }
        }
    }
}