pageextension 50333 HISGSGInbOrderSalCodeLines extends "GSG Inb Order SalCode Lines"
{
    layout
    {
        addfirst(Control1101111000)
        {
            field(HISProcessed; Rec.HISProcessed)
            {
                ApplicationArea = All;
                Visible = false;
                Editable = false;
            }
        }
    }
}
