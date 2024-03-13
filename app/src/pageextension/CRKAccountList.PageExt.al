pageextension 50289 "HISCRK Account List" extends "CRK Account List"
{
    // HIS.DAKO  2022-05-03  New Field "Total Payed (LCY)"
    // HIS.DAKO  2023-01-27  Get Employee OnAfterGetCurrentRecord
    Caption = 'TE professional examination';
    layout
    {
        addafter(Description)
        {
            field("HISTotal Payed (LCY)"; Rec."Total Payed (LCY)")
            {
                ApplicationArea = All;
                Description = 'HIS';
                ToolTip = 'This field shows the amount of all tempered amounts is (amount paid) for the specified in the Date Filter period displayed. You can use the field tempered amount so that it is calculated only on the basis of a certain date or certain travel costs document types, cost centers or cost units filter.';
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
