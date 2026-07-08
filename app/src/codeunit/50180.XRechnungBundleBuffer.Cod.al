codeunit 50180 HISXRechnungBundleBuffer
{
    SingleInstance = true;

    var
        TempSuppressedSNCXXRechnungLine: Record "SNCX XRechnung Line" temporary;
        TempExportVATAmountLine: Record "SNCX VAT Amount Line" temporary;
        BundleProcessed: Boolean;

    // Reset all per-document state. The Sievers export processes all lines first and raises
    // OnBeforeInsertXRechnungHeader afterwards, so this is called at the end of the header event
    // (after ApplyDocumentTotals) to start the next document clean.
    procedure ClearDocument()
    begin
        ClearSuppressedLines();
        TempExportVATAmountLine.Reset();
        TempExportVATAmountLine.DeleteAll();
        BundleProcessed := false;
    end;

    procedure ClearSuppressedLines()
    begin
        TempSuppressedSNCXXRechnungLine.Reset();
        TempSuppressedSNCXXRechnungLine.DeleteAll();
    end;

    procedure SuppressLine(SNCXXRechnungLine: Record "SNCX XRechnung Line"; var InsertLine: Boolean)
    begin
        TempSuppressedSNCXXRechnungLine := SNCXXRechnungLine;
        if TempSuppressedSNCXXRechnungLine.Insert(false) then;
        InsertLine := false;
        // a component was suppressed -> this document contains a bundle we act on
        BundleProcessed := true;
    end;

    procedure ApplyBundleSum(var SNCXXRechnungLine: Record "SNCX XRechnung Line"; TotalingFilter: Text; var InsertLine: Boolean)
    var
        VATSourceFound: Boolean;
    begin
        if TotalingFilter = '' then
            exit;

        // aggregate exactly the lines that were suppressed for this bundle,
        // so the XML totals and VAT breakdown stay unchanged
        TempSuppressedSNCXXRechnungLine.Reset();
        TempSuppressedSNCXXRechnungLine.SetRange("Document Type", SNCXXRechnungLine."Document Type");
        TempSuppressedSNCXXRechnungLine.SetRange("Document No.", SNCXXRechnungLine."Document No.");
        TempSuppressedSNCXXRechnungLine.SetFilter("Line No.", TotalingFilter);
        if not TempSuppressedSNCXXRechnungLine.FindSet() then
            exit;

        repeat
            SNCXXRechnungLine."Net Line Amount" += TempSuppressedSNCXXRechnungLine."Net Line Amount";
            SNCXXRechnungLine."Gross Line Amount" += TempSuppressedSNCXXRechnungLine."Gross Line Amount";
            SNCXXRechnungLine."Line Amount" += TempSuppressedSNCXXRechnungLine."Line Amount";
            SNCXXRechnungLine.Amount += TempSuppressedSNCXXRechnungLine.Amount;
            SNCXXRechnungLine."Amount Including VAT" += TempSuppressedSNCXXRechnungLine."Amount Including VAT";
            SNCXXRechnungLine."VAT Amount" += TempSuppressedSNCXXRechnungLine."VAT Amount";
            SNCXXRechnungLine."VAT Base Amount" += TempSuppressedSNCXXRechnungLine."VAT Base Amount";
            SNCXXRechnungLine."Inv. Discount Amount" += TempSuppressedSNCXXRechnungLine."Inv. Discount Amount";
            if not VATSourceFound and (TempSuppressedSNCXXRechnungLine."Amount Including VAT" <> 0) then begin
                SNCXXRechnungLine."VAT %" := TempSuppressedSNCXXRechnungLine."VAT %";
                SNCXXRechnungLine."VAT Calculation Type" := TempSuppressedSNCXXRechnungLine."VAT Calculation Type";
                SNCXXRechnungLine."VAT Bus. Posting Group" := TempSuppressedSNCXXRechnungLine."VAT Bus. Posting Group";
                SNCXXRechnungLine."VAT Prod. Posting Group" := TempSuppressedSNCXXRechnungLine."VAT Prod. Posting Group";
                SNCXXRechnungLine."Tax Group Code" := TempSuppressedSNCXXRechnungLine."Tax Group Code";
                // "Tax Category" (field 65) drives cac:ClassifiedTaxCategory/ID in the XML; without it the
                // sum line keeps the subtotal line's default 'E' (exempt) and would export as E / 0 %
                SNCXXRechnungLine."Tax Category" := TempSuppressedSNCXXRechnungLine."Tax Category";
                SNCXXRechnungLine."Allow Invoice Disc." := TempSuppressedSNCXXRechnungLine."Allow Invoice Disc.";
                VATSourceFound := true;
            end;
        until TempSuppressedSNCXXRechnungLine.Next() = 0;
        TempSuppressedSNCXXRechnungLine.DeleteAll();

        if not VATSourceFound then
            exit;

        // bundle sum as one line with quantity 1, discounts are already part of the aggregated amounts
        SNCXXRechnungLine.Quantity := 1;
        SNCXXRechnungLine."Net Unit Price" := SNCXXRechnungLine."Net Line Amount";
        SNCXXRechnungLine."Gross Unit Price" := SNCXXRechnungLine."Gross Line Amount";
        SNCXXRechnungLine."Unit Price" := SNCXXRechnungLine."Line Amount";
        SNCXXRechnungLine."Line Discount Amount" := 0;
        SNCXXRechnungLine."Discount Amount" := 0;
        InsertLine := true;
        BundleProcessed := true;
    end;

    // Accumulate every line that is actually exported (bundle sum lines and untouched normal lines)
    // into a VAT breakdown keyed by tax category + rate. Sievers builds the document totals from a
    // separate VAT Amount Line buffer that does not see our suppressed/aggregated lines, so we
    // rebuild that buffer from what we really export to keep lines and totals consistent (EN16931).
    procedure RegisterExportedLine(SNCXXRechnungLine: Record "SNCX XRechnung Line")
    var
        VATIdentifier: Code[20];
    begin
        VATIdentifier := CopyStr(SNCXXRechnungLine."Tax Category" + Format(SNCXXRechnungLine."VAT %"), 1, MaxStrLen(VATIdentifier));
        TempExportVATAmountLine.Reset();
        TempExportVATAmountLine.SetRange("VAT Identifier", VATIdentifier);
        if not TempExportVATAmountLine.FindFirst() then begin
            TempExportVATAmountLine.Init();
            TempExportVATAmountLine."VAT Identifier" := VATIdentifier;
            TempExportVATAmountLine."VAT Calculation Type" := SNCXXRechnungLine."VAT Calculation Type";
            TempExportVATAmountLine."Tax Group Code" := SNCXXRechnungLine."Tax Group Code";
            TempExportVATAmountLine.Positive := true;
            TempExportVATAmountLine."VAT %" := SNCXXRechnungLine."VAT %";
            TempExportVATAmountLine."Tax Category" := SNCXXRechnungLine."Tax Category";
            TempExportVATAmountLine.Insert();
        end;
        TempExportVATAmountLine."VAT Base" += SNCXXRechnungLine."VAT Base Amount";
        TempExportVATAmountLine."Line Amount" += SNCXXRechnungLine."Net Line Amount";
        TempExportVATAmountLine."VAT Amount" += SNCXXRechnungLine."VAT Amount";
        TempExportVATAmountLine."Amount Including VAT" += SNCXXRechnungLine."Amount Including VAT";
        TempExportVATAmountLine.Modify();
    end;

    // Rebuild the Sievers VAT Amount Line buffer and the header total fields from the exported lines.
    // Only runs when a bundle was actually suppressed/aggregated in this document; documents without
    // bundles keep Sievers' own totals completely untouched.
    procedure ApplyDocumentTotals(var SNCXXRechnungHeader: Record "SNCX XRechnung Header"; var TempSNCXVATAmountLine: Record "SNCX VAT Amount Line" temporary)
    var
        NetTotal: Decimal;
        VATTotal: Decimal;
        CategoryVATAmount: Decimal;
    begin
        if not BundleProcessed then
            exit;
        if TempExportVATAmountLine.IsEmpty() then
            exit;

        TempSNCXVATAmountLine.Reset();
        TempSNCXVATAmountLine.DeleteAll();

        TempExportVATAmountLine.Reset();
        TempExportVATAmountLine.FindSet();
        repeat
            // VAT per category recomputed from base * rate so the TaxSubtotal satisfies BR-CO-17
            CategoryVATAmount := Round(TempExportVATAmountLine."VAT Base" * TempExportVATAmountLine."VAT %" / 100, 0.01);

            TempSNCXVATAmountLine := TempExportVATAmountLine;
            TempSNCXVATAmountLine."VAT Amount" := CategoryVATAmount;
            TempSNCXVATAmountLine."Amount Including VAT" := TempExportVATAmountLine."VAT Base" + CategoryVATAmount;
            TempSNCXVATAmountLine."Calculated VAT Amount" := CategoryVATAmount;
            TempSNCXVATAmountLine.Insert();

            NetTotal += TempExportVATAmountLine."VAT Base";
            VATTotal += CategoryVATAmount;
        until TempExportVATAmountLine.Next() = 0;

        // set both the net- and gross-representing header fields so we do not depend on which one
        // Sievers maps onto each cac:LegalMonetaryTotal element
        SNCXXRechnungHeader."Net Line Amount" := NetTotal;
        SNCXXRechnungHeader."Net Total Amount" := NetTotal;
        SNCXXRechnungHeader."Net Total Amount wo. Charge" := NetTotal;
        SNCXXRechnungHeader."VAT Amount" := VATTotal;
        SNCXXRechnungHeader."Gross Line Amount" := NetTotal + VATTotal;
        SNCXXRechnungHeader."Gross Total Amount" := NetTotal + VATTotal;
        SNCXXRechnungHeader."Total Amount" := NetTotal + VATTotal;
    end;
}
