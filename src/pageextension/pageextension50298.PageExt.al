pageextension 50298 HISpageextension50298 extends "CRK Country"
{
    layout
    {
        addafter(Show)
        {
            field("HISCountry Type"; "Country Type")
            {
                ApplicationArea = ALL;
            }
            field("HISA1 application required"; "A1 application required")
            {
                ApplicationArea = ALL;
                ToolTip = 'Determines whether an A1 certificate is required for this country.';
                Visible = false;
            }
            field("HISBusiness Posting Group"; "Business Posting Group")
            {
                ApplicationArea = ALL;
            }
            field("HISVAT Bus. Posting Group"; "VAT Bus. Posting Group")
            {
                ApplicationArea = ALL;
            }
        }
    }
}

