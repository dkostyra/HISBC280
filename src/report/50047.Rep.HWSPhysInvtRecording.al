report 50047 "HISHWS_Phys. Invt. Recording"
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
    RDLCLayout = './src/layout/HWSPhysInvtRecording.rdlc';

    Caption = 'Phys. Invt. Recording';

    dataset
    {
        dataitem(PstPhyInvtRecHdr; "Pstd. Phys. Invt. Record Hdr")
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
                dataitem("Pstd. Phys. Invt. Record Line"; "Pstd. Phys. Invt. Record Line")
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
                    column(ValidTypePhysInvt_Line; "Valid. Type (Phys. Invt.)")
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
                    begin
                        // HIS.dako++
                        InvOrderLine.SetRange("Document No.", "Order No.");
                        InvOrderLine.SetRange("Item No.", "Item No.");
                        InvOrderLine.SetRange("Location Code", "Location Code");
                        if "Bin Code" <> '' then
                            InvOrderLine.SetRange("Bin Code", "Bin Code");
                        if InvOrderLine.FindFirst then begin
                            ItemInventory := InvOrderLine."Qty. Expected (Base)";
                        end else begin
                            ItemInventory := 0;
                        end;
                        // HIS.dako--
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

