codeunit 50097 HISKVSKBAPurchaseLib
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAPurchaseLib, OnAfterSetAssignedUserID, '', false, false)]
    local procedure ClearAssignedUserIDOnAfterSetAssignedUserID(var PurchaseHeader: Record "Purchase Header")
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchSetup.SetLoadFields(HISSetPurchaserinPurchDoc);
        PurchSetup.Get();
        if not PurchSetup.HISSetPurchaserinPurchDoc then
            PurchaseHeader."Assigned User ID" := '';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAPurchPriceCalcLib, OnBeforeSetFilterPurchLineToSumUpQty, '', false, false)]
    local procedure FilterOnDescriptionsOnBeforeSetFilterPurchLineToSumUpQty(CurrentPurchaseLine: Record "Purchase Line"; var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.SetRange(Description, CurrentPurchaseLine.Description);
        PurchaseLine.SetRange("Description 2", CurrentPurchaseLine."Description 2");
    end;
}
