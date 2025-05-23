report 50087 "HWS_Unp. Phys. Invt. Recording"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Phys. Invt. Recording';
    DefaultLayout = RDLC;
    RDLCLayout = './HWSUnpPhysInvtRecording.rdlc';

    dataset
    {
        dataitem(PstPhyInvtRecHdr; "Phys. Invt. Record Header")
        {
            DataItemTableView = sorting("Order No.", "Recording No.");
            RequestFilterFields = "Order No.", "Recording No.";
            column(DateRecorded_Hdr; "Date Recorded")
            {
                IncludeCaption = true;
            }
            column(OrderNo_Hdr; "Order No.") { }
            column(PersonRecorded_Hdr; "Person Recorded")
            {
                IncludeCaption = true;
            }
            column(RecordingNo_Hdr; "Recording No.") { }
            column(TimeRecorded_Hdr; "Time Recorded")
            {
                IncludeCaption = true;
            }
            dataitem(PageCounter; Integer)
            {
                DataItemTableView = sorting(Number)
                                    where(Number = const(1));
                column(COMPANYNAME; CompanyName) { }
                column(Descr2_Hdr; PstPhyInvtRecHdr.Description)
                {
                    IncludeCaption = true;
                }
                column(OrderNo2_Hdr; PstPhyInvtRecHdr."Order No.")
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
                column(Status2_Hdr; PstPhyInvtRecHdr.Status)
                {
                    IncludeCaption = true;
                }
                dataitem("Phys. Invt. Record Line"; "Phys. Invt. Record Line")
                {
                    DataItemLink = "Order No." = field("Order No."),
                                   "Recording No." = field("Recording No.");
                    DataItemLinkReference = PstPhyInvtRecHdr;
                    DataItemTableView = sorting("Order No.", "Recording No.", "Line No.");
                    column(BinCode_Line; "Bin Code")
                    {
                        IncludeCaption = true;
                    }
                    column(Descr2_Line; "Description 2")
                    {
                        IncludeCaption = true;
                    }
                    column(Descr_Line; Description)
                    {
                        IncludeCaption = true;
                    }
                    column(ItemInventory_Line; ItemInventory) { }
                    column(ItemNo_Line; "Item No.")
                    {
                        IncludeCaption = true;
                    }
                    column(LineNo_Line; "Line No.") { }
                    column(LocationCode_Line; "Location Code")
                    {
                        IncludeCaption = true;
                    }
                    column(OrderNo_Line; "Order No.") { }
                    column(Qty_Line; Quantity)
                    {
                        IncludeCaption = true;
                    }
                    column(RecNo_Line; "Recording No.") { }
                    column(UnitOfMeasure_Line; "Unit of Measure Code")
                    {
                        IncludeCaption = true;
                    }
                    column(VariantCode_Line; "Variant Code")
                    {
                        IncludeCaption = true;
                    }

                    trigger OnAfterGetRecord()
                    var
                        rBinContent: Record "Bin Content";
                        rItemLEntry: Record "Item Ledger Entry";
                    begin

                        if "Bin Code" <> '' then begin
                            rBinContent.SetRange("Location Code", "Location Code");
                            rBinContent.SetRange("Bin Code", "Bin Code");
                            rBinContent.SetRange("Item No.", "Item No.");
                            rBinContent.SetRange("Variant Code", "Variant Code");
                            rBinContent.SetRange("Unit of Measure Code", "Unit of Measure Code");
                            if rBinContent.FindFirst() then begin
                                rBinContent.CalcFields(Quantity);
                                ItemInventory := rBinContent.Quantity;
                            end else
                                ItemInventory := 0;

                        end else begin
                            rItemLEntry.SetRange("Item No.", "Item No.");
                            rItemLEntry.SetRange("Location Code", "Location Code");
                            rItemLEntry.SetRange("Variant Code", "Variant Code");
                            rItemLEntry.SetRange("Unit of Measure Code", "Unit of Measure Code");
                            if rItemLEntry.FindFirst() then begin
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

        actions { }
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
