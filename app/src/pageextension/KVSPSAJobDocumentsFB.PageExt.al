pageextension 50207 HISKVSPSAJobDocumentsFB extends "KVSPSAJob Documents FB"
{
    layout
    {
        addafter(SalesOrdersNumber)
        {
            field(HISNoOfArchivedSalesQuotes; Rec.HISNoOfArchivedSalesQuotes)
            {
                ApplicationArea = All;
            }
            field(HISNoOfArchivedSalesOrders; Rec.HISNoOfArchivedSalesOrders)
            {
                ApplicationArea = All;
            }
            field(HISNoOfPostedSalesInvLines; Rec.HISNoOfPostedSalesInvLines)
            {
                ApplicationArea = All;
                DrillDown = true;

                trigger OnDrillDown()
                var
                    SalesInvLine: Record "Sales Invoice Line";
                begin
                    SalesInvLine.SetRange("Job No.", Rec."No.");
                    Page.Run(526, SalesInvLine);
                end;
            }
        }
        addafter(PurchOrderNumber)
        {
            field(HISNoOfArchivedPurchOrders; Rec.HISNoOfArchivedPurchOrders) { ApplicationArea = All; }
            field(HISNoOfPurchOrderLines; Rec.HISNoOfPurchOrderLines)
            {
                ApplicationArea = All;
                DrillDown = true;

                trigger OnDrillDown()
                var
                    PurchLine: Record "Purchase Line";
                begin
                    PurchLine.SetRange("Document Type", PurchLine."Document Type"::Order);
                    PurchLine.SetRange("Job No.", Rec."No.");
                    Page.Run(Page::HISPurchOrderLinesHLG, PurchLine);
                end;
            }
        }
        // Ticket#200188890 Start
        addlast(content)
        {
            group(HISTransferOrdersGroup)
            {
                Caption = 'Transfer Orders';
                field(HISNoOfTransferOrders; Rec.HISNoOfTransferOrders)
                {
                    ApplicationArea = All;
                    DrillDown = true;

                    trigger OnDrillDown()
                    var
                        TransferHeader: Record "Transfer Header";
                    begin
                        TransferHeader.SetRange("Shortcut Dimension 2 Code", Rec."No.");
                        Page.Run(Page::"Transfer Orders", TransferHeader);
                    end;
                }
                field(HISNoOfTransferOrderArchives; Rec.HISNoOfTransferOrderArchives)
                {
                    ApplicationArea = All;
                    DrillDown = true;

                    trigger OnDrillDown()
                    var
                        ArchiveHeader: Record HISTransferOrderArchiveHeader;
                    begin
                        ArchiveHeader.SetRange("Shortcut Dimension 2 Code", Rec."No.");
                        Page.Run(Page::HISTransferOrderArchiveList, ArchiveHeader);
                    end;
                }
            }
        }
        // Ticket#200188890 End
    }
}
