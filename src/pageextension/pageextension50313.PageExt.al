pageextension 50313 HISpageextension50313 extends "CRK Country Set"
{
    layout
    {
        addafter("Country Type")
        {
            field("HISA1 application required"; "A1 application required")
            {
                ApplicationArea = ALL;
                ToolTip = 'Determines whether an A1 certificate is required for this country.';
                Visible = false;
            }
        }
        addafter("VAT Bus. Posting Group")
        {
            field("HISCountry/Region Code"; "Country/Region Code")
            {
                ApplicationArea = ALL;
                ToolTip = 'This enables mapping of the travel expenses country codes with the country codes from the standard country table.';
                Visible = false;
            }
        }
    }
}

