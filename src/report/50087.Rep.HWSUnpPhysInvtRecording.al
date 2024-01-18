report 50087 "HWS_Unp. Phys. Invt. Recording"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     1594         Adapt to new Header from W1
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS096  2020-07-20  DAKO    100056838    Width reduced to prevent second page.
    // 002 HIS160  2020-12-08  DAKO    200042642    Layout changes
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HWSUnpPhysInvtRecording.rdlc';

    Caption = 'Phys. Invt. Recording';

    dataset
    {
        dataitem(PstPhyInvtRecHdr; "Phys. Invt. Record Header")
        {
            DataItemTableView = SORTING("Order No.", "Recording No.");
            RequestFilterFields = "Order No.", "Recording No.";
            column(OrderNo_Hdr; "Order No.")
            {
            }
            column(RecordingNo_Hdr; "Recording No.")
            {
            }
            column(PersonRecorded_Hdr; "Person Recorded")
            {
                IncludeCaption = true;
            }
            column(DateRecorded_Hdr; "Date Recorded")
            {
                IncludeCaption = true;
            }
            column(TimeRecorded_Hdr; "Time Recorded")
            {
                IncludeCaption = true;
            }
            dataitem(PageCounter; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(COMPANYNAME; CompanyName)
                {
                }
                column(OrderNo2_Hdr; PstPhyInvtRecHdr."Order No.")
                {
                    IncludeCaption = true;
                }
                column(Status2_Hdr; PstPhyInvtRecHdr.Status)
                {
                    IncludeCaption = true;
                }
                column(PersResp2_Hdr; PstPhyInvtRecHdr."Person Responsible")
                {
                    IncludeCaption = true;
                }
                column(RecordingNo2_Hdr; PstPhyInvtRecHdr."Recording No.")
                {
                    IncludeCaption = true;
                }
                column(Descr2_Hdr; PstPhyInvtRecHdr.Description)
                {
                    IncludeCaption = true;
                }
                dataitem("Phys. Invt. Record Line"; "Phys. Invt. Record Line")
                {
                    DataItemLink = "Order No." = FIELD("Order No."), "Recording No." = FIELD("Recording No.");
                    DataItemLinkReference = PstPhyInvtRecHdr;
                    DataItemTableView = SORTING("Order No.", "Recording No.", "Line No.");
                    column(Qty_Line; Quantity)
                    {
                        IncludeCaption = true;
                    }
                    column(ItemNo_Line; "Item No.")
                    {
                        IncludeCaption = true;
                    }
                    column(LocationCode_Line; "Location Code")
                    {
                        IncludeCaption = true;
                    }
                    column(BinCode_Line; "Bin Code")
                    {
                        IncludeCaption = true;
                    }
                    column(Descr_Line; Description)
                    {
                        IncludeCaption = true;
                    }
                    column(Descr2_Line; "Description 2")
                    {
                        IncludeCaption = true;
                    }
                    column(ItemInventory_Line; ItemInventory)
                    {
                    }
                    column(UnitOfMeasure_Line; "Unit of Measure Code")
                    {
                        IncludeCaption = true;
                    }
                    column(VariantCode_Line; "Variant Code")
                    {
                        IncludeCaption = true;
                    }
                    column(OrderNo_Line; "Order No.")
                    {
                    }
                    column(RecNo_Line; "Recording No.")
                    {
                    }
                    column(LineNo_Line; "Line No.")
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        rItem: Record Item;
                        InvOrderLine: Record "Phys. Inventory Order Line";
                        rItemLEntry: Record "Item Ledger Entry";
                        rBinContent: Record "Bin Content";
                    begin
                        // HIS.dako++
                        /*
                        InvOrderLine.SETRANGE("Document No.","Order No.");
                        InvOrderLine.SETRANGE("Item No.","Item No.");
                        InvOrderLine.SETRANGE("Location Code","Location Code");
                        IF "Bin Code" <> '' THEN
                          InvOrderLine.SETRANGE("Bin Code","Bin Code");
                        IF InvOrderLine.FINDFIRST THEN BEGIN
                          ItemInventory := InvOrderLine."Qty. Expected (Base)";
                        END ELSE BEGIN
                          ItemInventory := 0;
                        END;
                        */
                        // HIS.dako--
                        //Sum("Item Ledger Entry".Quantity WHERE (Item No.=FIELD(No.),Global Dimension 1 Code=FIELD(Global Dimension 1 Filter),Global Dimension 2 Code=FIELD(Global Dimension 2 Filter),Location Code=FIELD(Location Filter),Drop Shipment=FIELD(Drop Shipment Filter),Variant Code=FIELD(Variant Filter),Lot No.=FIELD(Lot No. Filter),Serial No.=FIELD(Serial No. Filter)))
                        if "Bin Code" <> '' then begin
                            rBinContent.SetRange("Location Code", "Location Code");
                            rBinContent.SetRange("Bin Code", "Bin Code");
                            rBinContent.SetRange("Item No.", "Item No.");
                            rBinContent.SetRange("Variant Code", "Variant Code");
                            rBinContent.SetRange("Unit of Measure Code", "Unit of Measure Code");
                            if rBinContent.FindFirst then begin
                                rBinContent.CalcFields(Quantity);
                                ItemInventory := rBinContent.Quantity;
                            end else
                                ItemInventory := 0;

                        end else begin
                            rItemLEntry.SetRange("Item No.", "Item No.");
                            rItemLEntry.SetRange("Location Code", "Location Code");
                            rItemLEntry.SetRange("Variant Code", "Variant Code");
                            rItemLEntry.SetRange("Unit of Measure Code", "Unit of Measure Code");
                            if rItemLEntry.FindFirst then begin
                                rItemLEntry.CalcSums(Quantity);
                                ItemInventory := rItemLEntry.Quantity;
                            end else
                                ItemInventory := 0;
                        end;

                    end;
                }
            }
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
        PageLbl = 'Page';
        InventoryCaptionLbl = 'Inventory';
        PhysInvReportCaptionLbl = 'Phys. Inventory Recording';
    }

    var
        ItemInventory: Decimal;
}

