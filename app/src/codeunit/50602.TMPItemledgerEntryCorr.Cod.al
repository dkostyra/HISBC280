codeunit 50602 "HISTMP Item ledger Entry Corr "
{
    Permissions = tabledata "Item Ledger Entry" = rm,
                  tabledata "Value Entry" = rm,
                  tabledata "Item Application Entry" = rmd;

    trigger OnRun()
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
        Item: Record Item;
        ItemApplicationEntry: Record "Item Application Entry";
        ItemApplicationEntryDel: Record "Item Application Entry";
        ItemApplicationEntryDel2: Record "Item Application Entry";
        ItemLedgEntryCorr: Record "Item Ledger Entry";
        HISItemLedfEntryCorr: Record "HISItem Ledger Entry Corr.";
        HISItemApplEntryCorr: Record "HISItem Appl. Entry Corr.";
        ItemLedgCorrLabel: Label 'Posten Restmenge %1, Status offen: %2';
        ItemApplEntryCorrLabel: Label 'Posten gelöscht';
    begin
        if confirm('Möchten Sie Artikel- und Wertposten mit leeren Nummern ändern?', false) then begin
            // Artikelposten
            /* Bereits ausgeführt
            if ItemLedgEntry.Get(6321) then begin
                ItemLedgEntry."Item No." := '90413';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;
            if ItemLedgEntry.Get(21498) then begin
                ItemLedgEntry."Item No." := '90410';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;
            if ItemLedgEntry.Get(44797) then begin
                ItemLedgEntry."Item No." := '90414';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;
            if ItemLedgEntry.Get(44798) then begin
                ItemLedgEntry."Item No." := '90413';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;
            if ItemLedgEntry.Get(138531) then begin
                ItemLedgEntry."Item No." := '90404';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;
            */

            // Neue Änderungen
            if ItemLedgEntry.Get(142114) then begin
                ItemLedgEntry."Item No." := '90410';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(89271) then begin
                ItemLedgEntry."Item No." := '90410';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(55325) then begin
                ItemLedgEntry."Item No." := '90410';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(53845) then begin
                ItemLedgEntry."Item No." := '80058B';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;
            if ItemLedgEntry.Get(43799) then begin
                ItemLedgEntry."Item No." := '90413';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(43798) then begin
                ItemLedgEntry."Item No." := '90410';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(43797) then begin
                ItemLedgEntry."Item No." := '90404';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(35147) then begin
                ItemLedgEntry."Item No." := '90413';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(34162) then begin
                ItemLedgEntry."Item No." := '90413';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(10716) then begin
                ItemLedgEntry."Item No." := '90404';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(3154) then begin
                ItemLedgEntry."Item No." := '90414';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(3153) then begin
                ItemLedgEntry."Item No." := '90413';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(3151) then begin
                ItemLedgEntry."Item No." := '90410';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;

            if ItemLedgEntry.Get(3149) then begin
                ItemLedgEntry."Item No." := '90404';
                ItemLedgEntry.Modify(false);
                ValueEntry.setrange("Item Ledger Entry No.", ItemLedgEntry."Entry No.");
                if ValueEntry.FindSet() then begin
                    ValueEntry."Item No." := ItemLedgEntry."Item No.";
                    ValueEntry.Modify(false);
                end;
            end;
        end;

        if confirm('Möchten Sie die Ausgleichsposten der EK-Stornos korrigieren?', false) then begin
            ItemLedgEntry.setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
            ItemLedgEntry.SetFilter("Posting Date", '%1..', 20251001D);
            ItemLedgEntry.SetFilter(Quantity, '<%1', 0);
            ItemLedgEntry.SetRange("Document Type", ItemLedgEntry."Document Type"::"Purchase Receipt");
            if ItemLedgEntry.FindSet() then
                repeat
                    Item.get(ItemLedgEntry."Item No.");
                    if Item.Type = Item.Type::Inventory then
                        // Fall 1: Artikelposten ist ausgeglichen
                        if ItemLedgEntry."Remaining Quantity" = 0 then begin
                            ItemApplicationEntry.Setrange("Outbound Item Entry No.", ItemLedgEntry."Entry No.");
                            // Mehrere Ausgleichsposten vorhanden
                            if ItemApplicationEntry.Count > 1 then begin
                                ItemApplicationEntry.FindFirst();
                                if (ItemApplicationEntry.Quantity = ItemLedgEntry.Quantity) then begin
                                    ItemApplicationEntryDel.Setrange("Outbound Item Entry No.", ItemLedgEntry."Entry No.");
                                    ItemApplicationEntryDel.SetFilter("Entry No.", '>%1', ItemApplicationEntry."Entry No.");
                                    if ItemApplicationEntryDel.FindSet() then
                                        repeat
                                            ItemLedgEntryCorr.Get(ItemApplicationEntryDel."Inbound Item Entry No.");
                                            if ItemLedgEntryCorr."Remaining Quantity" = 0 then begin
                                                // Artikelposten sichern
                                                HISItemLedfEntryCorr.Init();
                                                HISItemLedfEntryCorr.TransferFields(ItemLedgEntryCorr);
                                                HISItemLedfEntryCorr."HISCorrection Description" := Strsubstno(ItemLedgCorrLabel, ItemApplicationEntryDel.Quantity, true);
                                                HISItemLedfEntryCorr.Insert();

                                                ItemLedgEntryCorr."Remaining Quantity" := ItemApplicationEntryDel.Quantity;
                                                ItemLedgEntryCorr.Open := true;
                                                ItemLedgEntryCorr.Modify();

                                                // Ausgleichsposten sichern
                                                HISItemApplEntryCorr.Init();
                                                HISItemApplEntryCorr.TransferFields(ItemApplicationEntryDel);
                                                HISItemLedfEntryCorr."HISCorrection Description" := ItemApplEntryCorrLabel;
                                                HISItemApplEntryCorr.Insert();

                                                ItemApplicationEntryDel2.get(ItemApplicationEntryDel."Entry No.");
                                                ItemApplicationEntryDel2.Delete();
                                            end;
                                        until ItemApplicationEntryDel.Next() = 0;
                                end;
                            end;
                        end else begin
                            // Fall 2: Posten ist nicht geschlossen
                            ItemApplicationEntry.Setrange("Outbound Item Entry No.", ItemLedgEntry."Entry No.");
                            if ItemApplicationEntry.Count() = 1 then begin
                                ItemApplicationEntry.FindFirst();
                                if ItemLedgEntryCorr.Get(ItemApplicationEntryDel."Inbound Item Entry No.") then
                                    if ItemLedgEntryCorr."Remaining Quantity" = ItemApplicationEntry.Quantity then begin
                                        // Artikelposten sichern
                                        HISItemLedfEntryCorr.Init();
                                        HISItemLedfEntryCorr.TransferFields(ItemLedgEntryCorr);
                                        HISItemLedfEntryCorr.Insert();

                                        ItemLedgEntryCorr."Remaining Quantity" := 0;
                                        ItemLedgEntryCorr.Open := false;
                                        ItemLedgEntryCorr.Modify();
                                    end;
                            end;
                        end;
                until ItemLedgEntry.Next() = 0;
        end;
    end;
}
