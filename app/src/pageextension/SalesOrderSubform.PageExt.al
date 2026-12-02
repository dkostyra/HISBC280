
// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-08-13  AnMa    200186999   Rückschreibung Verkaufsauftrag Korrekturgutschrift

pageextension 50024 HISSalesOrderSubform extends "Sales Order Subform"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2") { ApplicationArea = All; }
        }
        addafter("Blanket Order Line No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
    /*
actions
{
addlast(Processing)
{
    action(HISReactivateCancelledQuantity)
    {
        ApplicationArea = All;
        Caption = 'Reactivate Cancelled Quantity', comment = 'Stornierte Menge reaktivieren';
        Image = ReOpen;
        ToolTip = 'Reactivate the cancelled Quantity of the current sales line.', comment = 'Reaktiviert die stornierte Menge der aktuellen Verkaufszeile.';
        trigger OnAction()
        begin
            CurrPage.SaveRecord();

            ReactivateCancelledQuantity();

            CurrPage.Update(false);
        end;
    }
}
}
    */
    local procedure ReactivateCancelledQuantity()
    var
        NewSalesLine: Record "Sales Line";
        JobLedgEntryQty: Decimal;
        //ErrOutstandingQty: Label 'Outstanding Quantity must be 0 in line %1', Comment = 'Offene Menge muss 0 in Zeile sein.';
        ErrQtyShipInv: Label 'The line (%1) must be fully shipped and invoiced.', Comment = 'Die Zeile (%1) muss komplett geliefert und fakturiert sein.';
        CnfCopyLine: Label 'Do you want to reactivate the current cancelled line?', Comment = 'Möchten Sie die aktuelle, stornierte Zeile reaktivieren?';
        ErrNoQtyToReactivate: Label 'No quantity available to reactivate, Item %1, Job %2, To-Do No. %3', Comment = 'Keine Menge zur Reaktivierung vorhanden, Aritkel %1, Projekt %2, Aufgabennr. %3';
    begin
        //if Rec."Outstanding Quantity" <> 0 then
        //    Error(ErrOutstandingQty, Rec."Line No.");

        if Rec."Quantity Invoiced" <> Rec."Quantity Shipped" then
            Error(ErrQtyShipInv, Rec."Line No.");

        if (Rec.Type = Rec.Type::" ") or (Rec."No." = '') or (Rec.Quantity = 0) then
            exit;

        JobLedgEntryQty := CalcJQtyobLedgerEntry(Rec);

        if (Rec.Quantity - JobLedgEntryQty = 0) then
            Error(ErrNoQtyToReactivate, Rec."No.", Rec."Job No.", Rec."KVSPSATo-Do No.");

        if not Confirm(CnfCopyLine, false) then
            exit;

        NewSalesLine := Rec;

        NewSalesLine."Line No." := GetNewLineNo(Rec);

        NewSalesLine.Quantity := Rec.Quantity - JobLedgEntryQty;
        NewSalesLine."Quantity (Base)" := NewSalesLine.Quantity * NewsalesLine."Qty. per Unit of Measure";

        NewSalesLine."Quantity Shipped" := 0;
        NewSalesLine."Qty. Shipped (Base)" := 0;

        NewSalesLine."Quantity Invoiced" := 0;
        NewSalesLine."Qty. Invoiced (Base)" := 0;

        NewSalesLine."Qty. Shipped Not Invoiced" := 0;
        NewSalesLine."Qty. Shipped Not Invd. (Base)" := 0;

        NewSalesLine."Outstanding Quantity" := NewSalesLine.Quantity;
        NewSalesLine."Outstanding Qty. (Base)" := NewSalesLine."Quantity (Base)";

        NewSalesLine."Qty. to Ship" := 0;
        NewSalesLine."Qty. to Ship (Base)" := 0;
        NewSalesLine."Qty. to Invoice" := 0;
        NewSalesLine."Qty. to Invoice (Base)" := 0;

        NewSalesLine."Shipment No." := '';
        NewSalesLine."Shipment Line No." := 0;
        NewSalesLine."Return Receipt No." := '';
        NewSalesLine."Return Receipt Line No." := 0;
        NewSalesLine."Blanket Order No." := '';
        NewSalesLine."Blanket Order Line No." := 0;
        NewSalesLine.Insert(true);

        NewSalesLine.InitQtyToShip();
        NewSalesLine.InitQtyToInvoice();

        NewSalesLine.Modify(true);

        CopySalesLineTexts(Rec, NewSalesLine);

        CurrPage.Update(false);
    end;

    local procedure GetNewLineNo(SalesLine: Record "Sales Line"): Integer
    var
        NextSalesLine: Record "Sales Line";
        NextLineNo: Integer;
    begin
        NextSalesLine.SetRange("Document Type", SalesLine."Document Type");
        NextSalesLine.SetRange("Document No.", SalesLine."Document No.");
        NextSalesLine.SetFilter("Line No.", '>%1', SalesLine."Line No.");

        if NextSalesLine.FindFirst() then begin
            NextLineNo := NextSalesLine."Line No.";

            if NextLineNo - SalesLine."Line No." <= 1 then
                Error(
                    'Zwischen Zeile %1 und %2 ist keine freie Zeilennummer mehr vorhanden.',
                    SalesLine."Line No.",
                    NextLineNo);

            exit(
                SalesLine."Line No." +
                ((NextLineNo - SalesLine."Line No.") div 2));
        end;

        exit(SalesLine."Line No." + 10000);
    end;

    local procedure CopySalesLineTexts(OldSalesLine: Record "Sales Line"; NewSalesLine: Record "Sales Line")
    var
        OldTextLine: Record KVSKBASalesDocumentText;
        NewTextLine: Record KVSKBASalesDocumentText;
        SourceInStream: InStream;
        TargetOutStream: OutStream;
    begin
        OldTextLine.SetRange("Document Type", OldSalesLine."Document Type");
        OldTextLine.SetRange("Document No.", OldSalesLine."Document No.");
        OldTextLine.SetRange("Document Line No.", OldSalesLine."Line No.");

        if OldTextLine.FindSet() then
            repeat
                Clear(NewTextLine);

                NewTextLine := OldTextLine;

                NewTextLine."Document Type" := NewSalesLine."Document Type";
                NewTextLine."Document No." := NewSalesLine."Document No.";
                NewTextLine."Document Line No." := NewSalesLine."Line No.";

                OldTextLine.CalcFields("Formatted Text");
                Clear(NewTextLine."Formatted Text");

                OldTextLine.CalcFields("Formatted Text");
                Clear(NewTextLine."Formatted Text");
                Clear(SourceInStream);
                Clear(TargetOutStream);

                if OldTextLine."Formatted Text".HasValue then begin
                    OldTextLine."Formatted Text".CreateInStream(SourceInStream);
                    NewTextLine."Formatted Text".CreateOutStream(TargetOutStream);
                    CopyStream(TargetOutStream, SourceInStream);
                end;

                NewTextLine.Insert(true);
            until OldTextLine.Next() = 0;
    end;

    local procedure CalcJQtyobLedgerEntry(Rec: record "Sales Line") JoBEbtrxQty: Decimal
    var
        JobLedgerEntry: Record "Job Ledger Entry";
    begin
        JoBEbtrxQty := 0;

        JobLedgerEntry.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Sale);
        case
            Rec.Type of
            Rec.Type::"G/L Account":
                JobLedgerEntry.SetRange(Type, JobLedgerEntry.Type::"G/L Account");
            Rec.Type::"Item":
                JobLedgerEntry.SetRange(Type, JobLedgerEntry.Type::Item);
            Rec.Type::Resource:
                JobLedgerEntry.SetRange(Type, JobLedgerEntry.Type::Resource);
        end;
        JobLedgerEntry.SetRange(Type, Rec.Type);
        JobLedgerEntry.SetRange("No.", Rec."No.");
        JobLedgerEntry.SetRange("Job No.", Rec."Job No.");
        JobLedgerEntry.SetRange("KVSPSATo-Do No.19", Rec."KVSPSATo-Do No.");
        JobLedgerEntry.SetFilter(Quantity, '>%1', 0);

        if JobLedgerEntry.FindSet() then
            repeat
                JoBEbtrxQty := JoBEbtrxQty + Abs(JobLedgerEntry.Quantity);
            until JobLedgerEntry.Next() = 0;
    end;
}
