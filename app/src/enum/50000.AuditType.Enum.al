enum 50000 HISAuditType
{
    Caption = 'Audit Type';

    value(0; " ") { Caption = ' ', Locked = true; }
    value(1; Vendor) { Caption = 'Vendor'; }
    value(2; Customer) { Caption = 'Customer'; }
    value(3; Job) { Caption = 'Job'; }
    value(4; Contact) { Caption = 'Contact'; }
}