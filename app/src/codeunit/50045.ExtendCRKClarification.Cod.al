codeunit 50045 HISExtendCRKClarification
{
    // TODO 24.1/24.2
    // [EventSubscriber(ObjectType::Report, Report::"CRK Clarification", OnBeforeVoucherTypeisrelevantForClarification, '', false, false)]
    local procedure HandleMoreVoucherTypes(var CRKVoucherType: Record "CRK Voucher Type"; var Result: Boolean; var IsHandled: Boolean)
    begin
        IsHandled := true;
        Result := CRKVoucherType.Certifiable;
    end;
}