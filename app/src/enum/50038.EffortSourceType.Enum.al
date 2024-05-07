enum 50038 HISEffortSourceType
{
    Caption = 'Effort Source Type';
    Extensible = true;

    value(0; None) { Caption = ' ', Locked = true; }
    value(1; Internal) { Caption = 'Internal'; }
    value(2; External) { Caption = 'External'; }
    value(3; TravelCost) { Caption = 'Travel Cost'; }
}