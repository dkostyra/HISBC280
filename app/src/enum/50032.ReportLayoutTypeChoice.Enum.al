enum 50032 HISReportLayoutTypeChoice
{
    Caption = 'Report Layout Type - Choice';
    Extensible = true;

    value(0; FromSetup) { Caption = 'From Layout'; }
    value(1; Slim) { Caption = 'Slim'; }
    value(2; Extended) { Caption = 'Extended'; }
    value(3; ByAmount) { Caption = 'By Amount'; }
}