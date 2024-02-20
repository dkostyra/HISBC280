codeunit 50061 "HISExt. Item Jnl.-Check Line"
{
    var
        ChangeItemNetWeightQst: Label 'Change weight %2 on Item %1 to %3?';

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", 'OnAfterCheckItemJnlLine', '', false, false)]
    local procedure UpdateItemWithQstAfterCheckItemJnlLine(var ItemJnlLine: Record "Item Journal Line"; CalledFromInvtPutawayPick: Boolean; CalledFromAdjustment: Boolean)
    var
        ItemLoc: Record Item;
        ProductionOrderLoc: Record "Production Order";
    begin
        // Maybe some more checks with exits are necessary, because this question was moved to check (instead of posting, when a missing answer might block the system for hours)
        if ItemJnlLine."Entry Type" <> ItemJnlLine."Entry Type"::Output then
            exit;

        if not ItemLoc.Get(ItemJnlLine."Item No.") then
            exit;

        if ProductionOrderLoc.Get(ProductionOrderLoc.Status::Released, ItemJnlLine."Order No.") then
            if ItemLoc."No." = ProductionOrderLoc."Source No." then begin
                ProductionOrderLoc.CalcFields("HISNet Weight");
                if ItemLoc."Net Weight" <> ProductionOrderLoc."HISNet Weight" then
                    if Confirm(ChangeItemNetWeightQst, false, ItemLoc."No.", ItemLoc."Net Weight", ProductionOrderLoc."HISNet Weight") then begin
                        ItemLoc."Net Weight" := ProductionOrderLoc."HISNet Weight";
                        ItemLoc.Modify();
                    end;
            end;
    end;
}
