codeunit 50602 "HISTMP Item ledger Entry Corr"
{
    Permissions = tabledata "Item Ledger Entry" = rm,
                  tabledata "Value Entry" = rm,
                  tabledata "Item Application Entry" = rmd;

    trigger OnRun()
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
    begin
        if (UserId <> 'AD-HAC\HIATR') and (UserId <> 'AD-HAC\HIADK') and (UserId <> 'AD-HAC\HIX272') then
            Error('Keine Berechtigung zur Ausführung der Funktion');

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
    end;

    procedure PurchItemApplyCorr(ItemLedgerEntryFilter: record "Item Ledger Entry")
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        Item: Record Item;
        ItemApplicationEntry: Record "Item Application Entry";
        ItemApplicationEntryDel: Record "Item Application Entry";
        ItemApplicationEntryDel2: Record "Item Application Entry";
        ItemLedgEntryCorr: Record "Item Ledger Entry";
        HISItemLedfEntryCorr: Record "HISItem Ledger Entry Corr.";
        HISItemApplEntryCorr: Record "HISItem Appl. Entry Corr.";
        ItemLedgCorrLabel: Label 'Posten Restmenge %1, Status offen: %2';
    begin
        if (UserId <> 'AD-HAC\HIATR') and (UserId <> 'AD-HAC\HIADK') and (UserId <> 'AD-HAC\HIX272') then
            Error('Keine Berechtigung zur Ausführung der Funktion');

        if confirm('Möchten Sie die Ausgleichsposten des Artikelposten %1 korrigieren?', false, ItemLedgerEntryFilter."Entry No.") then begin
            if (ItemLedgerEntryFilter."Entry Type" <> ItemLedgerEntryFilter."Entry Type"::Purchase) or
               (ItemLedgerEntryFilter."Entry No." < 390085) or
               (ItemLedgerEntryFilter.Quantity > 0) or
               (ItemLedgerEntryFilter."Document Type" <> ItemLedgerEntryFilter."Document Type"::"Purchase Receipt")
            then
                Error('Posten kann nicht korrigiert werden, Kriterien dafür sind nicht erfüllt');

            // immer nur für den aktuellen Datensatz ausführen
            //ItemLedgEntry.setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
            //ItemLedgEntry.SetFilter("Entry No.", '>%1', 390085);
            //ItemLedgEntry.SetFilter(Quantity, '<%1', 0);
            //ItemLedgEntry.SetRange("Document Type", ItemLedgEntry."Document Type"::"Purchase Receipt");
            //if ItemLedgEntry.FindFirst() then begin
            Item.get(ItemLedgerEntryFilter."Item No.");
            ItemLedgEntry.Get(ItemLedgerEntryFilter."Entry No.");
            if Item.Type = Item.Type::Inventory then
                // Fall 1: Artikelposten ist ausgeglichen
                if ItemLedgEntry."Remaining Quantity" = 0 then begin
                    ItemApplicationEntry.Reset();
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

                                    // Artikelposten sichern
                                    HISItemLedfEntryCorr.Init();
                                    HISItemLedfEntryCorr.TransferFields(ItemLedgEntryCorr);
                                    HISItemLedfEntryCorr."HISCorrection Description" := Strsubstno(ItemLedgCorrLabel, ItemLedgEntryCorr."Remaining Quantity" + (-ItemApplicationEntryDel.Quantity), true);
                                    if HISItemLedfEntryCorr.Insert() then;

                                    ItemLedgEntryCorr."Remaining Quantity" := ItemLedgEntryCorr."Remaining Quantity" + (-ItemApplicationEntryDel.Quantity);
                                    ItemLedgEntryCorr.Open := (ItemLedgEntryCorr."Remaining Quantity" <> 0);
                                    ItemLedgEntryCorr.Modify();

                                    // Ausgleichsposten sichern
                                    HISItemApplEntryCorr.Init();
                                    HISItemApplEntryCorr.TransferFields(ItemApplicationEntryDel);
                                    HISItemLedfEntryCorr."HISCorrection Description" := 'Posten gelöscht';
                                    HISItemApplEntryCorr.Insert();

                                    ItemApplicationEntryDel2.get(ItemApplicationEntryDel."Entry No.");
                                    ItemApplicationEntryDel2.Delete();

                                until ItemApplicationEntryDel.Next() = 0;
                        end;
                    end;
                end else begin
                    // Fall 2: Posten ist nicht geschlossen
                    ItemApplicationEntry.Reset();
                    ItemApplicationEntry.Setrange("Outbound Item Entry No.", ItemLedgerEntryFilter."Entry No.");
                    if ItemApplicationEntry.FindFirst() then begin
                        if ItemApplicationEntry.Count() <> 1 then
                            error('Mehr als 1 Ausgleichposten Artikel %1, Artikelposten %2', ItemLedgEntry."Item No.", ItemLedgEntry."Entry No.");

                        // Artikelposten sichern
                        HISItemLedfEntryCorr.Init();
                        HISItemLedfEntryCorr.TransferFields(ItemLedgEntry);
                        HISItemLedfEntryCorr."HISCorrection Description" := Strsubstno(ItemLedgCorrLabel, 0, false);
                        if HISItemLedfEntryCorr.Insert() then;

                        ItemLedgEntry."Remaining Quantity" := ItemLedgEntry.Quantity - (ItemApplicationEntry.Quantity);
                        ItemLedgEntry.Open := (ItemLedgEntry."Remaining Quantity" <> 0);
                        ItemLedgEntry.Modify();
                    end;
                end;
        end;
    end;
}
