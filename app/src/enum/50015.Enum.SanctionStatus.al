enum 50015 HISSanctionStatus
{
    Caption = 'Sanction Status';
    Extensible = false;

    value(0; Pending) { Caption = 'Pending'; }
    value(1; Failed) { Caption = 'Failed'; }
    value(2; Passed) { Caption = 'Passed'; }
    value(3; NotRequired) { Caption = 'Not required'; }
    value(4; Skipped) { Caption = 'Skipped'; }
}