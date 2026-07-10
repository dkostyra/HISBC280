codeunit 50093 HISPSAZDECardPost
{
    SingleInstance = true;

    var
        KVSPSAPostZDEHeader: Record "KVSPSAPost. ZDE-Header";

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Card Post", KVSPSAOnAfterPostZDELine, '', false, false)]
    local procedure AfterPost()
    begin
        KVSPSAPostZDEHeader.Consistent := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Card Post", KVSPSAOnBeforeCode, '', false, false)]
    local procedure BeforePost()
    var
    begin
        KVSPSAPostZDEHeader.Consistent := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Cancel-Function", KVSPSAOnBeforeShowCanceledMsg, '', false, false)]
    local procedure AfterCancel()
    begin
        KVSPSAPostZDEHeader.Consistent := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Cancel-Function", KVSPSAOnBeforeCancelPostZDECard, '', false, false)]
    local procedure BeforeCancel()
    begin
        KVSPSAPostZDEHeader.Consistent := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Card Post", KVSPSAOnBeforePostZDELine, '', false, false)]
    local procedure CheckOnQtyZeroOnBeforePostZDELine(var ZDELine: Record "KVSPSAZDE-Line"; var IsHandled: Boolean)
    begin
        if ZDELine.Quantity = 0 then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Card Post", KVSPSAOnBeforeCheckZDELineQuantity, '', false, false)]
    local procedure SkipCheckOnQtyZeroOnBeforeCheckZDELineQuantity(var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;
}