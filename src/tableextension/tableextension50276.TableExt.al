tableextension 50276 HIStableextension50276 extends "CRK Rate"
{
    procedure ShowSteps()
    var
        lOtherTableHooks: Codeunit "CRK Other Table Hooks";
    begin
        lOtherTableHooks.ShowStepsFromRate(Rec);
    end;
}

