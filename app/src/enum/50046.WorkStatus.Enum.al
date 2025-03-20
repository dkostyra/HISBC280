enum 50046 HISWorkStatus
{
    Extensible = true;

    value(0; InProgress)
    {
        Caption = 'In Progress';
    }
    value(1; ReleasedForTransfer)
    {
        Caption = 'Released for Transfer';
    }
    value(2; DeliveryDateConfirmed)
    {
        Caption = 'Delivery Date confirmed';
    }
    value(3; DeliveryDateDeviating)
    {
        Caption = 'Delivery Date deviating';
    }
    value(4; Delivered)
    {
        Caption = 'Delivered';
    }
}