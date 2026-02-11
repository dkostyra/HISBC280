pageextension 50333 HISGSGInbOrderSalCodeLines extends "GSG Inb Order SalCode Lines"
{
    layout
    {
        addfirst(content)
        {
            field(HISProcessed; Rec.HISProcessed)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
