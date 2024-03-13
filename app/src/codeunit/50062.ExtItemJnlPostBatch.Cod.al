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
        UpdShelfQst: Label 'Do you want to update Shelf No. (Default Bin) of Item %1 from %2 to %3?', comment = 'Möchten Sie die Regalnr. (Vorgabe Lagerplatz) für Artikel %1 von %2 auf %3 ändern?';
    begin
        IF not ItemLoc.GET(ItemJournalLine."Item No.") THEN
            exit;

        InvtSetup.GET();

        if not InvtSetup."HISUpdate Shelf No." then
            exit;

        IF (ItemLoc."Shelf No." <> ItemJournalLine."New Bin Code") AND
           (ItemJournalLine."New Bin Code" <> '')
        THEN BEGIN
            IF STRPOS(ItemJournalLine."New Bin Code", InvtSetup.HISLocationFilterShelfUpdate) = 0 THEN BEGIN
                // TODO : ggfs. während buchung - könnte prozesse blckieren, wenn frage nicht beantwortet wird.
                // und abgleich mit logik oben (war auch in BC14 2mal)
                IF CONFIRM(UpdShelfQst, TRUE, ItemLoc."No.", ItemLoc."Shelf No.", ItemJournalLine."New Bin Code") THEN BEGIN
                    ItemLoc."Shelf No." := ItemJournalLine."New Bin Code";
                    ItemLoc.MODIFY(FALSE);
                    BinContent.SETRANGE("Location Code", ItemJournalLine."Location Code");
                    BinContent.SETRANGE("Item No.", ItemJournalLine."Item No.");
                    BinContent.SETRANGE("Variant Code", ItemJournalLine."Variant Code");
                    BinContent.SETRANGE("Unit of Measure Code", ItemJournalLine."Unit of Measure Code");
                    BinContent.MODIFYALL(Default, FALSE);

                    BinContent.RESET;

                    IF BinContent.GET(ItemJournalLine."New Location Code", ItemJournalLine."New Bin Code", ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Unit of Measure Code") THEN BEGIN
                        BinContent.Default := TRUE;
                        BinContent.MODIFY;
                    END;
                END;
            END;
        END;
    end;

}
