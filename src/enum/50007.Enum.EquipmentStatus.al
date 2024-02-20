enum 50007 HISEquipmentStatus
{
    // 'ready,loaned out,under repair,blocked'
    value(0; ready)
    {
        Caption = 'ready';
    }
    value(1; "loaned out")
    {
        Caption = 'loaned out';
    }
    value(2; "under repair")
    {
        Caption = 'under repair';
    }
    value(3; blocked)
    {
        Caption = 'blocked';
    }
}