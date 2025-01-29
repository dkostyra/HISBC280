// TODO HIS Reisekosten Neues Modul Continia?
codeunit 50045 HISExtendCRKClarification
{
    [Eventsubscriber(ObjectType::Codeunit, Codeunit::"CRK Integration Events", Clarification_OnBeforeVoucherTypeIsRelevantForClarification, '', false, false)]
    local procedure HandleMoreVoucherTypes(CRKVoucherTyppe: Record "CRK Voucher Type"; var IsRelevant: Boolean; var IsHandled: Boolean)
    begin
        IsHandled := true;
        IsRelevant := CRKVoucherTyppe.Certifiable;
    end;
}