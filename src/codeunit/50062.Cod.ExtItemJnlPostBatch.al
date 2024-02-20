codeunit 50062 "HISExt. Item Jnl.-Post Batch"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", 'OnAfterPostWhseJnlLine', '', false, false)]
    local procedure UpdateShelfAfterPostWhseJnlLine(ItemJournalLine: Record "Item Journal Line"; CommitIsSuppressed: Boolean)
    var
        BinContent: Record "Bin Content";
        InventorySetupLoc: Record "Inventory Setup";
        ItemLoc: Record Item;
    begin
        if ItemJournalLine."Entry Type" <> ItemJournalLine."Entry Type"::Transfer then
            exit;

        if ItemLoc.Get(ItemJournalLine."Item No.") then begin
            InventorySetupLoc.Get();
            if (InventorySetupLoc."HISUpdate Shelf No.") and
                (ItemLoc."Shelf No." <> ItemJournalLine."New Bin Code") and
                (ItemJournalLine."New Bin Code" <> '')
            then
                if StrPos(ItemJournalLine."New Bin Code", InventorySetupLoc.HISLocationFilterShelfUpdate) = 0 then begin
                    //IF CONFIRM(UpdateShelfQst,TRUE,ItemLoc."No.",ItemLoc."Shelf No.",ItemJournalLine."New Bin Code") THEN BEGIN
                    ItemLoc."Shelf No." := ItemJournalLine."New Bin Code";
                    ItemLoc.Modify(false);
                    BinContent.Get(ItemJournalLine."New Bin Code");
                    BinContent.Default := true;
                    BinContent.Modify();
                    if BinContent.Get(ItemJournalLine."Bin Code") then begin
                        BinContent.Default := false;
                        BinContent.Modify();
                    end;
                end;
        end;
    end;
}
