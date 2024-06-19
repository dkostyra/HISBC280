enum 50005 HISEquipmentTestResult
{
    Caption = 'Equipment Test Result';

    value(0; Empty) { Caption = '', Locked = true; }
    value(1; NotApplicable) { Caption = 'not applicable'; }
    value(2; Blocked) { Caption = 'blocked'; }
    value(3; Okay) { Caption = 'okay'; }
    value(4; NotOkay) { Caption = 'not okay'; }
}