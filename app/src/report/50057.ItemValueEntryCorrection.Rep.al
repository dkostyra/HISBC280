report 50057 "HISItem/Value Entry Correction"
{
    ApplicationArea = All;
    Caption = 'Item/Value Entry Correction';
    DefaultLayout = RDLC;
    Permissions = tabledata "Item Ledger Entry" = rm,
                  tabledata "Value Entry" = rm;
    RDLCLayout = './src/layout/ItemValueEntryCorrection.rdlc';

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            column(ApplEntryToAdjust_ItemLedgEntry; "Applied Entry to Adjust")
            {
                IncludeCaption = true;
            }
            column(ApplEntryToAdjust_xItemLedgEntry; "Applied Entry to Adjust")
            {
            }
            column(ComplInvoiced_ItemLedgEntry; "Completely Invoiced")
            {
                IncludeCaption = true;
            }
            column(ComplInvoiced_xItemLedgEntry; "Completely Invoiced")
            {
            }
            column(DocNo_ItemLedgEntry; "Document No.")
            {
                IncludeCaption = true;
            }
            column(EntryNo_ItemLedgEntry; "Entry No.")
            {
                IncludeCaption = true;
            }
            column(InvQty_ItemLedgEntry; "Invoiced Quantity")
            {
                IncludeCaption = true;
            }
            column(InvQty_xItemLedgEntry; "Invoiced Quantity")
            {
            }
            column(ItemNo_ItemLedgEntry; "Item No.")
            {
                IncludeCaption = true;
            }
            column(PrintRecord_ItemLedgEntry; PrintRecord)
            {
            }
            column(ShipQtyNotReturned_ItemLedgEntry; "Shipped Qty. Not Returned")
            {
                IncludeCaption = true;
            }
            column(ShipQtyNotReturned_xItemLedgEntry; "Shipped Qty. Not Returned")
            {
            }
            dataitem("Value Entry"; "Value Entry")
            {
                DataItemLink = "Item Ledger Entry No." = field("Entry No.");
                column(CostAmountAct_ValueEntry; "Cost Amount (Actual)")
                {
                    IncludeCaption = true;
                }
                column(CostAmountAct_xValueEntry; xValueEntry."Cost Amount (Actual)") { }
                column(CostAmountActACY_ValueEntry; "Cost Amount (Actual) (ACY)")
                {
                    IncludeCaption = true;
                }
                column(CostAmountActACY_xValueEntry; xValueEntry."Cost Amount (Actual) (ACY)") { }
                column(CostAmountExp_ValueEntry; "Cost Amount (Expected)")
                {
                    IncludeCaption = true;
                }
                column(CostAmountExp_xValueEntry; xValueEntry."Cost Amount (Expected)") { }
                column(CostAmountExpACY_ValueEntry; "Cost Amount (Expected) (ACY)")
                {
                    IncludeCaption = true;
                }
                column(CostAmountExpACY_xValueEntry; xValueEntry."Cost Amount (Expected) (ACY)") { }
                column(EntryNo_ValueEntry; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(InvQty_ValueEntry; "Invoiced Quantity")
                {
                    IncludeCaption = true;
                }
                column(InvQty_xValueEntry; xValueEntry."Invoiced Quantity") { }
                column(ItemLedgerEntryNo_ValueEntry; "Item Ledger Entry No.") { }
                column(PurchAmountExp_ValueEntry; "Purchase Amount (Expected)")
                {
                    IncludeCaption = true;
                }
                column(PurchAmountExp_xValueEntry; xValueEntry."Purchase Amount (Expected)") { }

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
                        if UpdateEntries then
                            Modify(false);
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                PrintRecord := false;
                if PurchRcptHeader.Get("Document No.") then
                    // Keine offene Bestellung mehr vorhanden -> somit keine Faktura mehr möglich.
                    if not PurchHeader.Get(PurchHeader."Document Type"::Order, PurchRcptHeader."Order No.") then begin
                        PrintRecord := true;
                        xItemLedgerEntry := "Item Ledger Entry";
                        "Invoiced Quantity" := Quantity;
                        "Completely Invoiced" := true;
                        "Applied Entry to Adjust" := true;
                        "Shipped Qty. Not Returned" := 0;
                        if UpdateEntries then
                            Modify(false);
                        ModRecords += 1;
                    end;
                Counter += 1;
                Window.Update(1, "Entry No.");
                Window.Update(2, (Counter * Factor) div 1);
                if not PrintRecord then
                    CurrReport.Skip();
            end;

            trigger OnPostDataItem()
            begin
                Window.Close();
                if UpdateEntries then
                    Message('%1 Artikelposten wurden korrigiert.', ModRecords)
                else
                    Message('%1 Artikelposten würden korrigiert.', ModRecords);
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
            area(Content)
            {
                field(ItemNo; ItemNo)
                {
                    ApplicationArea = All;
                    Caption = 'Item No.';
                    Editable = false;
                    Enabled = false;
                }
                field(UpdateEntries; UpdateEntries)
                {
                    ApplicationArea = All;
                    Caption = 'Update Entries';
                }
            }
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
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchHeader: Record "Purchase Header";
        xValueEntry: Record "Value Entry";
        PrintRecord: Boolean;
        UpdateEntries: Boolean;
        ItemNo: Code[20];
        Factor: Decimal;
        Window: Dialog;
        Counter: Integer;
        ModRecords: Integer;
        NoOfEntries: Integer;
}
