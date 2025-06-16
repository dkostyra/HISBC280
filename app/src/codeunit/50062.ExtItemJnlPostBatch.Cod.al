codeunit 50062 "HISExt. Item Jnl.-Post Batch"
{

    Permissions = tabledata "Item ledger entry" = rm;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnAfterPostWhseJnlLine, '', false, false)]
    local procedure UpdateShelfAfterPostWhseJnlLine(ItemJournalLine: Record "Item Journal Line"; CommitIsSuppressed: Boolean)
    var
        BinContent: Record "Bin Content";
        InventorySetupLoc: Record "Inventory Setup";
        ItemLoc: Record Item;
    begin
        if ItemJournalLine."Entry Type" <> Enum::"Item Ledger Entry Type"::Transfer then
            exit;

        if ItemLoc.Get(ItemJournalLine."Item No.") then begin
            InventorySetupLoc.Get();
            if (InventorySetupLoc."HISUpdate Shelf No.") and
                (ItemLoc."Shelf No." <> ItemJournalLine."New Bin Code") and
                (ItemJournalLine."New Bin Code" <> '')
            then
                if StrPos(ItemJournalLine."New Bin Code", InventorySetupLoc.HISLocationFilterShelfUpdate) = 0 then begin
                    ItemLoc."Shelf No." := CopyStr(ItemJournalLine."New Bin Code", 1, 10);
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnAfterPostWhseJnlLine, '', false, false)]
    local procedure UpdateShelfAfterPostWhseJnlLine2(ItemJournalLine: Record "Item Journal Line"; CommitIsSuppressed: Boolean)
    var
        BinContent: Record "Bin Content";
        InvtSetup: Record "Inventory Setup";
        ItemLoc: Record Item;
    begin
        if not ItemLoc.Get(ItemJournalLine."Item No.") then
            exit;

        InvtSetup.Get();

        if not InvtSetup."HISUpdate Shelf No." then
            exit;

        if (ItemLoc."Shelf No." <> ItemJournalLine."New Bin Code") and
           (ItemJournalLine."New Bin Code" <> '')
        then
            if StrPos(ItemJournalLine."New Bin Code", InvtSetup.HISLocationFilterShelfUpdate) = 0 then begin
                // TODO HIS: IF Bedingung prüfen
                ItemLoc."Shelf No." := CopyStr(ItemJournalLine."New Bin Code", 1, 10);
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterPostItemJnlLine, '', false, false)]
    local procedure "Item Jnl.-Post Line_OnAfterPostItemJnlLine"(var Sender: Codeunit "Item Jnl.-Post Line"; var ItemJournalLine: Record "Item Journal Line"; ItemLedgerEntry: Record "Item Ledger Entry"; var ValueEntryNo: Integer; var InventoryPostingToGL: Codeunit "Inventory Posting To G/L"; CalledFromAdjustment: Boolean; CalledFromInvtPutawayPick: Boolean; var ItemRegister: Record "Item Register"; var ItemLedgEntryNo: Integer; var ItemApplnEntryNo: Integer; var WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line")
    var
        Item: record Item;
    begin
        if not Item.get(ItemLedgerEntry."Item No.") then
            exit;
        if Item."Common Item No." <> '' then
            ItemLedgerEntry."HISCommon Item No." := Item."Common Item No.";
        ItemLedgerEntry."HISDescription 2" := Item."Description 2";
        ItemLedgerEntry.Modify();
    end;
}
