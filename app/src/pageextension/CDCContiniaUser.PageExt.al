pageextension 50300 HISCDCContiniaUser extends "CDC Continia User Setup Card"
{
    layout
    {
        addlast(Employee)
        {
            field("HISEmployee (Salary)"; Rec."HISEmployee (Salary)")
            {
                ApplicationArea = All;
            }
        }
    }
}