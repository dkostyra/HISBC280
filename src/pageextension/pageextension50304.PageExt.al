pageextension 50304 HISpageextension50304 extends "CRK Factual Proof"
{
    // HIS.DAKO  22-11-08  New Field "Total Payed (LCY)"
    layout
    {
        addafter("Total Amount (LCY)")
        {
            field("HISTotal Payed (LCY)"; Rec."Total Payed (LCY)")
            {
                ApplicationArea = All;
                ToolTip = 'This field shows the amount of all tempered amounts is (amount paid) for the specified in the Date Filter period displayed. You can use the field tempered amount so that it is calculated only on the basis of a certain date or certain travel costs document types, cost centers or cost units filter.';
            }
        }
    }

}

