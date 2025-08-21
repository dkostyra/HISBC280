codeunit 50062 "HISExt. Item Jnl.-Post Batch"
{
    Permissions = tabledata "Item Ledger Entry" = rm;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterPostItemJnlLine, '', false, false)]
    local procedure "Item Jnl.-Post Line_OnAfterPostItemJnlLine"(var Sender: Codeunit "Item Jnl.-Post Line"; var ItemJournalLine: Record "Item Journal Line"; ItemLedgerEntry: Record "Item Ledger Entry"; var ValueEntryNo: Integer; var InventoryPostingToGL: Codeunit "Inventory Posting To G/L"; CalledFromAdjustment: Boolean; CalledFromInvtPutawayPick: Boolean; var ItemRegister: Record "Item Register"; var ItemLedgEntryNo: Integer; var ItemApplnEntryNo: Integer; var WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line")
    var
        Item: Record Item;
    begin
        if not Item.Get(ItemLedgerEntry."Item No.") then
            exit;
        if Item."Common Item No." <> '' then
            ItemLedgerEntry."HISCommon Item No." := Item."Common Item No.";
        ItemLedgerEntry."Description 2" := Item."Description 2";
        ItemLedgerEntry.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnAfterPostWhseJnlLine, '', false, false)]
    local procedure UpdateShelfAfterPostWhseJnlLine(ItemJournalLine: Record "Item Journal Line"; CommitIsSuppressed: Boolean)
    var
        BinContent: Record "Bin Content";
        InventorySetupLoc: Record "Inventory Setup";
        ItemLoc: Record Item;
        Cnf_UpdateShelfQst: Label 'Do you want to update Shelf No. (Default Bin) of Item %1 from %2 to %3?';
    begin
        if ItemJournalLine."Entry Type" <> Enum::"Item Ledger Entry Type"::Transfer then
            exit;

        if ItemLoc.Get(ItemJournalLine."Item No.") then begin
            InventorySetupLoc.Get();
            if (InventorySetupLoc."HISUpdate Shelf No.") and
                (ItemLoc."Shelf No." <> ItemJournalLine."New Bin Code") and
                (ItemJournalLine."New Bin Code" <> '')
            then
                if StrPos(ItemJournalLine."New Bin Code", InventorySetupLoc.HISLocationFilterShelfUpdate) = 0 then
                    if InventorySetupLoc."HISQuestion Update Shelf No." then
                        if Confirm(Cnf_UpdateShelfQst, true, ItemLoc."No.", ItemLoc."Shelf No.", ItemJournalLine."New Bin Code") then begin
                            ItemLoc."Shelf No." := CopyStr(ItemJournalLine."New Bin Code", 1, 10);
                            ItemLoc.Modify(false);

                            ItemLoc.Modify(false);
                            BinContent.SetRange("Location Code", ItemJournalLine."Location Code");
                            BinContent.SetRange("Item No.", ItemJournalLine."Item No.");
                            BinContent.SetRange("Variant Code", ItemJournalLine."Variant Code");
                            BinContent.SetRange("Unit of Measure Code", ItemJournalLine."Unit of Measure Code");
                            BinContent.ModifyAll(Default, false);
                            BinContent.Reset();

                            if BinContent.Get(ItemJournalLine."New Location Code", ItemJournalLine."New Bin Code", ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Unit of Measure Code") then begin
                                BinContent.Default := true;
                                BinContent.Modify();
                            end;
                        end;
        end;
    end;
}
