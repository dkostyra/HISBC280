report 50018 "HISDisposition List"
{
    ApplicationArea = All;
    Caption = 'Disposition List';
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './src/layout/DispositionList.rdlc';
    UsageCategory = None;

    dataset
    {
        dataitem("Production Order"; "Production Order")
        {
            DataItemTableView = sorting(Status, "No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = Status, "No.", "Source Type", "Source No.";
            column(CompanyName; CompanyName) { }
            column(Desc_ProdOrder; Description) { }
            column(Filter_ProdOrder; ProdOrderFilter) { }
            column(No_ProdOrder; "No.") { }
            column(ProdOrderTableCaptionFilter; TableCaption + ':' + ProdOrderFilter) { }
            column(Qty_ProdOrder; Quantity)
            {
                IncludeCaption = true;
            }
            column(SourceNo_ProdOrder; "Source No.")
            {
                IncludeCaption = true;
            }
            column(Status_ProdOrder; Status) { }
            dataitem("Prod. Order Component"; "Prod. Order Component")
            {
                DataItemLink = Status = field(Status), "Prod. Order No." = field("No.");
                DataItemTableView = sorting(Status, "Prod. Order No.", "Prod. Order Line No.", "Line No.");
                column(BinCode_BinContent; BinContent."Bin Code") { }
                column(Desc2_ProdOrderComp; Item."Description 2") { }
                column(Desc_ProdOrderComp; Description) { }
                column(DueDate_ProdOrderComp; Format("Due Date"))
                {
                    IncludeCaption = false;
                }
                column(ItemNo_ProdOrderComp; "Item No.") { }
                column(Qtyper_ProdOrderComp; "Quantity per") { }
                column(RemainingQty_ProdOrderComp; "Remaining Quantity") { }
                column(UOMCode_ProdOrderComp; "Unit of Measure Code") { }

                trigger OnPreDataItem()
                begin
                    SetFilter("Remaining Quantity", '<>0');
                end;

                trigger OnAfterGetRecord()
                begin
                    ReservationEntry.SetCurrentKey("Source ID", "Source Ref. No.", "Source Type", "Source Subtype");

                    ReservationEntry.SetRange("Source Type", Database::"Prod. Order Component");
                    ReservationEntry.SetRange("Source ID", "Production Order"."No.");
                    ReservationEntry.SetRange("Source Ref. No.", "Line No.");
                    ReservationEntry.SetRange("Source Subtype", Status);
                    ReservationEntry.SetRange("Source Batch Name", '');
                    ReservationEntry.SetRange("Source Prod. Order Line", "Prod. Order Line No.");

                    if ReservationEntry.FindSet() then begin
                        RemainingQtyReserved := 0;
                        repeat
                            if ReservationEntry2.Get(ReservationEntry."Entry No.", not ReservationEntry.Positive) then
                                if (ReservationEntry2."Source Type" = Database::"Prod. Order Line") and
                                   (ReservationEntry2."Source ID" = "Prod. Order Component"."Prod. Order No.")
                                then
                                    RemainingQtyReserved += ReservationEntry2."Quantity (Base)";
                        until ReservationEntry.Next() = 0;
                        if "Prod. Order Component"."Remaining Qty. (Base)" = RemainingQtyReserved then
                            CurrReport.Skip();
                    end;

                    // START KVS001.stw
                    Clear(BinContent);
                    BinContent.Reset();
                    BinContent.SetRange("Location Code", "Location Code");
                    BinContent.SetRange("Item No.", "Item No.");
                    BinContent.SetRange("Variant Code", "Variant Code");
                    BinContent.SetRange(Default, true);
                    if BinContent.FindFirst() then;

                    if not Item.Get("Item No.") then
                        Item.Init();
                    // STOP KVS001.stw
                end;
            }

            trigger OnPreDataItem()
            begin
                ProdOrderFilter := GetFilters();
            end;
        }
    }

    labels
    {
        ReportCaptionLbl = 'Disposition list';
        PageCaptLbl = 'Page';
        DescriptionCaptLbl = 'Description';
        Description2CaptLbl = 'Description 2';
        FANoCaptionLbl = 'No.';
        ItemNoCaptionLbl = 'Item no.';
        BinCaptionLbl = 'Bin';
        RemQtyCaptionLbl = 'Total Qty.';
        QtyPerUnitCaptionPbl = 'Quantity per';
        UoMCaptionLbl = 'Unit of measure';
        CommentCaptionLbl = 'Comment';
    }

    var
        BinContent: Record "Bin Content";
        Item: Record Item;
        ReservationEntry: Record "Reservation Entry";
        ReservationEntry2: Record "Reservation Entry";
        RemainingQtyReserved: Decimal;
        ProdOrderFilter: Text;
}
