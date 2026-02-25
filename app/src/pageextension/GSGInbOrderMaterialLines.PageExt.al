pageextension 50299 HISGSGInbOrderMaterialLines extends "GSG Inb Order Material Lines"
{
    layout
    {
        addfirst(Control1000000000)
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
