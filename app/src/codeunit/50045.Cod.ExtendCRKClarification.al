codeunit 50045 HISExtendCRKClarification
{
    // TODO New CRK App
    // [EventSubscriber(ObjectType::Report, Report::"CRK Clarification", OnBeforeVoucherTypeisrelevantForClarification, '', false, false)]
    local procedure HandleMoreVoucherTypes(var CRKVoucherType: Record "CRK Voucher Type"; var Result: Boolean; var IsHandled: Boolean)
    begin
        IsHandled := true;
        Result := CRKVoucherType.Certifiable;
    end;
}