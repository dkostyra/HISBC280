codeunit 50122 HISContactEventSub
{
    [EventSubscriber(ObjectType::Table, Database::Contact, OnCreateCustomerOnBeforeUpdateQuotes, '', false, false)]
    local procedure UpdateGAEBQuoteOnBeforeUpdateQuotes(var Customer: Record Customer; Contact: Record Contact; var IsHandled: Boolean)
    var
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
    begin
        if not SingleInstanceMgt.GetCustFromGAEBQuote() then
            exit;

        IsHandled := true;
    end;
}