enum 50017 HISGuaranteeStatementStatus
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Not yet applied")
    {
        Caption = 'Not yet applied';
    }
    value(2; Requested)
    {
        Caption = 'Requested';
    }
    value(3; "In the house (charged)")
    {
        Caption = 'In the house (charged)';
    }
    value(4; "Sent via courier")
    {
        Caption = 'Sent via courier';
    }
    value(5; "At the customer (charged)")
    {
        Caption = 'At the customer (charged)';
    }
    value(6; Reclaimed)
    {
        Caption = 'Reclaimed';
    }
    value(7; "Returned (discharged)")
    {
        Caption = 'Returned (discharged)';
    }
    value(8; Expired)
    {
        Caption = 'Expired';
    }
}
