report 50020 "HISAssembly Disposition List"
{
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
    RDLCLayout = './src/layout/AssemblyDispositionList.rdlc';

    Caption = 'Assembly Disposition List';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Assembly Header"; "Assembly Header")
        {
            DataItemTableView = SORTING("Document Type", "No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Document Type", "No.";
            column(CompanyName; CompanyName)
            {
            }
            column(TableCaptionFilter; TableCaption + ':' + AssemblyFilter)
            {
            }
            column(No_AssemblyHdr; "No.")
            {
            }
            column(Desc_AssemblyHdr; Description)
            {
            }
            column(Desc2_AssemblyHdr; "Description 2")
            {
            }
            column(SourceNo_AssemblyHdr; 'Source No.')
            {
            }
            column(Status_AssemblyHdr; Status)
            {
            }
            column(Qty_AssemblyHdr; Quantity)
            {
                IncludeCaption = true;
            }
            column(Filter_AssemblyHdr; AssemblyFilter)
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            dataitem("Assembly Line"; "Assembly Line")
            {
                DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                DataItemTableView = SORTING("Document Type", "Document No.", "Line No.");
                column(No_AssemblyLine; "No.")
                {
                }
                column(Desc_AssemblyLine; Description)
                {
                }
                column(Qtyper_AssemblyLine; "Quantity per")
                {
                }
                column(UOMCode_AssemblyLine; "Unit of Measure Code")
                {
                }
                column(RemainingQty_AssemblyLine; "Remaining Quantity")
                {
                }
                column(DueDate_AssemblyLine; Format("Due Date"))
                {
                }
                column(BinCode_BinContent; BinContent."Bin Code")
                {
                }
                column(Desc2_AssemblyLine; "Description 2")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Clear(BinContent);
                    BinContent.Reset;
                    if Type = Type::Item then begin
                        BinContent.SetRange("Location Code", "Location Code");
                        BinContent.SetRange("Item No.", "No.");
                        BinContent.SetRange("Variant Code", "Variant Code");
                        BinContent.SetRange(Default, true);
                        if BinContent.FindFirst then;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    SetFilter("Remaining Quantity", '<>0');
                end;
            }
            dataitem(SparePart; "Assembly Spare Part")
            {
                DataItemLink = "No." = FIELD("No.");
                DataItemTableView = SORTING("No.", Type, "Line No.") ORDER(Ascending) WHERE(Type = CONST("Spare Part"));
                column(SP_ItemNo; "Item No.")
                {
                }
                column(SP_LocationCode; "Bin Code")
                {
                }
                column(SP_ItemDescr; "Item Description")
                {
                }
                column(SP_ItemDescr2; "Item Description 2")
                {
                }
                column(SP_Quantity; Quantity)
                {
                }
                column(SP_TotalQty; "Total Quantity")
                {
                }
            }
            dataitem(Packing; "Assembly Spare Part")
            {
                DataItemLink = "No." = FIELD("No.");
                DataItemTableView = SORTING("No.", Type, "Line No.") ORDER(Ascending) WHERE(Type = CONST(Coverage));
                column(PA_Position; Position)
                {
                    IncludeCaption = true;
                }
                column(PA_Quantity; Quantity)
                {
                    IncludeCaption = true;
                }
                column(PA_UOM; Packing."Unit of Measure")
                {
                }
                column(PA_Dimension; Dimension)
                {
                    IncludeCaption = true;
                }
                column(PA_Weight; Weight)
                {
                    IncludeCaption = true;
                }
                column(PA_Description; Description)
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
        AssemblyFilter: Text;
        BinContent: Record "Bin Content";
}

