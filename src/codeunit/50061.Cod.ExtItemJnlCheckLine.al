codeunit 50061 "HISExt. Item Jnl.-Check Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-17  stw     923          check/change weight on item when PostOutput


    trigger OnRun()
    begin
    end;

    var
        ChangeItemNetWeightQst: Label 'Change weight %2 on Item %1 to %3?';

    [EventSubscriber(ObjectType::Codeunit, 21, 'OnAfterCheckItemJnlLine', '', false, false)]
    local procedure UpdateItemWithQstAfterCheckItemJnlLine(var ItemJnlLine: Record "Item Journal Line"; CalledFromInvtPutawayPick: Boolean; CalledFromAdjustment: Boolean)
    var
        ProductionOrderLoc: Record "Production Order";
        ItemLoc: Record Item;
    begin
        // Maybe some more checks with exits are necessary, because this question was moved to check (instead of posting, when a missing answer might block the system for hours)
        if ItemJnlLine."Entry Type" <> ItemJnlLine."Entry Type"::Output then begin
            exit;
        end;

        if not ItemLoc.Get(ItemJnlLine."Item No.") then begin
            exit;
        end;

        if ProductionOrderLoc.Get(ProductionOrderLoc.Status::Released, ItemJnlLine."Order No.") then begin
            if ItemLoc."No." = ProductionOrderLoc."Source No." then begin
                ProductionOrderLoc.CalcFields("HISNet Weight");
                if ItemLoc."Net Weight" <> ProductionOrderLoc."HISNet Weight" then begin
                    if Confirm(ChangeItemNetWeightQst, false, ItemLoc."No.", ItemLoc."Net Weight", ProductionOrderLoc."HISNet Weight") then begin
                        ItemLoc."Net Weight" := ProductionOrderLoc."HISNet Weight";
                        ItemLoc.Modify;
                    end;
                end;
            end;
        end;
    end;
}

