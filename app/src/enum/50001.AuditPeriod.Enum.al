enum 50001 HISAuditPeriod
{
    Caption = 'Audit Period';

    value(0; Year) { Caption = 'Year'; }
    value(1; Month) { Caption = 'Month'; }
    value(2; Week) { Caption = 'Week'; }
    value(3; Always) { Caption = 'Always'; }
    value(4; Quarter) { Caption = 'Quarter'; }
    value(5; Once) { Caption = 'Once'; }
}