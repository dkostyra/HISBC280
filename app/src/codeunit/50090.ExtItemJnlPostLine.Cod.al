codeunit 50090 HISExtItemJnlPostLine
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnAfterPostWhseJnlLine, '', false, false)]
    local procedure UpdateBinCodeOnItemCard(ItemJournalLine: Record "Item Journal Line"; CommitIsSuppressed: Boolean)
    var
        BinContent: Record "Bin Content";
        InvtSetup: Record "Inventory Setup";
        ItemLoc: Record Item;
        UpdShelfQst: Label 'Do you want to update Shelf No. (Default Bin) of Item %1 from %2 to %3?';
    begin
        if ItemLoc.Get(ItemJournalLine."Item No.") then begin
            InvtSetup.Get();
            if (InvtSetup."HISUpdate Shelf No.") and
               (ItemLoc."Shelf No." <> ItemJournalLine."New Bin Code") and
               (ItemJournalLine."New Bin Code" <> '')
            then
                if StrPos(ItemJournalLine."New Bin Code", InvtSetup.HISLocationFilterShelfUpdate) = 0 then
                    // TODO DaKo : Abfrage notwendig?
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
    end;
}
