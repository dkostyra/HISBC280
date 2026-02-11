pageextension 50299 HISGSGInbOrderMaterialLines extends "GSG Inb Order Material Lines"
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
