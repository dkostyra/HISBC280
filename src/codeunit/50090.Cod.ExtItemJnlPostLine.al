codeunit 50090 "HISExtItemJnlPostLine"
{
    [EventSubscriber(ObjectType::Codeunit, 23, OnAfterPostWhseJnlLine, '', false, false)]
    Local procedure UpdateBinCodeOnItemCard(ItemJournalLine: Record "Item Journal Line"; CommitIsSuppressed: Boolean)
    var
        ItemLoc: Record Item;
        InvtSetup: Record "Inventory Setup";
        UpdShelfQst: Label 'Do you want to update Shelf No. (Default Bin) of Item %1 from %2 to %3?';
        BinContent: Record "Bin Content";
    begin
        IF ItemLoc.GET(ItemJournalLine."Item No.") THEN BEGIN
            InvtSetup.GET();
            IF (InvtSetup."HISUpdate Shelf No.") AND
               (ItemLoc."Shelf No." <> ItemJournalLine."New Bin Code") AND
               (ItemJournalLine."New Bin Code" <> '')
            THEN BEGIN
                IF STRPOS(ItemJournalLine."New Bin Code", InvtSetup."HISLocation Filter Shelf Update") = 0 THEN BEGIN  // 002.HIS066.DAKO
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
        END;
    end;
}
