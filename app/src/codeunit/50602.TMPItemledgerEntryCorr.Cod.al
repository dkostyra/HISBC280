codeunit 50602 "HISTMP Item ledger Entry Corr "
{
    Permissions = tabledata "Item Ledger Entry" = rm,
                  tabledata "Value Entry" = rm;

    trigger OnRun()
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
    begin
        if confirm('Möchten Sie wirklich Artikel- und Wertposten ändern?', false) then begin
            // Artikelposten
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
        end;
    end;
}
