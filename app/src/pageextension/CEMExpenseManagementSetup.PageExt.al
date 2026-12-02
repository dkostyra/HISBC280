pageextension 50136 HISCEMExpenseManagementSetup extends "CEM Expense Management Setup"
{
    layout
    {
        addlast(Integration)
        {
            field(HISPayTypeExpenseAllowance; Rec.HISPayTypeExpenseAllowance) { ApplicationArea = All; }
        }
    }
}