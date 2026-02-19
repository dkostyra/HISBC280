report 50276 "HISUpdate Advance Chain No."
{
    Caption = 'Update Advance Chain No.';
    ProcessingOnly = true;
    UsageCategory = Tasks;
    ApplicationArea = All;

    dataset
    {
        dataitem(AdvanceJobLedgerEntry; KVSADVAdvanceJobLedgerEntry)
        {
            RequestFilterFields = "Entry No.", "Document No.", "Posting Date", "Job No.";

            trigger OnPreDataItem()
            begin
                TotalRecords := AdvanceJobLedgerEntry.Count;
                RecordsProcessed := 0;
                RecordsUpdated := 0;
                RecordsSkipped := 0;
                RecordsWithErrors := 0;
                if TotalRecords > 0 then
                    Factor := 9999 / TotalRecords;
            end;

            trigger OnAfterGetRecord()
            var
                AdvanceChainNo: Integer;
            begin
                RecordsProcessed += 1;
                // Determine Advance Chain No. based on the logic
                if DetermineAdvanceChainNo(AdvanceJobLedgerEntry, AdvanceChainNo) then begin
                    if AdvanceChainNo <> "Advance Chain No." then begin
                        AdvanceJobLedgerEntry.Validate("Advance Chain No.", AdvanceChainNo);
                        AdvanceJobLedgerEntry.Modify(false);
                        RecordsUpdated += 1;
                    end else
                        RecordsSkipped += 1;
                end else begin
                    if ShowErrors then
                        LogError(AdvanceJobLedgerEntry);
                    RecordsWithErrors += 1;
                end;

                if GuiAllowed then
                    if (RecordsProcessed mod 100 = 0) or (RecordsProcessed = 1) then
                        Dialog.Update(1, (Factor * RecordsProcessed) DIV 1);
            end;

            trigger OnPostDataItem()
            begin
                if GuiAllowed then
                    Dialog.Close();

                Message(CompletionMsg, RecordsProcessed, RecordsUpdated, RecordsSkipped, RecordsWithErrors);
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(ShowErrorsControl; ShowErrors)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Errors';
                        ToolTip = 'Specifies whether to show error messages for entries where the Advance Chain No. could not be determined.';
                    }
                }
            }
        }
    }

    trigger OnPreReport()
    begin
        if GuiAllowed then
            Dialog.Open(ProcessingMsg);
    end;

    var
        Dialog: Dialog;
        ShowErrors: Boolean;
        Factor: Decimal;
        TotalRecords: Integer;
        RecordsProcessed: Integer;
        RecordsUpdated: Integer;
        RecordsSkipped: Integer;
        RecordsWithErrors: Integer;
        ProcessingMsg: Label 'Processing Advance Job Ledger Entries...\\Progress: @1@@@@@@@', Comment = 'DE="Anzahlungsprojektposten werden verarbeitet...\\Fortschritt: @1@@@@@@@"';
        CompletionMsg: Label 'Processing completed.\Total records: %1\Updated: %2\Skipped: %3\Errors: %4', Comment = 'DE="Verarbeitung abgeschlossen.\Datensätze gesamt: %1\Aktualisiert: %2\Übersprungen: %3\Fehler: %4"';
        CouldNotDetermineErr: Label 'Could not determine Advance Chain No. for Entry No. %1, Document No. %2, Posting Date %3', Comment = 'DE="Anzahlungsstrangnummer konnte nicht ermittelt werden für Postennr. %1, Belegnr. %2, Buchungsdatum %3"';

    local procedure DetermineAdvanceChainNo(AdvJobLedgEntry: Record KVSADVAdvanceJobLedgerEntry; var AdvanceChainNo: Integer): Boolean
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        // Try to find corresponding Customer or Vendor Ledger Entry based on Document No. and Posting Date
        case AdvJobLedgEntry."Account Type" of
            AdvJobLedgEntry."Account Type"::Customer:
                if FindCustomerLedgerEntry(AdvJobLedgEntry, CustLedgerEntry) then
                    exit(GetAdvanceChainNoFromCustLedgerEntry(CustLedgerEntry, AdvanceChainNo));
            AdvJobLedgEntry."Account Type"::Vendor:
                if FindVendorLedgerEntry(AdvJobLedgEntry, VendorLedgerEntry) then
                    exit(GetAdvanceChainNoFromVendorLedgerEntry(VendorLedgerEntry, AdvanceChainNo));
        end;

        exit(false);
    end;

    local procedure FindCustomerLedgerEntry(AdvJobLedgEntry: Record KVSADVAdvanceJobLedgerEntry; var CustLedgerEntry: Record "Cust. Ledger Entry"): Boolean
    begin
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("Customer No.", AdvJobLedgEntry."Cust./Vendor No.");
        CustLedgerEntry.SetRange("Document No.", AdvJobLedgEntry."Document No.");
        CustLedgerEntry.SetRange("Posting Date", AdvJobLedgEntry."Posting Date");
        if CustLedgerEntry.Count > 1 then
            CustLedgerEntry.SetRange("Dimension Set ID", AdvJobLedgEntry."Dimension Set ID");
        exit(CustLedgerEntry.FindFirst());
    end;

    local procedure FindVendorLedgerEntry(AdvJobLedgEntry: Record KVSADVAdvanceJobLedgerEntry; var VendorLedgerEntry: Record "Vendor Ledger Entry"): Boolean
    begin
        VendorLedgerEntry.Reset();
        VendorLedgerEntry.SetRange("Vendor No.", AdvJobLedgEntry."Cust./Vendor No.");
        VendorLedgerEntry.SetRange("Document No.", AdvJobLedgEntry."Document No.");
        VendorLedgerEntry.SetRange("Posting Date", AdvJobLedgEntry."Posting Date");
        if VendorLedgerEntry.Count > 1 then
            VendorLedgerEntry.SetRange("Dimension Set ID", AdvJobLedgEntry."Dimension Set ID");
        exit(VendorLedgerEntry.FindFirst());
    end;

    local procedure GetAdvanceChainNoFromCustLedgerEntry(CustLedgerEntry: Record "Cust. Ledger Entry"; var AdvanceChainNo: Integer): Boolean
    begin
        // Check if it's an Advance Invoice or Advance Credit Memo
        if CustLedgerEntry."KVSADVAdvance Document Type" in [
            CustLedgerEntry."KVSADVAdvance Document Type"::AdvInvoice,
            CustLedgerEntry."KVSADVAdvance Document Type"::"AdvCredit Memo", CustLedgerEntry."KVSADVAdvance Document Type"::"AdvClos. Credit Memo"]
        then begin
            AdvanceChainNo := CustLedgerEntry."KVSADVAdvance Chain No.";
            exit(AdvanceChainNo <> 0);
        end;

        // Check if it's a Final Invoice (Closing Invoice)
        if (CustLedgerEntry."KVSADVAdvance Document Type" = CustLedgerEntry."KVSADVAdvance Document Type"::" ") and (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Invoice) then
            exit(GetAdvanceChainNoFromSalesInvoiceLines(CustLedgerEntry."Document No.", AdvanceChainNo, CustLedgerEntry."Posting Date"));

        // Check if it's a Payment
        if CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Payment then
            exit(GetAdvanceChainNoFromAppliedInvoice(CustLedgerEntry, AdvanceChainNo, AdvanceJobLedgerEntry."Cust./Vendor No."));

        exit(false);
    end;

    local procedure GetAdvanceChainNoFromVendorLedgerEntry(VendorLedgerEntry: Record "Vendor Ledger Entry"; var AdvanceChainNo: Integer): Boolean
    begin
        // Check if it's an Advance Invoice or Advance Credit Memo
        if VendorLedgerEntry."KVSADVAdvance Document Type" in [
            VendorLedgerEntry."KVSADVAdvance Document Type"::AdvInvoice,
            VendorLedgerEntry."KVSADVAdvance Document Type"::"AdvCredit Memo",
            VendorLedgerEntry."KVSADVAdvance Document Type"::"AdvClos. Credit Memo"]
        then begin
            AdvanceChainNo := VendorLedgerEntry."KVSADVAdvance Chain No.";
            exit(AdvanceChainNo <> 0);
        end;

        // Check if it's a Final Invoice (Closing Invoice)
        if (VendorLedgerEntry."KVSADVAdvance Document Type" = VendorLedgerEntry."KVSADVAdvance Document Type"::" ") and (VendorLedgerEntry."Document Type" = VendorLedgerEntry."Document Type"::Invoice) then
            exit(GetAdvanceChainNoFromPurchInvoiceLines(VendorLedgerEntry."Document No.", AdvanceChainNo, VendorLedgerEntry."Posting Date"));

        // Check for applied entry
        if VendorLedgerEntry."Document Type" = VendorLedgerEntry."Document Type"::Payment then
            exit(GetAdvanceChainNoFromAppliedVendorInvoice(VendorLedgerEntry, AdvanceChainNo, AdvanceJobLedgerEntry."Cust./Vendor No."));

        exit(false);
    end;

    local procedure GetAdvanceChainNoFromSalesInvoiceLines(DocumentNo: Code[20]; var AdvanceChainNo: Integer; PostingDate: Date): Boolean
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        // Get Advance Chain No. from posted Sales Invoice Lines
        SalesInvoiceLine.SetRange("Document No.", DocumentNo);
        SalesInvoiceLine.SetRange("Posting Date", PostingDate);
        SalesInvoiceLine.SetFilter("KVSADVAdvance Chain No.", '<>%1', 0);
        if SalesInvoiceLine.FindFirst() then begin
            AdvanceChainNo := SalesInvoiceLine."KVSADVAdvance Chain No.";
            exit(true);
        end;
        exit(false);
    end;

    local procedure GetAdvanceChainNoFromPurchInvoiceLines(DocumentNo: Code[20]; var AdvanceChainNo: Integer; PostingDate: Date): Boolean
    var
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        // Get Advance Chain No. from posted Purchase Invoice Lines
        PurchInvLine.SetRange("Document No.", DocumentNo);
        PurchInvLine.SetRange("Posting Date", PostingDate);
        PurchInvLine.SetFilter("KVSADVAdvance Chain No.", '<>%1', 0);
        if PurchInvLine.FindFirst() then begin
            AdvanceChainNo := PurchInvLine."KVSADVAdvance Chain No.";
            exit(true);
        end;

        exit(false);
    end;

    local procedure GetAdvanceChainNoFromAppliedInvoice(CustLedgerEntry: Record "Cust. Ledger Entry"; var AdvanceChainNo: Integer; CustNo: Code[20]): Boolean
    var
        FoundCustLedgEntry: Record "Cust. Ledger Entry";
    begin
        FindApplnEntriesDtldtLedgEntry(CustLedgerEntry."Entry No.", FoundCustLedgEntry);
        FoundCustLedgEntry.MarkedOnly(true);
        FoundCustLedgEntry.SetRange("Customer No.", CustNo);
        FoundCustLedgEntry.SetRange("Document Type", FoundCustLedgEntry."Document Type"::Invoice);
        if FoundCustLedgEntry.FindFirst() then
            AdvanceChainNo := FoundCustLedgEntry."KVSADVAdvance Chain No.";

        exit(AdvanceChainNo <> 0);
    end;


    local procedure GetAdvanceChainNoFromAppliedVendorInvoice(VendorLedgerEntry: Record "Vendor Ledger Entry"; var AdvanceChainNo: Integer; VendorNo: Code[20]): Boolean
    var
        FoundVendLedgEntry: Record "Vendor Ledger Entry";
    begin
        FindApplnEntriesDtldtVendLedgEntry(VendorLedgerEntry."Entry No.", FoundVendLedgEntry);
        FoundVendLedgEntry.MarkedOnly(true);
        FoundVendLedgEntry.SetRange("Vendor No.", VendorNo);
        FoundVendLedgEntry.SetRange("Document Type", FoundVendLedgEntry."Document Type"::Invoice);
        if FoundVendLedgEntry.FindFirst() then
            AdvanceChainNo := FoundVendLedgEntry."KVSADVAdvance Chain No.";

        exit(AdvanceChainNo <> 0);
    end;

    local procedure FindApplnEntriesDtldtVendLedgEntry(VendorLedgerEntryNo: Integer; var FoundLedgerEntries: Record "Vendor Ledger Entry")
    var
        DtldVendLedgEntry1: Record "Detailed Vendor Ledg. Entry";
        DtldVendLedgEntry2: Record "Detailed Vendor Ledg. Entry";
    begin
        DtldVendLedgEntry1.SetCurrentKey("Vendor Ledger Entry No.");
        DtldVendLedgEntry1.SetRange("Vendor Ledger Entry No.", VendorLedgerEntryNo);
        DtldVendLedgEntry1.SetRange(Unapplied, false);
        if DtldVendLedgEntry1.Find('-') then
            repeat
                if DtldVendLedgEntry1."Vendor Ledger Entry No." =
                   DtldVendLedgEntry1."Applied Vend. Ledger Entry No."
                then begin
                    DtldVendLedgEntry2.Init();
                    DtldVendLedgEntry2.SetCurrentKey("Applied Vend. Ledger Entry No.", "Entry Type");
                    DtldVendLedgEntry2.SetRange(
                      "Applied Vend. Ledger Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                    DtldVendLedgEntry2.SetRange("Entry Type", DtldVendLedgEntry2."Entry Type"::Application);
                    DtldVendLedgEntry2.SetRange(Unapplied, false);
                    if DtldVendLedgEntry2.Find('-') then
                        repeat
                            if DtldVendLedgEntry2."Vendor Ledger Entry No." <>
                               DtldVendLedgEntry2."Applied Vend. Ledger Entry No."
                            then begin
                                FoundLedgerEntries.SetCurrentKey("Entry No.");
                                FoundLedgerEntries.SetRange("Entry No.", DtldVendLedgEntry2."Vendor Ledger Entry No.");
                                if FoundLedgerEntries.Find('-') then
                                    FoundLedgerEntries.Mark(true);
                            end;
                        until DtldVendLedgEntry2.Next() = 0;
                end else begin
                    FoundLedgerEntries.SetCurrentKey("Entry No.");
                    FoundLedgerEntries.SetRange("Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                    if FoundLedgerEntries.Find('-') then
                        FoundLedgerEntries.Mark(true);
                end;
            until DtldVendLedgEntry1.Next() = 0;
    end;

    local procedure FindApplnEntriesDtldtLedgEntry(CustLedgerEntryNo: Integer; var FoundLedgerEntries: Record "Cust. Ledger Entry")
    var
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
    begin
        DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
        DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CustLedgerEntryNo);
        DtldCustLedgEntry1.SetRange(Unapplied, false);
        if DtldCustLedgEntry1.Find('-') then
            repeat
                if DtldCustLedgEntry1."Cust. Ledger Entry No." =
                   DtldCustLedgEntry1."Applied Cust. Ledger Entry No."
                then begin
                    DtldCustLedgEntry2.Init();
                    DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                    DtldCustLedgEntry2.SetRange(
                      "Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
                    DtldCustLedgEntry2.SetRange(Unapplied, false);
                    if DtldCustLedgEntry2.Find('-') then
                        repeat
                            if DtldCustLedgEntry2."Cust. Ledger Entry No." <>
                               DtldCustLedgEntry2."Applied Cust. Ledger Entry No."
                            then begin
                                FoundLedgerEntries.SetCurrentKey("Entry No.");
                                FoundLedgerEntries.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                if FoundLedgerEntries.Find('-') then
                                    FoundLedgerEntries.Mark(true);
                            end;
                        until DtldCustLedgEntry2.Next() = 0;
                end else begin
                    FoundLedgerEntries.SetCurrentKey("Entry No.");
                    FoundLedgerEntries.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    if FoundLedgerEntries.Find('-') then
                        FoundLedgerEntries.Mark(true);
                end;
            until DtldCustLedgEntry1.Next() = 0;
    end;

    local procedure LogError(AdvJobLedgEntry: Record KVSADVAdvanceJobLedgerEntry)
    begin
        Error(CouldNotDetermineErr,
            AdvJobLedgEntry."Entry No.",
            AdvJobLedgEntry."Document No.",
            AdvJobLedgEntry."Posting Date");
    end;
}
