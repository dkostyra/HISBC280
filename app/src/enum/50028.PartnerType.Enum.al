enum 50028 HISPartnerType
{
    Caption = 'Partner Type';
    Extensible = true;
    // Used in Outline Agreement and Guarantee Statements

    value(0; Customer)
    {
        Caption = 'Customer';
    }
    value(1; Vendor)
    {
        Caption = 'Vendor';
    }
}