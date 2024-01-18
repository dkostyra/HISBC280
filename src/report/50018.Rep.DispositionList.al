report 50018 "HISDisposition List"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     751          Created (copy from R9900765)
    //                         1048         Insert Description 2
    // 
    // Original Version: NAVW19.00.00.45480
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/DispositionList.rdlc';

    Caption = 'Disposition List';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Production Order"; "Production Order")
        {
            DataItemTableView = SORTING(Status, "No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = Status, "No.", "Source Type", "Source No.";
            column(CompanyName; CompanyName)
            {
            }
            column(ProdOrderTableCaptionFilter; TableCaption + ':' + ProdOrderFilter)
            {
            }
            column(No_ProdOrder; "No.")
            {
            }
            column(Desc_ProdOrder; Description)
            {
            }
            column(SourceNo_ProdOrder; "Source No.")
            {
                IncludeCaption = true;
            }
            column(Status_ProdOrder; Status)
            {
            }
            column(Qty_ProdOrder; Quantity)
            {
                IncludeCaption = true;
            }
            column(Filter_ProdOrder; ProdOrderFilter)
            {
            }
            dataitem("Prod. Order Component"; "Prod. Order Component")
            {
                DataItemLink = Status = FIELD(Status), "Prod. Order No." = FIELD("No.");
                DataItemTableView = SORTING(Status, "Prod. Order No.", "Prod. Order Line No.", "Line No.");
                column(ItemNo_ProdOrderComp; "Item No.")
                {
                }
                column(Desc_ProdOrderComp; Description)
                {
                }
                column(Qtyper_ProdOrderComp; "Quantity per")
                {
                }
                column(UOMCode_ProdOrderComp; "Unit of Measure Code")
                {
                }
                column(RemainingQty_ProdOrderComp; "Remaining Quantity")
                {
                }
                column(DueDate_ProdOrderComp; Format("Due Date"))
                {
                    IncludeCaption = false;
                }
                column(BinCode_BinContent; BinContent."Bin Code")
                {
                }
                column(Desc2_ProdOrderComp; Item."Description 2")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    with ReservationEntry do begin
                        SetCurrentKey("Source ID", "Source Ref. No.", "Source Type", "Source Subtype");

                        SetRange("Source Type", DATABASE::"Prod. Order Component");
                        SetRange("Source ID", "Production Order"."No.");
                        SetRange("Source Ref. No.", "Line No.");
                        SetRange("Source Subtype", Status);
                        SetRange("Source Batch Name", '');
                        SetRange("Source Prod. Order Line", "Prod. Order Line No.");

                        if FindSet then begin
                            RemainingQtyReserved := 0;
                            repeat
                                if ReservationEntry2.Get("Entry No.", not Positive) then
                                    if (ReservationEntry2."Source Type" = DATABASE::"Prod. Order Line") and
                                       (ReservationEntry2."Source ID" = "Prod. Order Component"."Prod. Order No.")
                                    then
                                        RemainingQtyReserved += ReservationEntry2."Quantity (Base)";
                            until Next = 0;
                            if "Prod. Order Component"."Remaining Qty. (Base)" = RemainingQtyReserved then
                                CurrReport.Skip;
                        end;
                    end;

                    // START KVS001.stw
                    Clear(BinContent);
                    BinContent.Reset;
                    BinContent.SetRange("Location Code", "Location Code");
                    BinContent.SetRange("Item No.", "Item No.");
                    BinContent.SetRange("Variant Code", "Variant Code");
                    BinContent.SetRange(Default, true);
                    if BinContent.FindFirst then;

                    if not Item.Get("Item No.") then begin
                        Item.Init;
                    end;
                    // STOP KVS001.stw
                end;

                trigger OnPreDataItem()
                begin
                    SetFilter("Remaining Quantity", '<>0');
                end;
            }

            trigger OnPreDataItem()
            begin
                ProdOrderFilter := GetFilters;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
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
        ReservationEntry: Record "Reservation Entry";
        ReservationEntry2: Record "Reservation Entry";
        ProdOrderFilter: Text;
        RemainingQtyReserved: Decimal;
        BinContent: Record "Bin Content";
        Item: Record Item;
}

