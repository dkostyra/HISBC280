pageextension 50289 HISpageextension50289 extends "CRK Account List"
{
    // HIS.DAKO  2022-05-03  New Field "Total Payed (LCY)"
    // HIS.DAKO  2023-01-27  Get Employee OnAfterGetCurrentRecord
    Caption = 'TE professional examination';
    layout
    {
        addafter(Description)
        {
            field("HISTotal Payed (LCY)"; "Total Payed (LCY)")
            {
                Description = 'HIS';
            }
        }
    }


    //Unsupported feature: Code Insertion on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //begin
    /*
    if Employee.Get("Employee-No.") then;
    */
    //end;
}

