codeunit 50093 HISPSAZDECardPost
{
    // TODO NEW PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Card Post", KVSPSAOnBeforeCheckZDELineQuantity, '', false, false)]
    local procedure SkipCheckOnQtyZeroOnBeforeCheckZDELineQuantity(var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    // TODO NEW PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Card Post", KVSPSAOnBeforePostZDELine, '', false, false)]
    local procedure CheckOnQtyZeroOnBeforePostZDELine(var ZDELine: Record "KVSPSAZDE-Line"; var IsHandled: Boolean)
    begin
        if ZDELine.Quantity = 0 then
            IsHandled := true;
    end;
}