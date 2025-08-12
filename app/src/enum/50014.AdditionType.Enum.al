enum 50014 HISAdditionType
{
    Caption = 'Addition Type';
    Extensible = true;

    value(0; Normal) { Caption = 'Normal'; }
    value(1; OnlyLevel1) { Caption = 'Level 1'; }
    value(2; Administration) { Caption = 'Administration'; }
    value(3; Sales) { Caption = 'Sales'; }
    value(4; Risk) { Caption = 'Risk'; }
    value(5; Interest) { Caption = 'Interest'; }
    value(6; OnlyLevel2) { Caption = 'Level 2'; }
    value(7; TotalWithLevel2) { Caption = 'Total With Level 2'; }
    value(8; TotalWithLevel1) { Caption = 'Total With Level 1'; }
}