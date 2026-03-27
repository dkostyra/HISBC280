tableextension 50057 HISCEMExpenseManagementSetup extends "CEM Expense Management Setup"
{
    fields
    {
        field(50000; HISPayTypeExpenseAllowance; Code[20])
        {
            Caption = 'Pay Type Expense Allowance';
            DataClassification = CustomerContent;
        }
    }
}