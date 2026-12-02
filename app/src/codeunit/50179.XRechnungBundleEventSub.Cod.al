codeunit 50179 HISXRechnungBundleEventSub
{
    var
        HISXRechnungBundleBuffer: Codeunit HISXRechnungBundleBuffer;

    // Sales Invoice

    // Sievers processes all lines first and raises OnBeforeInsertXRechnungHeader afterwards, so at this
    // point every exported line has been registered and we can rebuild the document totals / VAT breakdown.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"SNCX XRechnung Sales Invoice", OnBeforeInsertXRechnungHeader, '', false, false)]
    local procedure OnBeforeInsertXRechnungHeaderSalesInvoice(var SNCXXRechnungHeader: Record "SNCX XRechnung Header"; SalesInvoiceHeader: Record "Sales Invoice Header"; var TempSNCXVATAmountLine: Record "SNCX VAT Amount Line" temporary)
    begin
        HISXRechnungBundleBuffer.ApplyDocumentTotals(SNCXXRechnungHeader, TempSNCXVATAmountLine);
        HISXRechnungBundleBuffer.ClearDocument();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"SNCX XRechnung Sales Invoice", OnBeforeInsertXRechnungLine, '', false, false)]
    local procedure OnBeforeInsertXRechnungLineSalesInvoice(var SNCXXRechnungLine: Record "SNCX XRechnung Line"; ZeroAmount: Boolean; var InsertLine: Boolean; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceLine: Record "Sales Invoice Line")
    begin
        HandleSalesInvoiceLine(SNCXXRechnungLine, SalesInvoiceLine, InsertLine);

        // record what actually goes into the XML, so the header event can rebuild consistent totals
        if InsertLine then
            HISXRechnungBundleBuffer.RegisterExportedLine(SNCXXRechnungLine);
    end;

    local procedure HandleSalesInvoiceLine(var SNCXXRechnungLine: Record "SNCX XRechnung Line"; SalesInvoiceLine: Record "Sales Invoice Line"; var InsertLine: Boolean)
    var
        BundleEndSalesInvoiceLine: Record "Sales Invoice Line";
    begin
        // the source line is passed by the event, so bundle membership is decided purely from the
        // document structure (type/indentation/totaling) - no fragile description matching needed
        if SalesInvoiceLine."Document No." = '' then
            exit;

        if IsBundleSumSalesInvoiceLine(SalesInvoiceLine) then begin
            if SalesInvoiceBundleHasUniformVAT(SalesInvoiceLine) then
                HISXRechnungBundleBuffer.ApplyBundleSum(SNCXXRechnungLine, SalesInvoiceLine.KVSKBATotaling, InsertLine);
            exit;
        end;

        if not FindBundleEndSalesInvoiceLine(SalesInvoiceLine, BundleEndSalesInvoiceLine) then
            exit;

        if not SalesInvoiceBundleHasUniformVAT(BundleEndSalesInvoiceLine) then
            exit;

        HISXRechnungBundleBuffer.SuppressLine(SNCXXRechnungLine, InsertLine);
    end;

    local procedure IsBundleSumSalesInvoiceLine(SalesInvoiceLine: Record "Sales Invoice Line"): Boolean
    var
        BundleSalesInvoiceLine: Record "Sales Invoice Line";
    begin
        if SalesInvoiceLine.Type <> SalesInvoiceLine.Type::KVSKBAEndSubtotalBundle then
            exit(false);

        // opening line of the structure, see HISMasterDocReportMgt.GetSalesLinePositionNo
        BundleSalesInvoiceLine.SetRange("Document No.", SalesInvoiceLine."Document No.");
        BundleSalesInvoiceLine.SetFilter("Line No.", '<%1', SalesInvoiceLine."Line No.");
        BundleSalesInvoiceLine.SetRange(KVSKBAIndentation, SalesInvoiceLine.KVSKBAIndentation);
        BundleSalesInvoiceLine.SetFilter(Type, '%1|%2', BundleSalesInvoiceLine.Type::KVSKBABundle, BundleSalesInvoiceLine.Type::KVSKBASubtotal);
        if not BundleSalesInvoiceLine.FindLast() then
            exit(false);
        exit(BundleSalesInvoiceLine.Type = BundleSalesInvoiceLine.Type::KVSKBABundle);
    end;

    local procedure FindBundleEndSalesInvoiceLine(SalesInvoiceLine: Record "Sales Invoice Line"; var BundleEndSalesInvoiceLine: Record "Sales Invoice Line"): Boolean
    var
        BundleSalesInvoiceLine: Record "Sales Invoice Line";
        BundleFound: Boolean;
    begin
        // line belongs to a bundle if the first structure line above it is a bundle line,
        // same logic as HideBundleComponent in HISSalesInvoiceEventSub
        BundleSalesInvoiceLine.SetRange("Document No.", SalesInvoiceLine."Document No.");
        BundleSalesInvoiceLine.SetFilter("Line No.", '<=%1', SalesInvoiceLine."Line No.");
        if not BundleSalesInvoiceLine.FindLast() then
            exit(false);

        repeat
            if BundleSalesInvoiceLine.Type = BundleSalesInvoiceLine.Type::KVSKBABundle then
                BundleFound := true
            else
                if BundleSalesInvoiceLine.Type in [BundleSalesInvoiceLine.Type::KVSKBAEndSubtotalBundle, BundleSalesInvoiceLine.Type::KVSKBASubtotal] then
                    exit(false);

        until BundleFound or (BundleSalesInvoiceLine.Next(-1) = 0);
        if not BundleFound then
            exit(false);

        BundleEndSalesInvoiceLine.SetRange("Document No.", BundleSalesInvoiceLine."Document No.");
        BundleEndSalesInvoiceLine.SetFilter("Line No.", '>%1', BundleSalesInvoiceLine."Line No.");
        BundleEndSalesInvoiceLine.SetRange(KVSKBAIndentation, BundleSalesInvoiceLine.KVSKBAIndentation);
        BundleEndSalesInvoiceLine.SetRange(Type, BundleEndSalesInvoiceLine.Type::KVSKBAEndSubtotalBundle);
        exit(BundleEndSalesInvoiceLine.FindFirst());
    end;

    local procedure SalesInvoiceBundleHasUniformVAT(BundleEndSalesInvoiceLine: Record "Sales Invoice Line"): Boolean
    var
        ComponentSalesInvoiceLine: Record "Sales Invoice Line";
        FirstComponentSalesInvoiceLine: Record "Sales Invoice Line";
    begin
        if BundleEndSalesInvoiceLine.KVSKBATotaling = '' then
            exit(false);

        ComponentSalesInvoiceLine.SetRange("Document No.", BundleEndSalesInvoiceLine."Document No.");
        ComponentSalesInvoiceLine.SetFilter("Line No.", BundleEndSalesInvoiceLine.KVSKBATotaling);
        ComponentSalesInvoiceLine.SetFilter("Amount Including VAT", '<>0');
        if ComponentSalesInvoiceLine.FindSet(false) then
            repeat
                if FirstComponentSalesInvoiceLine."Line No." = 0 then
                    FirstComponentSalesInvoiceLine := ComponentSalesInvoiceLine
                else
                    if (ComponentSalesInvoiceLine."VAT %" <> FirstComponentSalesInvoiceLine."VAT %") or
                       (ComponentSalesInvoiceLine."VAT Calculation Type" <> FirstComponentSalesInvoiceLine."VAT Calculation Type") or
                       (ComponentSalesInvoiceLine."VAT Bus. Posting Group" <> FirstComponentSalesInvoiceLine."VAT Bus. Posting Group") or
                       (ComponentSalesInvoiceLine."VAT Prod. Posting Group" <> FirstComponentSalesInvoiceLine."VAT Prod. Posting Group") or
                       (ComponentSalesInvoiceLine."Tax Group Code" <> FirstComponentSalesInvoiceLine."Tax Group Code")
                    then
                        exit(false);
            until ComponentSalesInvoiceLine.Next() = 0;
        exit(true);
    end;

    // Sales Credit Memo

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"SNCX XRechnung Sales Cr. Memo", OnBeforeInsertXRechnungHeader, '', false, false)]
    local procedure OnBeforeInsertXRechnungHeaderSalesCrMemo(var SNCXXRechnungHeader: Record "SNCX XRechnung Header"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var TempSNCXVATAmountLine: Record "SNCX VAT Amount Line" temporary)
    begin
        HISXRechnungBundleBuffer.ApplyDocumentTotals(SNCXXRechnungHeader, TempSNCXVATAmountLine);
        HISXRechnungBundleBuffer.ClearDocument();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"SNCX XRechnung Sales Cr. Memo", OnBeforeInsertXRechnungLine, '', false, false)]
    local procedure OnBeforeInsertXRechnungLineSalesCrMemo(var SNCXXRechnungLine: Record "SNCX XRechnung Line"; ZeroAmount: Boolean; var InsertLine: Boolean; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line")
    begin
        HandleSalesCrMemoLine(SNCXXRechnungLine, SalesCrMemoLine, InsertLine);

        if InsertLine then
            HISXRechnungBundleBuffer.RegisterExportedLine(SNCXXRechnungLine);
    end;

    local procedure HandleSalesCrMemoLine(var SNCXXRechnungLine: Record "SNCX XRechnung Line"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; var InsertLine: Boolean)
    var
        BundleEndSalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        if SalesCrMemoLine."Document No." = '' then
            exit;

        if IsBundleSumSalesCrMemoLine(SalesCrMemoLine) then begin
            if SalesCrMemoBundleHasUniformVAT(SalesCrMemoLine) then
                HISXRechnungBundleBuffer.ApplyBundleSum(SNCXXRechnungLine, SalesCrMemoLine.KVSKBATotaling, InsertLine);
            exit;
        end;

        if not FindBundleEndSalesCrMemoLine(SalesCrMemoLine, BundleEndSalesCrMemoLine) then
            exit;
        if not SalesCrMemoBundleHasUniformVAT(BundleEndSalesCrMemoLine) then
            exit;

        HISXRechnungBundleBuffer.SuppressLine(SNCXXRechnungLine, InsertLine);
    end;

    local procedure IsBundleSumSalesCrMemoLine(SalesCrMemoLine: Record "Sales Cr.Memo Line"): Boolean
    var
        BundleSalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        if SalesCrMemoLine.Type <> SalesCrMemoLine.Type::KVSKBAEndSubtotalBundle then
            exit(false);

        BundleSalesCrMemoLine.SetRange("Document No.", SalesCrMemoLine."Document No.");
        BundleSalesCrMemoLine.SetFilter("Line No.", '<%1', SalesCrMemoLine."Line No.");
        BundleSalesCrMemoLine.SetRange(KVSKBAIndentation, SalesCrMemoLine.KVSKBAIndentation);
        BundleSalesCrMemoLine.SetFilter(Type, '%1|%2', BundleSalesCrMemoLine.Type::KVSKBABundle, BundleSalesCrMemoLine.Type::KVSKBASubtotal);
        if not BundleSalesCrMemoLine.FindLast() then
            exit(false);
        exit(BundleSalesCrMemoLine.Type = BundleSalesCrMemoLine.Type::KVSKBABundle);
    end;

    local procedure FindBundleEndSalesCrMemoLine(SalesCrMemoLine: Record "Sales Cr.Memo Line"; var BundleEndSalesCrMemoLine: Record "Sales Cr.Memo Line"): Boolean
    var
        BundleSalesCrMemoLine: Record "Sales Cr.Memo Line";
        BundleFound: Boolean;
    begin
        BundleSalesCrMemoLine.SetRange("Document No.", SalesCrMemoLine."Document No.");
        BundleSalesCrMemoLine.SetFilter("Line No.", '<=%1', SalesCrMemoLine."Line No.");
        if not BundleSalesCrMemoLine.FindLast() then
            exit(false);
        repeat
            if BundleSalesCrMemoLine.Type = BundleSalesCrMemoLine.Type::KVSKBABundle then
                BundleFound := true
            else
                if BundleSalesCrMemoLine.Type in [BundleSalesCrMemoLine.Type::KVSKBAEndSubtotalBundle, BundleSalesCrMemoLine.Type::KVSKBASubtotal] then
                    exit(false);
        until BundleFound or (BundleSalesCrMemoLine.Next(-1) = 0);
        if not BundleFound then
            exit(false);

        BundleEndSalesCrMemoLine.SetRange("Document No.", BundleSalesCrMemoLine."Document No.");
        BundleEndSalesCrMemoLine.SetFilter("Line No.", '>%1', BundleSalesCrMemoLine."Line No.");
        BundleEndSalesCrMemoLine.SetRange(KVSKBAIndentation, BundleSalesCrMemoLine.KVSKBAIndentation);
        BundleEndSalesCrMemoLine.SetRange(Type, BundleEndSalesCrMemoLine.Type::KVSKBAEndSubtotalBundle);
        exit(BundleEndSalesCrMemoLine.FindFirst());
    end;

    local procedure SalesCrMemoBundleHasUniformVAT(BundleEndSalesCrMemoLine: Record "Sales Cr.Memo Line"): Boolean
    var
        ComponentSalesCrMemoLine: Record "Sales Cr.Memo Line";
        FirstComponentSalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        if BundleEndSalesCrMemoLine.KVSKBATotaling = '' then
            exit(false);

        ComponentSalesCrMemoLine.SetRange("Document No.", BundleEndSalesCrMemoLine."Document No.");
        ComponentSalesCrMemoLine.SetFilter("Line No.", BundleEndSalesCrMemoLine.KVSKBATotaling);
        ComponentSalesCrMemoLine.SetFilter("Amount Including VAT", '<>0');
        if ComponentSalesCrMemoLine.FindSet(false) then
            repeat
                if FirstComponentSalesCrMemoLine."Line No." = 0 then
                    FirstComponentSalesCrMemoLine := ComponentSalesCrMemoLine
                else
                    if (ComponentSalesCrMemoLine."VAT %" <> FirstComponentSalesCrMemoLine."VAT %") or
                       (ComponentSalesCrMemoLine."VAT Calculation Type" <> FirstComponentSalesCrMemoLine."VAT Calculation Type") or
                       (ComponentSalesCrMemoLine."VAT Bus. Posting Group" <> FirstComponentSalesCrMemoLine."VAT Bus. Posting Group") or
                       (ComponentSalesCrMemoLine."VAT Prod. Posting Group" <> FirstComponentSalesCrMemoLine."VAT Prod. Posting Group") or
                       (ComponentSalesCrMemoLine."Tax Group Code" <> FirstComponentSalesCrMemoLine."Tax Group Code")
                    then
                        exit(false);
            until ComponentSalesCrMemoLine.Next() = 0;
        exit(true);
    end;
}
