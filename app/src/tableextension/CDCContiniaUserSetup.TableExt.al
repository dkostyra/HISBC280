tableextension 50096 HISCDCContiniaUserSetup extends "CTS-CBF Continia User Setup"
{
    fields
    {
        field(50000; "HISEmployee (Salary)"; Code[20])
        {
            Caption = 'Employee (Salary)';
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";
        }
    }
}