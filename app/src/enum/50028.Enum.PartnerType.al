enum 50028 HISPartnerType
{
    Extensible = true;
    Caption = 'Partner Type';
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