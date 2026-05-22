codeunit 50093 HISPSAZDECardPost
{
    // TODO Mit Project "version": "25.6.3388.23" aktivieren
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Card Post", KVSPSAOnAfterCode, '', false, false)]
    local procedure AfterPost()
    var
        KVSPSAPostZDEHeader: Record "KVSPSAPost. ZDE-Header";
    begin
        KVSPSAPostZDEHeader.Consistent := true;
    end;

    // TODO Mit Project "version": "25.6.3388.23" aktivieren
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Card Post", KVSPSAOnBeforeCode, '', false, false)]
    local procedure BeforePost()
    var
        KVSPSAPostZDEHeader: Record "KVSPSAPost. ZDE-Header";
    begin
        KVSPSAPostZDEHeader.Consistent := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Cancel-Function", KVSPSAOnBeforeShowCanceledMsg, '', false, false)]
    local procedure AfterCancel()
    var
        KVSPSAPostZDEHeader: Record "KVSPSAPost. ZDE-Header";
    begin
        KVSPSAPostZDEHeader.Consistent := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAZDE-Cancel-Function", KVSPSAOnBeforeCancelPostZDECard, '', false, false)]
    local procedure BeforeCancel()
    var
        KVSPSAPostZDEHeader: Record "KVSPSAPost. ZDE-Header";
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