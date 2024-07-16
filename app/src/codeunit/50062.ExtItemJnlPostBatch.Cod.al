codeunit 50062 "HISExt. Item Jnl.-Post Batch"
{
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
                    // TODO DAKO                    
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnAfterPostWhseJnlLine, '', false, false)]
    local procedure UpdateShelfAfterPostWhseJnlLine2(ItemJournalLine: Record "Item Journal Line"; CommitIsSuppressed: Boolean)
    var
        BinContent: Record "Bin Content";
        InvtSetup: Record "Inventory Setup";
        ItemLoc: Record Item;
        UpdShelfQst: Label 'Do you want to update Shelf No. (Default Bin) of Item %1 from %2 to %3?', Comment = 'Möchten Sie die Regalnr. (Vorgabe Lagerplatz) für Artikel %1 von %2 auf %3 ändern?';
    begin
        if not ItemLoc.Get(ItemJournalLine."Item No.") then
            exit;

        InvtSetup.Get();

        if not InvtSetup."HISUpdate Shelf No." then
            exit;

        if (ItemLoc."Shelf No." <> ItemJournalLine."New Bin Code") and
           (ItemJournalLine."New Bin Code" <> '')
        then
            if StrPos(ItemJournalLine."New Bin Code", InvtSetup.HISLocationFilterShelfUpdate) = 0 then
                // TODO DKostyra: ggfs. während buchung - könnte prozesse blckieren, wenn frage nicht beantwortet wird.
                // und abgleich mit logik oben (war auch in BC14 2mal)
                if Confirm(UpdShelfQst, true, ItemLoc."No.", ItemLoc."Shelf No.", ItemJournalLine."New Bin Code") then begin
                    // TODO DAKO
                    ItemLoc."Shelf No." := ItemJournalLine."New Bin Code";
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
}
