codeunit 50139 HISExtItemReferenceManagement
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Reference Management", OnBeforeEnterSalesItemReference, '', false, false)]
    local procedure SetOrigSalesLineOnBeforeEnterSalesItemReference(var SalesLine: Record "Sales Line")
    begin
        SalesLine.HISSetOrigSalesLine(SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Reference Management", OnAfterSalesItemReferenceFound, '', false, false)]
    local procedure ResetOrigSalesLineOnAfterSalesItemReferenceFound(var SalesLine: Record "Sales Line")
    begin
        SalesLine.HISResetOrigSalesLine();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Reference Management", OnAfterSalesItemItemRefNotFound, '', false, false)]
    local procedure ResetOrigFieldsOnAfterSalesItemItemRefNotFound(var SalesLine: Record "Sales Line")
    var
        OrigSalesLine: Record "Sales Line";
    begin
        if SalesLine.HISGetOrigSalesLine(OrigSalesLine) then begin
            SalesLine.Description := OrigSalesLine.Description;
            SalesLine."Description 2" := OrigSalesLine."Description 2";
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Reference Management", OnEnterPurchaseItemReferenceOnAfterCalcShouldAssignDescription, '', false, false)]
    local procedure SkipAssignDescriptionOnEnterPurchaseItemReferenceOnAfterCalcShouldAssignDescription(var PurchaseLine: Record "Purchase Line"; var ShouldAssignDescription: Boolean)
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchaseLine.HISResetOrigPurchaseLine();
        if not ShouldAssignDescription then
            exit;
        PurchSetup.SetLoadFields(HISUseItemDescrforCrossRef);
        PurchSetup.Get();
        if not PurchSetup.HISUseItemDescrforCrossRef then
            ShouldAssignDescription := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Reference Management", OnBeforeFillDescription, '', false, false)]
    local procedure SkipAssignDescriptionOnBeforeFillDescription(var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Reference Management", OnBeforeEnterPurchaseItemReference, '', false, false)]
    local procedure SetOrigPurchaseLineOnBeforeEnterSalesItemReference(var PurchaseLine2: Record "Purchase Line")
    begin
        PurchaseLine2.HISSetOrigPurchaseLine(PurchaseLine2);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Reference Management", OnAfterPurchItemItemRefNotFound, '', false, false)]
    local procedure ResetOrigFieldsOnAfterPurchItemItemRefNotFound(var PurchaseLine: Record "Purchase Line")
    var
        OrigPurchaseLine: Record "Purchase Line";
    begin
        if PurchaseLine.HISGetOrigPurchaseLine(OrigPurchaseLine) then begin
            PurchaseLine.Description := OrigPurchaseLine.Description;
            PurchaseLine."Description 2" := OrigPurchaseLine."Description 2";
        end;
    end;
}
