pageextension 50324 HISpageextension50324 extends "CRK Entertainment List"
{
    Caption = 'TE-Entertainment List';
    layout
    {
        modify("Account No.")
        {
            ApplicationArea = ALL;
        }
        modify(Date)
        {
            ApplicationArea = ALL;
        }
        modify(Person)
        {
            ApplicationArea = ALL;
            Visible = false;
        }
        modify(Company)
        {
            ApplicationArea = ALL;
            Visible = false;
        }
        addafter(Company)
        {
            field(HISPersonAndCompany; PersonAndCompany)
            {
                ApplicationArea = ALL;
            }
        }
    }


    //Unsupported feature: Code Insertion on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //begin
    /*
    if PersonAndCompany = '' then
      PersonAndCompany := Person + ', ' + Company;
    */
    //end;
}

