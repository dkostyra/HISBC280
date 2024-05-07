enum 50016 HISTimeSource
{
    Caption = 'Time Source';
    Extensible = true;

    value(0; None)
    {
        Caption = 'Kein';
    }
    value(1; Setup)
    {
        Caption = 'Setup';
    }
    value(2; WorkTemplate)
    {
        Caption = 'Work Template';
    }
}