enum 50050 HISJobShipmentPrintingType
{
    Extensible = true;

    value(0; PrintWithPrices)
    {
        Caption = 'Print with Prices';
    }
    value(1; PrintWithoutPrices)
    {
        Caption = 'Print without prices';
    }
    value(2; PrintPackingNote)
    {
        Caption = 'Print packing note';
    }
}