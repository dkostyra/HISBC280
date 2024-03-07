report 50020 "HISAssembly Disposition List"
{
    ApplicationArea = All;
    Caption = 'Assembly Disposition List';
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     955          Created
    //                         751          Layoutadaption
    //                         1048         Insert Description 2
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS096  2020-07-02  DAKO    100056838    Paper width enlarged to 21,5cm
    //                                              New Field "Item No."
    // 002 HIS120  2020-09-09  DAKO    100059451    Layout Column TotalQuantity width changed.
    // 003 HIS144  2020-10-27  DAKO    100061266    New Field Description 2 of Header
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './src/layout/AssemblyDispositionList.rdlc';

    dataset
    {
        dataitem("Assembly Header"; "Assembly Header")
        {
            DataItemTableView = sorting("Document Type", "No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Document Type", "No.";
            column(CompanyName; CompanyName)
            {
            }
            column(Desc2_AssemblyHdr; "Description 2")
            {
            }
            column(Desc_AssemblyHdr; Description)
            {
            }
            column(Filter_AssemblyHdr; AssemblyFilter)
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(No_AssemblyHdr; "No.")
            {
            }
            column(Qty_AssemblyHdr; Quantity)
            {
                IncludeCaption = true;
            }
            column(SourceNo_AssemblyHdr; 'Source No.')
            {
            }
            column(Status_AssemblyHdr; Status)
            {
            }
            column(TableCaptionFilter; TableCaption + ':' + AssemblyFilter)
            {
            }
            dataitem("Assembly Line"; "Assembly Line")
            {
                DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.");
                column(BinCode_BinContent; BinContent."Bin Code") { }
                column(Desc2_AssemblyLine; "Description 2") { }
                column(Desc_AssemblyLine; Description) { }
                column(DueDate_AssemblyLine; Format("Due Date")) { }
                column(No_AssemblyLine; "No.") { }
                column(Qtyper_AssemblyLine; "Quantity per") { }
                column(RemainingQty_AssemblyLine; "Remaining Quantity") { }
                column(UOMCode_AssemblyLine; "Unit of Measure Code") { }

                trigger OnAfterGetRecord()
                begin
                    Clear(BinContent);
                    BinContent.Reset();
                    if Type = Type::Item then begin
                        BinContent.SetRange("Location Code", "Location Code");
                        BinContent.SetRange("Item No.", "No.");
                        BinContent.SetRange("Variant Code", "Variant Code");
                        BinContent.SetRange(Default, true);
                        if BinContent.FindFirst() then;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    SetFilter("Remaining Quantity", '<>0');
                end;
            }
            dataitem(SparePart; "HISAssembly Spare Part")
            {
                DataItemLink = "No." = field("No.");
                DataItemTableView = sorting("No.", Type, "Line No.") order(ascending) where(Type = const("Spare Part"));
                column(SP_ItemDescr; "Item Description") { }
                column(SP_ItemDescr2; "Item Description 2") { }
                column(SP_ItemNo; "Item No.") { }
                column(SP_LocationCode; "Bin Code") { }
                column(SP_Quantity; Quantity) { }
                column(SP_TotalQty; "Total Quantity") { }
            }
            dataitem(Packing; "HISAssembly Spare Part")
            {
                DataItemLink = "No." = field("No.");
                DataItemTableView = sorting("No.", Type, "Line No.") order(ascending) where(Type = const(Coverage));
                column(PA_Description; Description)
                {
                    IncludeCaption = true;
                }
                column(PA_Dimension; Dimension)
                {
                    IncludeCaption = true;
                }
                column(PA_Position; Position)
                {
                    IncludeCaption = true;
                }
                column(PA_Quantity; Quantity)
                {
                    IncludeCaption = true;
                }
                column(PA_UOM; Packing."Unit of Measure") { }
                column(PA_Weight; Weight)
                {
                    IncludeCaption = true;
                }
            }

            trigger OnPreDataItem()
            begin
                AssemblyFilter := GetFilters;
            end;
        }
    }

    labels
    {
        ReportCaptionLbl = 'Assembly Disposition list';
        PageCaptionLbl = 'Page';
        QtyPerCaptionLbl = 'Quantity per';
        BinCaptionLbl = 'Bin';
        NoCaptionLbl = 'No.';
        ItemNoCaptionLbl = 'Item no.';
        UOMCaptionLbl = 'Unit of measure';
        RemainingQtyCaptionLbl = 'Total Qty.';
        DescriptionCaptionLbl = 'Description';
        Description2CaptionLbl = 'Description 2';
        CommentCaptionLbl = 'Comment';
    }

    var
        BinContent: Record "Bin Content";
        AssemblyFilter: Text;
}
