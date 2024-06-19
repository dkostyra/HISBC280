enum 50039 HISAuditTypeArea
{
    Caption = 'Audit Type Area';
    Extensible = true;

    value(0; " ") { Caption = ' ', Locked = true; }
    value(1; Purchase) { Caption = 'Purchase'; }
    value(2; Sales) { Caption = 'Sales'; }
    value(3; Job) { Caption = 'Job'; }
}