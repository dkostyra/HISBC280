report 50118 "HISHLG - Posted Job Shipment"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // dde  Daniel Detzel
    // mr   Michael Romano
    // rd
    // stw  Stephan Weidmann
    // tmi  Thomas Milz
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 00  2002-10-02  mr                created
    // 01  2006-05-02  mr   ST7-0236     Translation for UnitOfMeasureCaption
    // 02  2008-11-18  mr                RequestFilterHeading changed in DataItem Posted Int.JobOrderHeader
    // 02  2008-10-14  rd   3144         removed unused variables.
    // 03  2009-04-21  mr                New Type 3 (Comment Line),
    //                                   Print Address Fields 9 + 10
    // 04  2009-09-14  rd   3234         Positioning added in the report
    // 05  2009-09-29  rd   3244         Printing Texts  Header + Fooetr
    // 06  2010-11-15  mr                Adaption to KFW
    // 07  2011-03-17  mr   3350         Item Tracking Information
    // 08  2011-05-04  mr   3350         Item Tracking Information by ItemLedger
    // 09  2012-06-22  dde  44           RDLC created
    // 010 2012-07-10  stw  49           Dimensionsmanagement of NAV2013 with DimensionSet
    // 011 2013-06-24  tmi  131          Generic Header/Footer integrated
    //                                   Performance improved by new date item for static elements (Logo)
    // 012 2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 013 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 014 2016-06-16  stw  1122         Delete Obsolete IS-Service Tier Code
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-10-01  nu      174          Layoutadaption
    // 002 2019-12-09  nu      932          Copy from R5026248 and Layoutadaption
    // 003 2019-12-11  nu      932          Print "Shipping Contact"
    // 004 2020-01-16  nu      932          Calculate "Overhead surcharge %"
    //                                      Print Total amount
    // 005 2020-01-23  nu      932          Move TypeOfPrint from OnPreReport to OnAfterGetRecord because MultiLanguage
    // 006 2020-02-24  nu      1053         Print "Job Description"
    // 007 2020-06-09  stw     1222         HIS 001 KT 1214, Layout Changed 1211
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS079  2020-05-08  DAKO    Mail         Round Line Unit Cost to 0.01
    //                                              Flag "-I" on Shipment No. when print with prices
    // 002 HIS109  2020-08-12  DAKO    100057653    New Function "CheckCompanyLocationLanguage"
    // 003 HIS120  2020-09-09  DAKO    100059451    New Rounding Logic for Unit Cost and Totals
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HLGPostedJobShipment.rdlc';

    Caption = 'Posted Job - Shipment';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Posted Job Document Header"; "Posted Job Document Header")
        {
            DataItemTableView = SORTING("Document Type", "No.");
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Posted Job Shipment';
            column(DocType; "Document Type")
            {
            }
            column(DocHeader_No; "No.")
            {
            }
            column(No_Text; No_Text)
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(DocHeader_Sell_to_Customer_No__; "Posted Job Document Header"."Sell-to Customer No.")
                    {
                    }
                    column(PageNo; StrSubstNo(Text003, Format(CurrReport.PageNo)))
                    {
                    }
                    column(DocDate; Format("Posted Job Document Header"."Document Date", 0, 4))
                    {
                    }
                    column(DocHeader_NoPL; "Posted Job Document Header"."No.")
                    {
                    }
                    column(CopyText; CopyText)
                    {
                    }
                    column(ShipToAddr1; ShipToAddr[1])
                    {
                    }
                    column(ShipToAddr2; ShipToAddr[2])
                    {
                    }
                    column(ShipToAddr3; ShipToAddr[3])
                    {
                    }
                    column(ShipToAddr4; ShipToAddr[4])
                    {
                    }
                    column(ShipToAddr5; ShipToAddr[5])
                    {
                    }
                    column(ShipToAddr6; ShipToAddr[6])
                    {
                    }
                    column(ShipToAddr7; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr8; ShipToAddr[8])
                    {
                    }
                    column(ShipToAddr9; ShipToAddr[9])
                    {
                    }
                    column(ShipToAddr10; ShipToAddr[10])
                    {
                    }
                    column(SenderWindow; SenderWindow)
                    {
                    }
                    column(CompanyInfoLeft_Picture; CompanyInfoLeft.Picture)
                    {
                    }
                    column(CompanyInfoCenter_Picture; CompanyInfoCenter.Picture)
                    {
                    }
                    column(CompanyInfoRight_Picture; CompanyInfoRight.Picture)
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(PrintOnNotePaper; Format(PrintOnNotePaper))
                    {
                    }
                    column(PrintOnNote; Format(PrintOnNotePaper))
                    {
                    }
                    column(NoOfCopies; NoOfCopies)
                    {
                    }
                    column(CustomerCaption; CustomerCaptionLbl)
                    {
                    }
                    column(DocDateCaption; DocDateCaptionLbl)
                    {
                    }
                    column(HomepageCaption; HomepageCaptionLbl)
                    {
                    }
                    column(EMailCaption; EMailCaptionLbl)
                    {
                    }
                    column(FaxNoCaption; FaxNoCaptionLbl)
                    {
                    }
                    column(PhoneNoCaption; PhoneNoCaptionLbl)
                    {
                    }
                    column(DocCaption; DocCaption)
                    {
                    }
                    column(DocHeader_Job_No__Caption; "Posted Job Document Header".FieldCaption("Job No."))
                    {
                    }
                    column(PageCaption; PageCaptionLbl)
                    {
                    }
                    column(PageLoop_Number; Number)
                    {
                    }
                    column(FooterLogo; CompanyLocation."Footer Logo")
                    {
                    }
                    column(FooterText_Left1; CompanyLocation."Footer Text Left 1")
                    {
                    }
                    column(FooterText_Left2; CompanyLocation."Footer Text Left 2")
                    {
                    }
                    column(FooterText_Left3; CompanyLocation."Footer Text Left 3")
                    {
                    }
                    column(FooterText_Left4; CompanyLocation."Footer Text Left 4")
                    {
                    }
                    column(FooterText_Left5; CompanyLocation."Footer Text Left 5")
                    {
                    }
                    column(FooterText_Left6; CompanyLocation."Footer Text Left 6")
                    {
                    }
                    column(FooterText_Left7; CompanyLocation."Footer Text Left 7")
                    {
                    }
                    column(FooterText_Left8; CompanyLocation."Footer Text Left 8")
                    {
                    }
                    column(FooterText_Left9; CompanyLocation."Footer Text Left 9")
                    {
                    }
                    column(FooterText_CenterLeft1; CompanyLocation."Footer Text Center-Left 1")
                    {
                    }
                    column(FooterText_CenterLeft2; CompanyLocation."Footer Text Center-Left 2")
                    {
                    }
                    column(FooterText_CenterLeft3; CompanyLocation."Footer Text Center-Left 3")
                    {
                    }
                    column(FooterText_CenterLeft4; CompanyLocation."Footer Text Center-Left 4")
                    {
                    }
                    column(FooterText_CenterLeft5; CompanyLocation."Footer Text Center-Left 5")
                    {
                    }
                    column(FooterText_CenterLeft6; CompanyLocation."Footer Text Center-Left 6")
                    {
                    }
                    column(FooterText_CenterLeft7; CompanyLocation."Footer Text Center-Left 7")
                    {
                    }
                    column(FooterText_CenterRight1; CompanyLocation."Footer Text Center-Right 1")
                    {
                    }
                    column(FooterText_CenterRight2; CompanyLocation."Footer Text Center-Right 2")
                    {
                    }
                    column(FooterText_CenterRight3; CompanyLocation."Footer Text Center-Right 3")
                    {
                    }
                    column(FooterText_CenterRight4; CompanyLocation."Footer Text Center-Right 4")
                    {
                    }
                    column(FooterText_CenterRight5; CompanyLocation."Footer Text Center-Right 5")
                    {
                    }
                    column(FooterText_CenterRight6; CompanyLocation."Footer Text Center-Right 6")
                    {
                    }
                    column(FooterText_CenterRight7; CompanyLocation."Footer Text Center-Right 7")
                    {
                    }
                    column(FooterText_Right1; CompanyLocation."Footer Text Right 1")
                    {
                    }
                    column(FooterText_Right2; CompanyLocation."Footer Text Right 2")
                    {
                    }
                    column(FooterText_Right3; CompanyLocation."Footer Text Right 3")
                    {
                    }
                    column(FooterText_Right4; CompanyLocation."Footer Text Right 4")
                    {
                    }
                    column(FooterText_Right5; CompanyLocation."Footer Text Right 5")
                    {
                    }
                    column(FooterText_Right6; CompanyLocation."Footer Text Right 6")
                    {
                    }
                    column(FooterText_Right7; CompanyLocation."Footer Text Right 7")
                    {
                    }
                    column(FooterText_Right8; CompanyLocation."Footer Text Right 8")
                    {
                    }
                    column(FooterText_Right9; CompanyLocation."Footer Text Right 9")
                    {
                    }
                    column(ContinuedCaption; ContinuedCaptionLbl)
                    {
                    }
                    column(TypeOfPrint; TypeOfPrint)
                    {
                    }
                    column(CompanyAddrBlockLeft; ReportUtils.GetAddrBlockFromArray(CompanyAddrLeft))
                    {
                    }
                    column(CompanyAddrBlockRight; ReportUtils.GetAddrBlockFromArray(CompanyAddrRight))
                    {
                    }
                    column(DestAddrBlock; ReportUtils.GetAddrBlockFromArray(ShipToAddr))
                    {
                    }
                    column(DocNoCaption; DocNoCaptionLbl)
                    {
                    }
                    column(ShippingAgentCaption; ShippingAgentCaptionLbl)
                    {
                    }
                    column(ShipmentDateCaption; ShipmentDateCaptionLbl)
                    {
                    }
                    column(YourOrderCaption; YourOrderCaptionLbl)
                    {
                    }
                    column(CustomerNoCaption; CustomerNoCaptionLbl)
                    {
                    }
                    column(OrderNoCaption; OrderNoCaptionLbl)
                    {
                    }
                    column(ClerkCaption; ClerkCaptionLbl)
                    {
                    }
                    column(JobCaption; JobCaptionLbl)
                    {
                    }
                    column(CompanyInfo_VATRegNoCaption; CompanyInfo_VATRegNoCaptionLbl)
                    {
                    }
                    column(ShippingAgent_Name; ShippingAgent.Name)
                    {
                    }
                    column(DocHeader_ShipmentDate; "Posted Job Document Header"."Shipment Date")
                    {
                    }
                    column(DocHeader_YourOrder; "Posted Job Document Header"."Your order")
                    {
                    }
                    column(DocHeader_JobNo; "Posted Job Document Header"."Job No.")
                    {
                    }
                    column(DocHeader_CustomerNo; "Posted Job Document Header"."Sell-to Customer No.")
                    {
                    }
                    column(DocHeader_OrderNo; "Posted Job Document Header"."Order No.")
                    {
                    }
                    column(DocHeader_ShippingContact; "Posted Job Document Header"."Shipping Contact")
                    {
                    }
                    column(PurchPerson_Name; PurchPerson_Name)
                    {
                    }
                    column(PurchPerson_PhoneNo; PurchPerson_PhoneNo)
                    {
                    }
                    column(PurchPerson_FaxNo; PurchPerson_FaxNo)
                    {
                    }
                    column(PurchPerson_Email; PurchPerson_Email)
                    {
                    }
                    column(CompanyInfo_Homepage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfo_VATRegNo; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(PosCaption_JobShipPalletLine; JobShipPalletLine_PosCaptionLbl)
                    {
                    }
                    column(QtyCaption_JobShipPalletLine; JobShipPalletLine_QtyCaptionLbl)
                    {
                    }
                    column(UoMCaption_JobShipPalletLine; JobShipPalletLine_UoMCaptionLbl)
                    {
                    }
                    column(MeasuresCaption_JobShipPalletLine; JobShipPalletLine_MeasuresCaptionLbl)
                    {
                    }
                    column(WeightCaption_JobShipPalletLine; JobShipPalletLine_WeightCaptionLbl)
                    {
                    }
                    column(DescriptionCaption_JobShipPalletLine; JobShipPalletLine_DescriptionCaptionLbl)
                    {
                    }
                    column(DocHeader_JobDescription; JobDescription)
                    {
                    }
                    column(JobDescriptionCaption; C_KVS_JobDescCaptionLbl)
                    {
                    }
                    dataitem(HeaderText; "Posted Job Document Text")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("No.");
                        DataItemLinkReference = "Posted Job Document Header";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", Position, "Line No.") WHERE(Position = CONST("Beginning Text"), "Job Document" = CONST(true), "Document Line No." = CONST(0));
                        column(HeaderText_Text; Text)
                        {
                        }
                        column(HeaderText_Document_Type; "Document Type")
                        {
                        }
                        column(HeaderText_No_; "No.")
                        {
                        }
                        column(HeaderText_Document_Line_No_; "Document Line No.")
                        {
                        }
                        column(HeaderText_Type; Position)
                        {
                        }
                        column(HeaderText_Line_No_; "Line No.")
                        {
                        }
                    }
                    dataitem(DimensionLoop1; "Integer")
                    {
                        DataItemLinkReference = "Posted Job Document Header";
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(HeaderDim_DimText; DimText)
                        {
                        }
                        column(HeaderDim_Number; DimensionLoop1.Number)
                        {
                        }
                        column(HeaderDimCaption; HeaderDimCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                // START PSA010.stw
                                if not DimensionSetEntry.Find('-') then
                                    // STOP PSA010.stw
                                    CurrReport.Break;
                            end else
                                if not Continue then
                                    CurrReport.Break;

                            Clear(DimText);
                            Continue := false;
                            repeat
                                OldDimText := DimText;
                                if DimText = '' then
                                    DimText :=
                                      StrSubstNo(
                                       // START PSA010.stw
                                       '%1 - %2', DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code")
                                // STOP PSA010.stw
                                else
                                    DimText :=
                                      StrSubstNo(
                                        '%1; %2 - %3', DimText,
                                        // START PSA010.stw
                                        DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code");
                                // STOP PSA010.stw
                                if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                    DimText := OldDimText;
                                    Continue := true;
                                    exit;
                                end;
                            // START PSA010.stw
                            until DimensionSetEntry.Next = 0;
                            // STOP PSA010.stw
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break;
                            // START PSA010.stw
                            if "Posted Job Document Header"."Dimension Set ID" = 0 then begin
                                CurrReport.Break;
                            end;
                            DimensionSetEntry.Reset;
                            DimensionSetEntry.SetRange("Dimension Set ID", "Posted Job Document Header"."Dimension Set ID");
                            // STOP PSA010.stw
                        end;
                    }
                    dataitem("Posted Job Document Line"; "Posted Job Document Line")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                        DataItemLinkReference = "Posted Job Document Header";
                        DataItemTableView = SORTING("Document Type", "Document No.", "Line No.");
                        column(UoMCaption; UoMCaptionLbl)
                        {
                        }
                        column(DescriptionCaption; DescriptionCaptionLbl)
                        {
                        }
                        column(No_Caption; NoCaptionLbl)
                        {
                        }
                        column(QtyCaption; QtyCaptionLbl)
                        {
                        }
                        column(ShippingQtyCaption; ShippingQtyCaptionLbl)
                        {
                        }
                        column(WorkPackageCaption; WorkPackageCaptionLbl)
                        {
                        }
                        column(PositionCaption; PositionCaptionLbl)
                        {
                        }
                        column(Posted_Job_Document_Line_Document_Type; "Document Type")
                        {
                        }
                        column(Posted_Job_Document_Line_Document_No_; "Document No.")
                        {
                        }
                        column(Posted_Job_Document_Line_Line_No_; "Line No.")
                        {
                        }
                        column(UnitCostCaption; UnitCostCaption)
                        {
                        }
                        column(TotalCostCaption; TotalCostCaption)
                        {
                        }
                        column(RemainingQty; RemainingQty)
                        {
                        }
                        dataitem(LineHeader; "Posted Job Document Text")
                        {
                            DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("Document No."), "Document Line No." = FIELD("Line No.");
                            DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", Position, "Line No.") WHERE(Position = CONST("Beginning Text"), "Job Document" = CONST(true));
                            column(LineHeader_Text; Text)
                            {
                            }
                            column(LineHeader_Document_Type; "Document Type")
                            {
                            }
                            column(LineHeader_No_; "No.")
                            {
                            }
                            column(LineHeader_Document_Line_No_; "Document Line No.")
                            {
                            }
                            column(LineHeader_Type; Position)
                            {
                            }
                            column(LineHeader_Line_No_; "Line No.")
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa05.rd
                                if not LineHeader."Job Document" then
                                    CurrReport.Skip;
                                //stop psa05.rd
                            end;
                        }
                        dataitem(OutputHeading; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputHeading_Description; "Posted Job Document Line".Description)
                            {
                            }
                            column(PrintOutputHeading; PrintOutputHeading)
                            {
                            }
                            column(OutputHeading_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa04.rd
                                if "Posted Job Document Line".Type <> "Posted Job Document Line".Type::Heading then
                                    CurrReport.Break;
                                //stop psa04.rd

                                // Start psa09.dde, psa011.tmi
                                PrintOutputHeading := true;
                                // Stop psa09.dde, psa011.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa09.dde, psa011.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa09.dde, psa011.tmi
                            end;
                        }
                        dataitem(OutputBeginTotal; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputBeginTotal_PositionNo; "Posted Job Document Line"."Position No.")
                            {
                            }
                            column(OutputBeginTotal_Description; "Posted Job Document Line".Description)
                            {
                            }
                            column(PrintOutputBeginTotal; PrintOutputBeginTotal)
                            {
                            }
                            column(OutputBeginTotal_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa04.rd
                                if "Posted Job Document Line".Type <> "Posted Job Document Line".Type::"Begin-Total" then
                                    CurrReport.Break;
                                //stop psa04.rd

                                // Start psa09.dde, psa011.tmi
                                PrintOutputBeginTotal := true;
                                // Stop psa09.dde, psa011.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa09.dde, psa011.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa09.dde, psa011.tmi
                            end;
                        }
                        dataitem(OutputGLAccount; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputGLAccount_UnitOfMeasure; "Posted Job Document Line"."Unit of Measure")
                            {
                            }
                            column(OutputGLAccount_Description; "Posted Job Document Line".Description)
                            {
                            }
                            column(OutputGLAccount_No; "Posted Job Document Line"."No.")
                            {
                            }
                            column(OutputGLAccount_Quantity; "Posted Job Document Line".Quantity)
                            {
                            }
                            column(OutputGLAccount_WorkPackageCode; "Posted Job Document Line"."Work Package Code")
                            {
                            }
                            column(OutputGLAccount_InvoicingType; Format("Posted Job Document Line"."Invoicing Type"))
                            {
                            }
                            column(OutputGLAccount_PositionNo; "Posted Job Document Line"."Position No.")
                            {
                            }
                            column(PrintOutputGLAccount; PrintOutputGLAccount)
                            {
                            }
                            column(OutputGLAccount_Number; Number)
                            {
                            }
                            column(OutputGLAccount_Description2; "Posted Job Document Line"."Description 2")
                            {
                            }
                            column(OutputGLAccount_UnitCost; "Posted Job Document Line"."Unit Cost (LCY)")
                            {
                                DecimalPlaces = 2 : 2;
                            }
                            column(OutputGLAccount_TotalCost; "Posted Job Document Line"."Total Cost (LCY)")
                            {
                                DecimalPlaces = 2 : 2;
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start kpl00.mb
                                if "Posted Job Document Line".Type <> "Posted Job Document Line".Type::"Account (G/L)" then
                                    CurrReport.Break;
                                //stop kpl00.mb

                                // Start psa09.dde, psa011.tmi
                                PrintOutputGLAccount := true;
                                // Stop psa09.dde, psa011.tmi

                                // start kvs004.nu
                                CalculateCosts;
                                // stop kvs004.nu
                                // start kvs002.nu
                                SetCostFields;
                                // stop kvs002.nu
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa09.dde, psa011.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa09.dde, psa011.tmi
                            end;
                        }
                        dataitem(OutputItem; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputItem_Description; "Posted Job Document Line".Description)
                            {
                            }
                            column(OutputItem_No; "Posted Job Document Line"."No.")
                            {
                            }
                            column(OutputItem_UnitOfMeasure; "Posted Job Document Line"."Unit of Measure")
                            {
                            }
                            column(OutputItem_Quantity; "Posted Job Document Line".Quantity)
                            {
                            }
                            column(OutputItem_WorkPackageCode; "Posted Job Document Line"."Work Package Code")
                            {
                            }
                            column(OutputItem_InvoicingType; Format("Posted Job Document Line"."Invoicing Type"))
                            {
                            }
                            column(OutputItem_PositionNo; "Posted Job Document Line"."Position No.")
                            {
                            }
                            column(PrintOutputItem; PrintOutputItem)
                            {
                            }
                            column(OutputItem_Number; Number)
                            {
                            }
                            column(OutputItem_Description2; "Posted Job Document Line"."Description 2")
                            {
                            }
                            column(OutputItem_UnitCost; "Posted Job Document Line"."Unit Cost (LCY)")
                            {
                                DecimalPlaces = 2 : 2;
                            }
                            column(OutputItem_TotalCost; "Posted Job Document Line"."Total Cost (LCY)")
                            {
                                DecimalPlaces = 2 : 2;
                            }
                            column(OutputItem_ItemNoToPrint; ItemNoToPrint)
                            {
                            }
                            column(OutputItem_VendorName; VendorName)
                            {
                            }

                            trigger OnAfterGetRecord()
                            var
                                lItem: Record Item;
                            begin
                                if "Posted Job Document Line".Type <> "Posted Job Document Line".Type::Item then
                                    CurrReport.Break;

                                // Start psa09.dde, psa011.tmi
                                PrintOutputItem := true;
                                // Stop psa09.dde, psa011.tmi

                                // start kvs004.nu
                                CalculateCosts;
                                // stop kvs004.nu
                                // start kvs002.nu
                                SetCostFields;
                                // stop kvs002.nu
                                // HIS.DAKO++
                                if lItem.Get("Posted Job Document Line"."No.") then begin
                                    if lItem."Vendor Item No." <> '' then
                                        ItemNoToPrint := lItem."Vendor Item No."
                                    else
                                        ItemNoToPrint := "Posted Job Document Line"."No.";
                                    lItem.CalcFields("Vendor Name");
                                    VendorName := lItem."Vendor Name";
                                end;
                                // HIS.DAKO--
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa09.dde, psa011.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa09.dde, psa011.tmi
                            end;
                        }
                        dataitem(OutputRess; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputRess_Description; "Posted Job Document Line".Description)
                            {
                            }
                            column(OutputRess_No; "Posted Job Document Line"."No.")
                            {
                            }
                            column(OutputRess_UnitOfMeasure; "Posted Job Document Line"."Unit of Measure")
                            {
                            }
                            column(OutputRess_Quantity; "Posted Job Document Line".Quantity)
                            {
                            }
                            column(OutputRess_WorkPackageCode; "Posted Job Document Line"."Work Package Code")
                            {
                            }
                            column(OutputRess_InvoicingType; Format("Posted Job Document Line"."Invoicing Type"))
                            {
                            }
                            column(OutputRess_PositionNo; "Posted Job Document Line"."Position No.")
                            {
                            }
                            column(PrintOutputRess; PrintOutputRess)
                            {
                            }
                            column(OutputRess_Number; Number)
                            {
                            }
                            column(OutputRess_Description2; "Posted Job Document Line"."Description 2")
                            {
                            }
                            column(OutputRess_UnitCost; "Posted Job Document Line"."Unit Cost (LCY)")
                            {
                                DecimalPlaces = 2 : 2;
                            }
                            column(OutputRess_TotalCost; "Posted Job Document Line"."Total Cost (LCY)")
                            {
                                DecimalPlaces = 2 : 2;
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if "Posted Job Document Line".Type <> "Posted Job Document Line".Type::Resource then
                                    CurrReport.Break;

                                // Start psa09.dde, psa011.tmi
                                PrintOutputRess := true;
                                // Stop psa09.dde, psa011.tmi

                                // start kvs004.nu
                                CalculateCosts;
                                // stop kvs004.nu
                                // start kvs002.nu
                                SetCostFields;
                                // stop kvs002.nu
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa09.dde, psa011.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa09.dde, psa011.tmi
                            end;
                        }
                        dataitem(DimensionLoop2; "Integer")
                        {
                            DataItemLinkReference = "Posted Job Document Header";
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(LineDim_DimText; DimText)
                            {
                            }
                            column(LineDim_Number; DimensionLoop2.Number)
                            {
                            }
                            column(LineDimCaption; LineDimCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // START PSA010.stw
                                if Number = 1 then begin
                                    if not DimensionSetEntry.Find('-') then
                                        CurrReport.Break;
                                end else
                                    if not Continue then
                                        CurrReport.Break;

                                Clear(DimText);
                                Continue := false;
                                repeat
                                    OldDimText := DimText;
                                    if DimText = '' then
                                        DimText :=
                                          StrSubstNo(
                                           '%1 - %2', DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code")
                                    else
                                        DimText :=
                                          StrSubstNo(
                                            '%1; %2 - %3', DimText,
                                            DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code");
                                    if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                        DimText := OldDimText;
                                        Continue := true;
                                        exit;
                                    end;
                                until DimensionSetEntry.Next = 0;
                                // STOP PSA010.stw
                            end;

                            trigger OnPreDataItem()
                            begin
                                // START PSA010.stw
                                if not ShowInternalInfo then
                                    CurrReport.Break;
                                if "Posted Job Document Line"."Dimension Set ID" = 0 then begin
                                    CurrReport.Break;
                                end;
                                DimensionSetEntry.Reset;
                                DimensionSetEntry.SetRange("Dimension Set ID", "Posted Job Document Line"."Dimension Set ID");
                                // STOP PSA010.stw
                            end;
                        }
                        dataitem(OutputComment; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputComment_Description; "Posted Job Document Line".Description)
                            {
                            }
                            column(PrintOutputComment; PrintOutputComment)
                            {
                            }
                            column(OutputComment_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if "Posted Job Document Line".Type <> 3 then
                                    CurrReport.Break;

                                // Start psa09.dde, psa011.tmi
                                PrintOutputComment := true;
                                // Stop psa09.dde, psa011.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa09.dde, psa011.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa09.dde, psa011.tmi
                            end;
                        }
                        dataitem(OutputEndTotal; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputEndTotal_Description; "Posted Job Document Line".Description)
                            {
                            }
                            column(OutputEndTotal_PositionNo; "Posted Job Document Line"."Position No.")
                            {
                            }
                            column(PrintOutputEndTotal; PrintOutputEndTotal)
                            {
                            }
                            column(OutputEndTotal_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa04.rd
                                if "Posted Job Document Line".Type <> "Posted Job Document Line".Type::"End-Total" then
                                    CurrReport.Break;
                                //stop psa04.rd

                                // Start psa09.dde, psa011.tmi
                                PrintOutputEndTotal := true;
                                // Stop psa09.dde, psa011.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa09.dde, psa011.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa09.dde, psa011.tmi
                            end;
                        }
                        dataitem(LineFooter; "Posted Job Document Text")
                        {
                            DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("Document No."), "Document Line No." = FIELD("Line No.");
                            DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", Position, "Line No.") WHERE(Position = CONST("Ending Text"), "Job Document" = CONST(true));
                            column(LineFooter_Text; Text)
                            {
                            }
                            column(LineFooter_Document_Type; "Document Type")
                            {
                            }
                            column(LineFooter_No_; "No.")
                            {
                            }
                            column(LineFooter_Document_Line_No_; "Document Line No.")
                            {
                            }
                            column(LineFooter_Type; Position)
                            {
                            }
                            column(LineFooter_Line_No_; "Line No.")
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                //start psa05.rd
                                if not LineFooter."Job Document" then
                                    CurrReport.Skip;
                                //stop psa05.rd
                            end;
                        }
                        dataitem("Item Ledger Entry"; "Item Ledger Entry")
                        {
                            DataItemLink = "Document No." = FIELD("Document No."), "Document Line No." = FIELD("Line No.");
                            DataItemTableView = SORTING("Document No.", "Document Type", "Document Line No.");
                            column(PrintReservationEntryHeader; ItemLedgEntryHeader)
                            {
                            }
                            column(Quantity; -Quantity)
                            {
                            }
                            column(Item_Ledger_Entry__Lot_No__; "Lot No.")
                            {
                            }
                            column(Item_Ledger_Entry__Serial_No__; "Serial No.")
                            {
                            }
                            column(ShipmentQtyCaption; ShipmentQtyCaptionLbl)
                            {
                            }
                            column(Item_Ledger_Entry__Lot_No__Caption; FieldCaption("Lot No."))
                            {
                            }
                            column(Item_Ledger_Entry__Serial_No__Caption; FieldCaption("Serial No."))
                            {
                            }
                            column(Item_Ledger_Entry_Entry_No_; "Entry No.")
                            {
                            }
                            column(Item_Ledger_Entry_Document_No_; "Document No.")
                            {
                            }
                            column(Item_Ledger_Entry_Document_Line_No_; "Document Line No.")
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // Start psa09.dde, psa011.tmi
                                ItemLedgEntryCounter := ItemLedgEntryCounter + 1;
                                if ItemLedgEntryCounter = 1 then begin
                                    ItemLedgEntryHeader := true;
                                end else begin
                                    ItemLedgEntryHeader := false;
                                end;
                                // Stop psa09.dde, psa011.tmi
                            end;

                            trigger OnPostDataItem()
                            begin
                                // Start psa09.dde, psa011.tmi
                                ItemLedgEntryHeader := false;
                                // Stop psa09.dde, psa011.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                if "Posted Job Document Line".Type <> "Posted Job Document Line".Type::Item then
                                    CurrReport.Break;

                                if not Item.Get("Posted Job Document Line"."No.") or (Item."Item Tracking Code" = '') then
                                    CurrReport.Break;

                                // Start psa09.dde, psa011.tmi
                                ItemLedgEntryCounter := 0;
                                ItemLedgEntryHeader := false;
                                // Stop psa09.dde, psa011.tmi
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            FirstPage := false;
                            //start psa04.rd
                            if Indention = 0 then
                                IndentStr := ''
                            else
                                IndentStr := PadStr(IndentStr, (Indention - 1) * 2);
                            //stop psa04.rd
                            // HIS.DAKO++
                            RemainingQty := GetRemainingQty("Posted Job Document Line");
                            // HIS.DAKO--
                        end;

                        trigger OnPreDataItem()
                        begin
                            MoreLines := Find('+');
                            while MoreLines and (Description = '') and ("No." = '') and (Quantity = 0) do
                                MoreLines := Next(-1) <> 0;
                            if not MoreLines then
                                CurrReport.Break;
                            SetRange("Line No.", 0, "Line No.");
                        end;
                    }
                    dataitem(Total; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(TotalAmount; TotalAmount)
                        {
                        }
                        column(TotalCaption; TotalCaption)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // start kvs004.nu
                            case TypeOfPrint of
                                TypeOfPrint::"ohne Preise":
                                    begin
                                        TotalCaption := '';
                                    end;
                                TypeOfPrint::"mit Preisen":
                                    begin
                                        TotalCaption := StrSubstNo(C_KVS_TotalCaptionLbl, GLSetup."Currency Code For EURO");
                                    end;
                                TypeOfPrint::Packschein:
                                    begin
                                        TotalCaption := '';
                                    end;
                            end;
                            // stop kvs004.nu
                        end;
                    }
                    dataitem("Post. Job Shipment Pallet Line"; "Post. Job Shipment Pallet Line")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                        DataItemLinkReference = "Posted Job Document Header";
                        DataItemTableView = SORTING("Document Type", "Document No.", "Line No.");
                        column(LineNo_JobShipPalletLine; "Line No.")
                        {
                        }
                        column(PosNo_JobShipPalletLine; Position)
                        {
                        }
                        column(Quantity_JobShipPalletLine; Quantity)
                        {
                        }
                        column(UoM_JobShipPalletLine; "Unit of Measure")
                        {
                        }
                        column(Measures_JobShipPalletLine; Measures)
                        {
                        }
                        column(Weight_JobShipPalletLine; Weight)
                        {
                        }
                        column(Description_JobShipPalletLine; Description)
                        {
                        }
                    }
                    dataitem(LineText; "Posted Job Document Text")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("No.");
                        DataItemLinkReference = "Posted Job Document Header";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", Position, "Line No.") WHERE(Position = CONST("Ending Text"), "Job Document" = CONST(true), "Document Line No." = CONST(0));
                        column(LineText_Text; Text)
                        {
                        }
                        column(LineText_Document_Type; "Document Type")
                        {
                        }
                        column(LineText_No_; "No.")
                        {
                        }
                        column(LineText_Document_Line_No_; "Document Line No.")
                        {
                        }
                        column(LineText_Type; Position)
                        {
                        }
                        column(LineText_Line_No_; "Line No.")
                        {
                        }
                    }
                    dataitem(Total2; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(PrintShipToAddr; PrintShipToAddr)
                        {
                        }
                        column(ShipmentAddressCaption; ShipmentAddressCaptionLbl)
                        {
                        }
                        column(Total2_Number; Number)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // Start psa09.dde, psa011.tmi
                            PrintShipToAddr := true;
                            // Stop psa09.dde, psa011.tmi
                        end;

                        trigger OnPreDataItem()
                        begin
                            // Start psa09.dde, psa011.tmi
                            PrintShipToAddr := false;
                            // Stop psa09.dde, psa011.tmi

                            if not ShowCustAddr then
                                CurrReport.Break;
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := Text001;
                    CurrReport.PageNo := 1;

                    //start kpl00.mb
                    FirstPage := true;
                    //stop kpl00.mb
                    // Start psa09.dde
                    if Number > 1 then begin
                        // start psa011.tmi
                        OutputNo += 1;
                        // stop psa011.tmi
                    end;
                    // Stop psa09.dde

                    // start kvs004.nu
                    TotalAmount := 0;
                    // stop kvs004.nu
                end;

                trigger OnPostDataItem()
                begin
                    //IF NOT CurrReport.PREVIEW THEN
                    //  ShptCountPrinted.RUN("Sales Shipment Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := 1 + Abs(NoOfCopies);
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);

                    // Start psa09.dde, psa011.tmi
                    OutputNo := 1;
                    // Stop psa09.dde, psa011.tmi
                end;
            }

            trigger OnAfterGetRecord()
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");
                // HIS109.DAKO++
                CheckCompanyLocationLanguage("Language Code");
                // HIS109.DAKO--
                // HIS079.DAKO++
                No_Text := "No.";
                // HIS079.DAKO--
                // start kvs002.nu + kvs005.nu
                case TypeOfPrint of
                    TypeOfPrint::"ohne Preise":
                        begin
                            DocCaption := DocCaptionLbl;
                            UnitCostCaption := '';
                            TotalCostCaption := '';
                            // start kvs006.nu
                            JobDescription := '';
                            // stop kvs006.nu
                        end;
                    TypeOfPrint::"mit Preisen":
                        begin
                            DocCaption := C_KVS_IntShipmentCaptionLbl;
                            // HIS079.DAKO++
                            No_Text += '-I';
                            // HIS079.DAKO--
                            // start kvs004.nu
                            //UnitCostCaption := C_KVS_UnitCostCaptionLbl;
                            //TotalCostCaption := C_KVS_TotalCostCaptionLbl;
                            UnitCostCaption := StrSubstNo(C_KVS_UnitCostCaptionLbl, GLSetup."Currency Code For EURO");
                            TotalCostCaption := StrSubstNo(C_KVS_TotalCostCaptionLbl, GLSetup."Currency Code For EURO");
                            // stop kvs004.nu
                            // start kvs006.nu
                            JobDescription := '';
                            // stop kvs006.nu
                        end;
                    TypeOfPrint::Packschein:
                        begin
                            DocCaption := C_KVS_PackingCaptionLbl;
                            UnitCostCaption := '';
                            TotalCostCaption := '';
                            // start kvs006.nu
                            CalcFields("Job Description");
                            JobDescription := "Job Description";
                            // stop kvs006.nu
                        end;
                end;
                // stop kvs002.nu + kvs005.nu

                // start PSA012.tmi
                // start kvs002.nu
                //DocTextTranslation.GetLanguage("Language Code");
                // stop kvs002.nu
                // stop PSA012.tmi

                // start psa011.tmi
                //FormatAddr.Company(CompanyAddr,CompanyInfo);

                if not PrintOnNotePaper then begin
                    case SalesSetup."Logo Position on Documents" of
                        SalesSetup."Logo Position on Documents"::Left,
                        SalesSetup."Logo Position on Documents"::Center:
                            begin
                                FormatAddr.Company(CompanyAddrRight, CompanyInfo);
                            end;
                        SalesSetup."Logo Position on Documents"::Right,
                        SalesSetup."Logo Position on Documents"::"No Logo":
                            begin
                                FormatAddr.Company(CompanyAddrLeft, CompanyInfo);
                            end;
                    end;
                end else begin
                    Clear(CompanyInfoLeft.Picture);
                    Clear(CompanyInfoCenter.Picture);
                    Clear(CompanyInfoRight.Picture);
                end;
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop psa011.tmi

                // start kvs002.nu
                //IF "Salesperson Code" = '' THEN BEGIN
                //  SalesPurchPerson.INIT;
                //  SalesPersonText := '';
                //END ELSE BEGIN
                //  SalesPurchPerson.GET("Salesperson Code");
                //  SalesPersonText := Text000;
                //END;
                //IF "Your Reference" = '' THEN
                //  ReferenceText := ''
                //ELSE
                //  ReferenceText := FIELDCAPTION("Your Reference");
                // stop kvs002.nu

                FormatAddr.JobPostShptShipTo(ShipToAddr, "Posted Job Document Header");

                // start kvs001.nu
                // start kvs002.nu
                //IF NOT Job.GET("Job No.") THEN BEGIN
                //  Job.INIT;
                //END;

                //PlaceOfPerformance := "Ship-to Name";
                //IF "Ship-to Address" <> '' THEN BEGIN
                //  PlaceOfPerformance := STRSUBSTNO('%1, %2',PlaceOfPerformance,"Ship-to Address");
                //END;
                //IF "Ship-to Address 2" <> '' THEN BEGIN
                //  PlaceOfPerformance := STRSUBSTNO('%1, %2',PlaceOfPerformance,"Ship-to Address 2");
                //END;
                //IF "Ship-to City" <> '' THEN BEGIN
                //  PlaceOfPerformance := STRSUBSTNO('%1, %2 %3',PlaceOfPerformance,"Ship-to Post Code","Ship-to City");
                //END;
                // stop kvs002.nu
                // stop kvs001.nu
                // start kvs002.nu
                if Purchaser.Get("Purchaser Code") then begin
                    PurchPerson_Name := Purchaser.Name;
                    PurchPerson_PhoneNo := Purchaser."Phone No.";
                    PurchPerson_FaxNo := Purchaser."Fax No.";
                    PurchPerson_Email := Purchaser."E-Mail";
                end;
                if PurchPerson_PhoneNo = '' then begin
                    PurchPerson_PhoneNo := CompanyInfo."Phone No.";
                end;
                if PurchPerson_FaxNo = '' then begin
                    PurchPerson_FaxNo := CompanyInfo."Fax No.";
                end;
                if PurchPerson_Email = '' then begin
                    PurchPerson_Email := CompanyInfo."E-Mail";
                end;

                if not ShippingAgent.Get("Shipping Agent Code") then begin
                    ShippingAgent.Init;
                end;
                // stop kvs002.nu
            end;

            trigger OnPreDataItem()
            begin
                // start psa011.tmi
                //CompanyInfo.GET;
                // stop psa011.tmi
                // start kvs002.nu
                if SenderWindow = '' then
                    // stop kvs002.nu
                    Info;
                // start zpe010.tmi
                if not CurrReport.Preview then
                    DocumentDispSingleInstance.SetLastOutputMode(2)
                else
                    DocumentDispSingleInstance.SetLastOutputMode(0);
                // stop zpe010.tmi
            end;
        }
        dataitem(StaticData; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
            column(LogoPicture; CompanyInfo.Picture)
            {
            }
            column(LogoPos; LogoPos)
            {
            }
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(NoOfCopies; NoOfCopies)
                    {
                        Caption = 'No. of Copies';
                    }
                    field(PrintOnNotePaper; PrintOnNotePaper)
                    {
                        Caption = 'Print on Notepaper';
                    }
                    field(PrintAs; TypeOfPrint)
                    {
                        Caption = 'Print as';
                    }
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
        // start psa011.tmi
        CompanyInfo.Get;
        SalesSetup.Get;
        // start kvs004.nu
        JobsSetup.Get;
        GLSetup.Get;
        // stop kvs004.nu

        LogoPos := 0;
        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    CompanyInfoLeft.Get;
                    // start psa011.tmi
                    //CompanyInfoLeft.CALCFIELDS(Picture);
                    LogoPos := 1;
                    // stop psa011.tmi
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    CompanyInfoCenter.Get;
                    // start psa011.tmi
                    //CompanyInfoCenter.CALCFIELDS(Picture);
                    LogoPos := 2;
                    // stop psa011.tmi
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    CompanyInfoRight.Get;
                    // start psa011.tmi
                    //CompanyInfoRight.CALCFIELDS(Picture);
                    LogoPos := 3;
                    // stop psa011.tmi
                end;
        end;

        // start psa011.tmi
        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // stop psa011.tmi

        // start kvs001.nu
        // start kvs002.nu
        //CompanyAddr[1] := CompanyInfo.Name;
        //CompanyAddr[2] := CompanyInfo."Name 2";
        //CompanyAddr[3] := STRSUBSTNO('%1, %2 %3',CompanyInfo.Address,CompanyInfo."Post Code",CompanyInfo.City);
        // stop kvs002.nu
        // stop kvs001.nu

        // Start kvs002.nu
        CheckCompanyLocationAddr;
        // Stop kvs002.nu
    end;

    var
        Text001: Label 'COPY';
        Text003: Label 'Page %1';
        CompanyInfo: Record "Company Information";
        CompanyInfoLeft: Record "Company Information";
        CompanyInfoCenter: Record "Company Information";
        CompanyInfoRight: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        Language: Record Language;
        Item: Record Item;
        DimensionSetEntry: Record "Dimension Set Entry";
        FormatAddr: Codeunit "Format Address";
        ShipToAddr: array[10] of Text[50];
        CompanyAddrLeft: array[10] of Text[50];
        CompanyAddrRight: array[10] of Text[50];
        DimText: Text[120];
        OldDimText: Text[75];
        SenderWindow: Text[200];
        IndentStr: Text[30];
        CopyText: Text[30];
        No_Text: Text[40];
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        ShowCustAddr: Boolean;
        FirstPage: Boolean;
        PrintOnNotePaper: Boolean;
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        MoreLines: Boolean;
        OutputNo: Integer;
        PrintShipToAddr: Boolean;
        PrintOutputHeading: Boolean;
        PrintOutputBeginTotal: Boolean;
        PrintOutputGLAccount: Boolean;
        PrintOutputItem: Boolean;
        PrintOutputRess: Boolean;
        PrintOutputComment: Boolean;
        PrintOutputEndTotal: Boolean;
        ItemLedgEntryCounter: Integer;
        ItemLedgEntryHeader: Boolean;
        CustomerCaptionLbl: Label 'Customer';
        DocDateCaptionLbl: Label 'Date';
        HomepageCaptionLbl: Label 'Home Page';
        EMailCaptionLbl: Label 'E-Mail';
        FaxNoCaptionLbl: Label 'Fax No.';
        PhoneNoCaptionLbl: Label 'Phone';
        DocCaptionLbl: Label 'Shipment';
        PageCaptionLbl: Label 'Page';
        LineDimCaptionLbl: Label 'Line Dimensions';
        HeaderDimCaptionLbl: Label 'Header Dimensions';
        UoMCaptionLbl: Label 'Unit of Measure';
        DescriptionCaptionLbl: Label 'Description';
        NoCaptionLbl: Label 'No.';
        ShippingQtyCaptionLbl: Label 'Shipping Qty.';
        WorkPackageCaptionLbl: Label 'Work Package';
        PositionCaptionLbl: Label 'Position';
        ShipmentQtyCaptionLbl: Label 'Qty. to Ship';
        QtyCaptionLbl: Label 'Qty.';
        ShipmentAddressCaptionLbl: Label 'Ship-to Address';
        ContinuedCaptionLbl: Label 'Continued';
        LogoPos: Integer;
        CompanyLocation: Record "Company Location";
        Purchaser: Record "Salesperson/Purchaser";
        ShippingAgent: Record "Shipping Agent";
        JobsSetup: Record "Jobs Setup";
        GLSetup: Record "General Ledger Setup";
        ReportUtils: Codeunit "Report Utilities";
        TypeOfPrint: Option "ohne Preise","mit Preisen",Packschein;
        DocCaption: Text[30];
        PurchPerson_PhoneNo: Text[30];
        PurchPerson_Email: Text[80];
        PurchPerson_FaxNo: Text[30];
        PurchPerson_Name: Text[50];
        UnitCostCaption: Text[30];
        TotalCostCaption: Text[30];
        ShippingAgentCaptionLbl: Label 'Ship. Agent';
        DocNoCaptionLbl: Label 'Shipment no.';
        ShipmentDateCaptionLbl: Label 'Shipment date';
        YourOrderCaptionLbl: Label 'Your order';
        CustomerNoCaptionLbl: Label 'Customer No.';
        OrderNoCaptionLbl: Label 'Order No.';
        ClerkCaptionLbl: Label 'Contact';
        JobCaptionLbl: Label 'Job No.';
        CompanyInfo_VATRegNoCaptionLbl: Label 'Our VAT Reg. No.';
        JobShipPalletLine_PosCaptionLbl: Label 'Position';
        JobShipPalletLine_QtyCaptionLbl: Label 'Qty.';
        JobShipPalletLine_UoMCaptionLbl: Label 'Unit';
        JobShipPalletLine_MeasuresCaptionLbl: Label 'Measures';
        JobShipPalletLine_WeightCaptionLbl: Label 'Weight kg';
        JobShipPalletLine_DescriptionCaptionLbl: Label 'Description';
        C_KVS_IntShipmentCaptionLbl: Label 'internal SHIPMENT';
        C_KVS_PackingCaptionLbl: Label 'PACKING NOTE';
        C_KVS_UnitCostCaptionLbl: Label 'Unit Cost in %1';
        C_KVS_TotalCostCaptionLbl: Label 'Amount in %1';
        TotalAmount: Decimal;
        TotalCaption: Text[30];
        C_KVS_TotalCaptionLbl: Label 'Total %1 excl. VAT';
        C_KVS_JobDescCaptionLbl: Label 'Job';
        JobDescription: Text[50];
        DocumentDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML;
        RemainingQty: Decimal;
        ItemNoToPrint: Code[20];
        VendorName: Text[100];

    local procedure Info()
    begin
        if not PrintOnNotePaper then begin
            // start kvs001.nu
            if CompanyInfo."Letter Short Address" <> '' then begin
                SenderWindow := CompanyInfo."Letter Short Address";
            end else begin
                // stop kvs001.nu
                SenderWindow :=
                  CompanyInfo.Name + '   ' +
                  CompanyInfo.Address + '   ' +
                  CompanyInfo."Post Code" + ' ' +
                  CompanyInfo.City + ' ' +
                  CompanyInfo.County;
            end;
        end;
    end;

    local procedure _KVSF_()
    begin
    end;

    local procedure CheckCompanyLocationAddr()
    var
        UserSetupLoc: Record "User Setup";
    begin
        // start kvs002.nu
        UserSetupLoc.Get(UserId);
        if CompanyLocation.Get(UserSetupLoc."Company Location Code") then begin
            CompanyInfo.Name := CompanyLocation.Name;
            CompanyInfo."Name 2" := CompanyLocation."Name 2";
            CompanyInfo.Address := CompanyLocation.Address;
            CompanyInfo."Address 2" := CompanyLocation."Address 2";
            CompanyInfo.City := CompanyLocation.City;
            CompanyInfo."Post Code" := CompanyLocation."Post Code";
            CompanyInfo."Phone No." := CompanyLocation."Phone No.";
            CompanyInfo."Fax No." := CompanyLocation."Fax No.";
            CompanyInfo."Country/Region Code" := CompanyLocation."Country/Region Code";
            CompanyInfo."E-Mail" := CompanyLocation."E-Mail";
            CompanyInfo."Home Page" := CopyStr(CompanyLocation."Home Page", 1, 80);
            SenderWindow := CompanyLocation."Letter Short Address";
            CompanyLocation.CalcFields("Footer Logo");
        end;
        // stop kvs002.nu
    end;

    local procedure SetCostFields()
    begin
        // start kvs002.nu
        case TypeOfPrint of
            TypeOfPrint::"ohne Preise":
                begin
                    "Posted Job Document Line"."Unit Cost (LCY)" := 0;
                    "Posted Job Document Line"."Total Cost (LCY)" := 0;
                    // start kvs004.nu
                    TotalAmount := 0;
                    // stop kvs004.nu
                end;
            TypeOfPrint::"mit Preisen":
                begin
                end;
            TypeOfPrint::Packschein:
                begin
                    "Posted Job Document Line"."Unit Cost (LCY)" := 0;
                    "Posted Job Document Line"."Total Cost (LCY)" := 0;
                    // start kvs004.nu
                    TotalAmount := 0;
                    // stop kvs004.nu
                end;
        end;
        // stop kvs002.nu
    end;

    local procedure CalculateCosts()
    begin
        // start kvs004.nu
        if JobsSetup."Overhead Surcharge %" <> 0 then begin
            //"Posted Job Document Line"."Unit Cost (LCY)" := "Posted Job Document Line"."Unit Cost (LCY)" + (("Posted Job Document Line"."Unit Cost (LCY)" / 100) * JobsSetup."Overhead surcharge %");
            "Posted Job Document Line"."Unit Cost (LCY)" := Round("Posted Job Document Line"."Unit Cost (LCY)" + (("Posted Job Document Line"."Unit Cost (LCY)" / 100) * JobsSetup."Overhead Surcharge %"), 0.01);
            //"Posted Job Document Line"."Total Cost (LCY)" := "Posted Job Document Line"."Total Cost (LCY)" + (("Posted Job Document Line"."Total Cost (LCY)" / 100) * JobsSetup."Overhead surcharge %");
            "Posted Job Document Line"."Total Cost (LCY)" := "Posted Job Document Line"."Unit Cost (LCY)" * "Posted Job Document Line"."Quantity (Base)";
        end;
        // HIS079.DAKO++
        /*
        "Posted Job Document Line"."Unit Cost (LCY)" := ROUND("Posted Job Document Line"."Unit Cost (LCY)",0.01,'=');
        "Posted Job Document Line"."Total Cost (LCY)" := ROUND("Posted Job Document Line"."Total Cost (LCY)",0.01,'=');
        */
        // HIS079.DAKO--
        TotalAmount := TotalAmount + "Posted Job Document Line"."Total Cost (LCY)";
        // stop kvs004.nu

    end;

    local procedure _HIS_()
    begin
    end;

    local procedure CheckCompanyLocationLanguage(pLanguageCode: Code[10])
    var
        rLocDocText: Record "Location Document Text";
        UserSetupLoc: Record "User Setup";
    begin
        // HIS109.Dako++
        if pLanguageCode = '' then
            exit;
        UserSetupLoc.Get(UserId);
        if CompanyLocation.Get(UserSetupLoc."Company Location Code") then begin
            CompanyLocation.CalcFields("Footer Logo");
            rLocDocText.SetRange("Company Location Code", CompanyLocation.Code);
            rLocDocText.SetRange("Language Code", pLanguageCode);
            if rLocDocText.FindFirst then begin
                CompanyLocation."Footer Text Left 1" := rLocDocText."Footer Text Left 1";
                CompanyLocation."Footer Text Left 2" := rLocDocText."Footer Text Left 2";
                CompanyLocation."Footer Text Left 3" := rLocDocText."Footer Text Left 3";
                CompanyLocation."Footer Text Left 4" := rLocDocText."Footer Text Left 4";
                CompanyLocation."Footer Text Left 5" := rLocDocText."Footer Text Left 5";
                CompanyLocation."Footer Text Left 6" := rLocDocText."Footer Text Left 6";
                CompanyLocation."Footer Text Left 7" := rLocDocText."Footer Text Left 7";
                CompanyLocation."Footer Text Left 8" := rLocDocText."Footer Text Left 8";
                CompanyLocation."Footer Text Left 9" := rLocDocText."Footer Text Left 9";
                CompanyLocation."Footer Text Right 1" := rLocDocText."Footer Text Right 1";
                CompanyLocation."Footer Text Right 2" := rLocDocText."Footer Text Right 2";
                CompanyLocation."Footer Text Right 3" := rLocDocText."Footer Text Right 3";
                CompanyLocation."Footer Text Right 4" := rLocDocText."Footer Text Right 4";
                CompanyLocation."Footer Text Right 5" := rLocDocText."Footer Text Right 5";
                CompanyLocation."Footer Text Right 6" := rLocDocText."Footer Text Right 6";
                CompanyLocation."Footer Text Right 7" := rLocDocText."Footer Text Right 7";
                CompanyLocation."Footer Text Right 8" := rLocDocText."Footer Text Right 8";
                CompanyLocation."Footer Text Right 9" := rLocDocText."Footer Text Right 9";
            end;
        end;
        // HIS109.Dako++
    end;

    local procedure GetRemainingQty(JobDocLine: Record "Posted Job Document Line"): Decimal
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        JobBudgetLine.SetRange("Job No.", JobDocLine."Job No.");
        //JobBudgetLine.SETRANGE(Type,JobDocLine.Type);
        JobBudgetLine.SetRange("No.", JobDocLine."No.");
        JobBudgetLine.SetRange("Work Package Code", JobDocLine."Work Package Code");
        JobBudgetLine.SetRange("To-Do No.", JobDocLine."To-Do No.");
        //JobBudgetLine.SETRANGE(Status,JobBudgetLine.Status::"In Progress");
        if JobBudgetLine.FindLast then begin
            JobBudgetLine.CalcFields(Quantity);
            exit(JobBudgetLine.Quantity);
        end else
            exit(0);
    end;
}

