pageextension 50136 HISCEMExpenseManagementSetup extends "CEM Expense Management Setup"
{
    layout
    {
        addlast(content)
        {
            group(HISPerDiem)
            {
                Caption = 'Per Diem';
                field(HISPayTypeExpenseAllowance; Rec.HISPayTypeExpenseAllowance) { ApplicationArea = All; }
            }
        }
    }
}