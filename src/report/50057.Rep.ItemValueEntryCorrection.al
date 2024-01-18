report 50057 "HISItem/Value Entry Correction"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/ItemValueEntryCorrection.rdlc';
    Caption = 'Item/Value Entry Correction';
    Permissions = TableData "Item Ledger Entry" = rm,
                  TableData "Value Entry" = rm;

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            column(PrintRecord_ItemLedgEntry; PrintRecord)
            {
            }
            column(EntryNo_ItemLedgEntry; "Entry No.")
            {
                IncludeCaption = true;
            }
            column(ItemNo_ItemLedgEntry; "Item No.")
            {
                IncludeCaption = true;
            }
            column(DocNo_ItemLedgEntry; "Document No.")
            {
                IncludeCaption = true;
            }
            column(InvQty_ItemLedgEntry; "Invoiced Quantity")
            {
                IncludeCaption = true;
            }
            column(ComplInvoiced_ItemLedgEntry; "Completely Invoiced")
            {
                IncludeCaption = true;
            }
            column(ApplEntryToAdjust_ItemLedgEntry; "Applied Entry to Adjust")
            {
                IncludeCaption = true;
            }
            column(ShipQtyNotReturned_ItemLedgEntry; "Shipped Qty. Not Returned")
            {
                IncludeCaption = true;
            }
            column(InvQty_xItemLedgEntry; "Invoiced Quantity")
            {
            }
            column(ComplInvoiced_xItemLedgEntry; "Completely Invoiced")
            {
            }
            column(ApplEntryToAdjust_xItemLedgEntry; "Applied Entry to Adjust")
            {
            }
            column(ShipQtyNotReturned_xItemLedgEntry; "Shipped Qty. Not Returned")
            {
            }
            dataitem("Value Entry"; "Value Entry")
            {
                DataItemLink = "Item Ledger Entry No." = FIELD("Entry No.");
                column(EntryNo_ValueEntry; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(ItemLedgerEntryNo_ValueEntry; "Item Ledger Entry No.")
                {
                }
                column(InvQty_ValueEntry; "Invoiced Quantity")
                {
                    IncludeCaption = true;
                }
                column(CostAmountAct_ValueEntry; "Cost Amount (Actual)")
                {
                    IncludeCaption = true;
                }
                column(CostAmountActACY_ValueEntry; "Cost Amount (Actual) (ACY)")
                {
                    IncludeCaption = true;
                }
                column(PurchAmountExp_ValueEntry; "Purchase Amount (Expected)")
                {
                    IncludeCaption = true;
                }
                column(CostAmountExp_ValueEntry; "Cost Amount (Expected)")
                {
                    IncludeCaption = true;
                }
                column(CostAmountExpACY_ValueEntry; "Cost Amount (Expected) (ACY)")
                {
                    IncludeCaption = true;
                }
                column(InvQty_xValueEntry; xValueEntry."Invoiced Quantity")
                {
                }
                column(CostAmountAct_xValueEntry; xValueEntry."Cost Amount (Actual)")
                {
                }
                column(CostAmountActACY_xValueEntry; xValueEntry."Cost Amount (Actual) (ACY)")
                {
                }
                column(PurchAmountExp_xValueEntry; xValueEntry."Purchase Amount (Expected)")
                {
                }
                column(CostAmountExp_xValueEntry; xValueEntry."Cost Amount (Expected)")
                {
                }
                column(CostAmountExpACY_xValueEntry; xValueEntry."Cost Amount (Expected) (ACY)")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    xValueEntry := "Value Entry";
                    if "Cost Amount (Expected)" <> 0 then begin
                        "Cost Amount (Actual)" += "Cost Amount (Expected)";
                        "Cost Amount (Actual) (ACY)" += "Cost Amount (Expected) (ACY)";
                        "Cost Amount (Expected)" := 0;
                        "Cost Amount (Expected) (ACY)" := 0;
                        "Invoiced Quantity" := "Item Ledger Entry Quantity";
                        "Purchase Amount (Expected)" := 0;
                        if UpdateEntries then begin
                            Modify(false);
                        end;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                PrintRecord := false;
                if PurchRcptHeader.Get("Document No.") then begin
                    // Keine offene Bestellung mehr vorhanden -> somit keine Faktura mehr möglich.
                    if not PurchHeader.Get(PurchHeader."Document Type"::Order, PurchRcptHeader."Order No.") then begin
                        PrintRecord := true;
                        xItemLedgerEntry := "Item Ledger Entry";
                        "Invoiced Quantity" := Quantity;
                        "Completely Invoiced" := true;
                        "Applied Entry to Adjust" := true;
                        "Shipped Qty. Not Returned" := 0;
                        if UpdateEntries then begin
                            Modify(false);
                        end;
                        ModRecords += 1;
                    end;
                end;
                Counter += 1;
                Window.Update(1, "Entry No.");
                Window.Update(2, (Counter * Factor) div 1);
                if not PrintRecord then begin
                    CurrReport.Skip;
                end;
            end;

            trigger OnPostDataItem()
            begin
                Window.Close;
                if UpdateEntries then begin
                    Message('%1 Artikelposten wurden korrigiert.', ModRecords);
                end else begin
                    Message('%1 Artikelposten würden korrigiert.', ModRecords);
                end;
            end;

            trigger OnPreDataItem()
            begin
                SetRange("Item No.", ItemNo);
                SetRange("Document Type", "Document Type"::"Purchase Receipt");
                SetRange("Invoiced Quantity", 0);
                NoOfEntries := Count;
                Window.Open('Lfd. Nr.: #1######\\' +
                            '@2@@@@@@@@');
                if NoOfEntries > 0 then
                    Factor := 9999 / Count;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(ItemNo; ItemNo)
                {
                    Caption = 'Item No.';
                    Editable = false;
                    Enabled = false;
                }
                field(UpdateEntries; UpdateEntries)
                {
                    Caption = 'Update Entries';
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        ItemNo := '1000';
    end;

    var
        xItemLedgerEntry: Record "Item Ledger Entry";
        xValueEntry: Record "Value Entry";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchHeader: Record "Purchase Header";
        ItemNo: Code[20];
        Window: Dialog;
        Factor: Decimal;
        Counter: Integer;
        NoOfEntries: Integer;
        UpdateEntries: Boolean;
        PrintRecord: Boolean;
        ModRecords: Integer;
}

