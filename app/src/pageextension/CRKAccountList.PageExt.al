pageextension 50289 "HISCRKAccountList" extends "CRK Account List"
{
    layout
    {
        addafter(Description)
        {
            field(HISTotalPayedLCY; Rec."Total Payed (LCY)")
            {
                ApplicationArea = All;
                Description = 'HIS';
                ToolTip = 'This field shows the amount of all tempered amounts is (amount paid) for the specified in the Date Filter period displayed. You can use the field tempered amount so that it is calculated only on the basis of a certain date or certain travel costs document types, cost centers or cost units filter.';
            }
        }
    }
}
