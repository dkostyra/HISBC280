codeunit 50097 HISKVSKBAPurchaseLib
{
    // TODO 24.1/24.2
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAPurchaseLib, OnAfterSetAssignedUserID, '', false, false)]
    local procedure ClearAssignedUserIDOnAfterSetAssignedUserID(var PurchaseHeader: Record "Purchase Header")
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchSetup.SetLoadFields(HISSetPurchaserinPurchDoc);
        PurchSetup.Get();
        if not PurchSetup.HISSetPurchaserinPurchDoc then
            PurchaseHeader."Assigned User ID" := '';
    end;
    // TODO 24.1/24.2
    //    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAPurchPriceCalcLib, OnBeforeSetFilterPurchLineToSumUpQty, '', false, false)]
    local procedure FilterOnDescriptionsOnBeforeSetFilterPurchLineToSumUpQty(CurrentPurchLine: Record "Purchase Line"; var PurchLine: Record "Purchase Line")
    begin
        PurchLine.SetRange(Description, CurrentPurchLine.Description);
        PurchLine.SetRange("Description 2", CurrentPurchLine."Description 2");
    end;
}
