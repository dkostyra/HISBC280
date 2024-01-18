report 50026 "HISHIN - Sales Shipment"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION Framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // MKL  Michael Kahlert
    // IKR  Ilona Kruck
    // MS   Matthias Schubert
    // SM   Stefan Martin
    // TMI  Thomas Milz
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-05-17  MKL  01-02        Extended "CustAddr", "CompanyAddr", "ShipToAddr"  dimensions from 8 to 11
    //                                   Added three new address fields in adress section
    // 02  2008-07-31  IKR  01-12        Redesign Report, Extended "PrintOnNotePaper" in Option Requestfilter, Modified Header
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, LineDimension: OnPredataitem
    //                                   - Used filter of the document text lines corrected
    // 04  2009-01-05  MS   01-12.KuQS04 Bugfixing in design:
    //                                   - correction of printing first header or following headers
    // 05  2009-07-15  SM   01-12.KuQS08 CustAddr was print instead of ShiptToPrint in header
    // 06  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 07  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Sales Shipment Line - OnAfterGetrecord)
    // 08  2010-10-28  MS   01-12.03     support of new field Cust."Shipment Copies":
    //                                   - Sales Shipment Header - OnAfterGetRecord
    //                                   - CopyLoop - OnPreDataItem
    // 09  2011-12-12  CMU  01-18.05     Created RDLC Layout and set fields in Sections
    // 10  2012-03-26  NU   01-06.11     Print empty lines in HeaderText and FooterText
    // 11  2012-07-09  MBA  01-20        implement ELO Print
    // 12  2012-09-18  TMI  00-31.02     Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    // 13  2012-10-02  DDE  01-21        use KFW field 5048888 "Assigned UserID" instead Standard field 9000 "Assigned User ID"
    // 14  2013-06-05  TMI  KT131        Performance improved by new date item for static elements (Logo)
    // 15  2013-07-23  TMI  KT557        Redesign MainTable and Dataitems used
    //                                   - Using unique naming of fields in Dataset
    //                                   - Correct visibility on Description2 lines, when indent string is added
    //                                   - Corrected ouput order of Description 1 and 2
    //                                   - Corrected Visibility of empty lines
    //                                   - Ensure Description2 is shown for all linetypes, if filled
    // 16  2013-08-06  TMI  KT557        Sync Trade Code cleanup
    // 17  2013-11-20  TMI  KT557        Correct visibility of DocHeader/Footer if first line is empty
    // 18  2013-12-11  TMI  305          Integrate dynamic line format feature
    //                                   Add possibility to force page break during printing MainTable
    //                                   Summarize sections required for MainTable
    //                 TMI  360          Change printing of document text
    // 19  2014-07-03  TMI  428          Report optimization
    //                                   - layout improved
    //                                   - unique field names in header part of the dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    // 20  2014-08-20  TMI               QS Layout fixes
    // 21  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 22  2015-03-02  MR   682          ECM-Bridge
    // 23  2015-07-03  DDE  808          ECM-Bridge Layout Customizations
    // 024 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 025 2015-11-03  TMI  765          Cleanup 2015
    // 026 2016-02-22  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 027 2016-04-05  MFS  1157         Check SingleInstance for PrintOnNotePaper
    // 028 2016-04-05  mr   1170         DocId only if NAS is printing
    // 
    // ---------------------------------------------------------------
    // KUMAvision AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // EPE Eduard Penner
    // MR  Michael Romano
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2009-09-04  epe  43-04        Section "GLAccItemRessFACharge - Body(2)" added: print of indication of Consignment transaction
    // 02  2009-11-04  epe  01-05        QS: HeadLineText, Body 1: SectionHeight modified (840 --> 423)
    // 03  2010-06-30  MR   00-06        RDLC deleted to start CC-Report out of RTC
    // 04  2012-11-16  TMI  01-12.01     merge TRD extenions to RDLC
    // 05  2014-08-08  mr   437          ELO FactBoxes deleted
    // 006 2015-12-11  mr                Upgrade to NAV2016
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-10-18  TMI     170          Copy from R208 for HIN
    // 007 2020-06-09  stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HINSalesShipment.rdlc';

    Caption = 'Sales - Shipment';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Shipment Header"; "Sales Shipment Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales Shipment';
            column(DocHeader_No; "No.")
            {
            }
            column(DocumentID; DocumentID)
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(OutputNo; OutputNo)
                {
                }
                dataitem(StaticDocData; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(NoOfCopies; NoOfCopies)
                    {
                    }
                    column(PrintOnNote; Format(PrintOnNotePaper, 0, 2))
                    {
                    }
                    column(CopyText; CopyText)
                    {
                    }
                    column(ContinuedCaption; ContinuedCaptionLbl)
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
                    column(ShipToAddrBlock; ReportUtils.GetAddrBlockFromArray(ShipToAddr))
                    {
                    }
                    column(InvoiceToAddrBlock; ReportUtils.GetAddrBlockFromArray(CustAddr))
                    {
                    }
                    column(ShipmentAddressCaption; '')
                    {
                    }
                    column(InvoiceAddressCaption; InvoiceAddressCaption)
                    {
                    }
                    column(FooterText_Left1; DocTextTranslation."Footer Text Left 1")
                    {
                    }
                    column(FooterText_Left2; DocTextTranslation."Footer Text Left 2")
                    {
                    }
                    column(FooterText_Left3; DocTextTranslation."Footer Text Left 3")
                    {
                    }
                    column(FooterText_Left4; DocTextTranslation."Footer Text Left 4")
                    {
                    }
                    column(FooterText_Center_Left1; DocTextTranslation."Footer Text Center-Left 1")
                    {
                    }
                    column(FooterText_Center_Left2; DocTextTranslation."Footer Text Center-Left 2")
                    {
                    }
                    column(FooterText_Center_Left3; DocTextTranslation."Footer Text Center-Left 3")
                    {
                    }
                    column(FooterText_Center_Left4; DocTextTranslation."Footer Text Center-Left 4")
                    {
                    }
                    column(FooterText_Center_Right1; DocTextTranslation."Footer Text Center-Right 1")
                    {
                    }
                    column(FooterText_Center_Right2; DocTextTranslation."Footer Text Center-Right 2")
                    {
                    }
                    column(FooterText_Center_Right3; DocTextTranslation."Footer Text Center-Right 3")
                    {
                    }
                    column(FooterText_Center_Right4; DocTextTranslation."Footer Text Center-Right 4")
                    {
                    }
                    column(FooterText_Right1; DocTextTranslation."Footer Text Right 1")
                    {
                    }
                    column(FooterText_Right2; DocTextTranslation."Footer Text Right 2")
                    {
                    }
                    column(FooterText_Right3; DocTextTranslation."Footer Text Right 3")
                    {
                    }
                    column(FooterText_Right4; DocTextTranslation."Footer Text Right 4")
                    {
                    }
                    column(FooterText_Left5; DocTextTranslation."Footer Text Left 5")
                    {
                    }
                    column(FooterText_Left6; DocTextTranslation."Footer Text Left 6")
                    {
                    }
                    column(FooterText_Left7; DocTextTranslation."Footer Text Left 7")
                    {
                    }
                    column(FooterText_Right5; DocTextTranslation."Footer Text Right 5")
                    {
                    }
                    column(FooterText_Right6; DocTextTranslation."Footer Text Right 6")
                    {
                    }
                    column(FooterText_Right7; DocTextTranslation."Footer Text Right 7")
                    {
                    }
                    column(PageCaption; PageCaptionLbl)
                    {
                    }
                    column(DocDateCaption; DocDateCaptionLbl)
                    {
                    }
                    column(DocCaption; DocCaptionLbl)
                    {
                    }
                    column(DocNoCaption; DocNoCaptionLbl)
                    {
                    }
                    column(CustVendNoCaption; CustVendNoCaptionLbl)
                    {
                    }
                    column(ExtDocNoCaption; ExtDocNoCaption)
                    {
                    }
                    column(YourReferenceCaption; YourReferenceCaption)
                    {
                    }
                    column(YourVATNoCaption; YourVATNoCaption)
                    {
                    }
                    column(SalesPurchPersonNameCaption; SalesPurchPersonNameCaption)
                    {
                    }
                    column(ClerkNameCaption; ClerkNameCaption)
                    {
                    }
                    column(PhoneNoCaption; PhoneNoCaptionLbl)
                    {
                    }
                    column(FaxNoCaption; FaxNoCaptionLbl)
                    {
                    }
                    column(EmailCaption; EmailCaptionLbl)
                    {
                    }
                    column(HomePageCaption; HomePageCaptionLbl)
                    {
                    }
                    column(SenderWindow; SenderWindow)
                    {
                    }
                    column(DocDate; Format("Sales Shipment Header"."Document Date", 0, 4))
                    {
                    }
                    column(DocHeader_CustVendNo; "Sales Shipment Header"."Bill-to Customer No.")
                    {
                    }
                    column(DocHeader_ExtDocNo; "Sales Shipment Header"."External Document No.")
                    {
                    }
                    column(DocHeader_YourReference; "Sales Shipment Header"."Your Reference")
                    {
                    }
                    column(DocHeader_VATRegistrationNo; "Sales Shipment Header"."VAT Registration No.")
                    {
                    }
                    column(SalesPurchPerson_Name; SalesPurchPerson.Name)
                    {
                    }
                    column(Clerk_Name; Clerk_Name)
                    {
                    }
                    column(SalesPurchPerson_PhoneNo; SalesPurchPerson_PhoneNo)
                    {
                    }
                    column(SalesPurchPerson_FaxNo; CompanyInfo."Fax No.")
                    {
                    }
                    column(SalesPurchPerson_Email; SalesPurchPerson_Email)
                    {
                    }
                    column(CompanyInfo_HomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(Item_Tracking_AppendixCaption; Item_Tracking_AppendixCaptionLbl)
                    {
                    }
                    column(DocHeader_Quantity; TotalQty)
                    {
                    }
                    column(JobNoCaption; JobNoCaptionLbl)
                    {
                    }
                    column(DocHeader_JobNo; "Sales Shipment Header"."Job No.")
                    {
                        OptionCaption = 'Project No.';
                    }
                }
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(PageLoop_Number; Number)
                    {
                    }
                    dataitem(TextHeader; "Integer")
                    {
                        DataItemLinkReference = "Sales Shipment Header";
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(TextHeader_FormatString; LineFormatString)
                        {
                        }
                        column(TextHeader_Number; Number)
                        {
                        }
                        column(TextHeader_Text; ReportUtils.GetBlockLine(Number))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            // start kfw018.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocHeaderLine);
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Shipment Header"."No.", 0, 0));
                            // stop kfw018.tmi
                        end;
                    }
                    dataitem(HeaderDimension; "Integer")
                    {
                        DataItemLinkReference = "Sales Shipment Header";
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1));
                        column(HeaderDim_Text; DimText)
                        {
                        }
                        column(HeaderDim_Caption; HeaderDim_CaptionLbl)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break;

                            // start kvs025.tmi
                            if not DimSetEntry1.FindSet then
                                CurrReport.Break;
                            DimText := '';
                            repeat
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                            until DimSetEntry1.Next = 0;
                            // stop kvs025.tmi
                        end;
                    }
                    dataitem("Sales Shipment Line"; "Sales Shipment Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Shipment Header";
                        DataItemTableView = SORTING("Document No.", "Line No.");
                        column(DocLine_No; DocLine."Line No.")
                        {
                        }
                        column(ShowConsi; ShowConsi)
                        {
                        }
                        column(PositionCaption; PositionCaptionLbl)
                        {
                        }
                        column(No_ExtNoCaption; No_ExtNoCaptionLbl)
                        {
                        }
                        column(DescriptionCaption; DescriptionCaptionLbl)
                        {
                        }
                        column(QuantityCaption; QuantityCaptionLbl)
                        {
                        }
                        column(UOMCaption; UOMCaptionLbl)
                        {
                        }
                        column(OrderQuantityOrigCaption; OrderQuantityOrigCaptionLbl)
                        {
                        }
                        column(QuantityShippedCaption; QuantityShippedCaptionLbl)
                        {
                        }
                        column(QuantityOutstandingCaption; QuantityOutstandingCaptionLbl)
                        {
                        }
                        column(LineType; LineType)
                        {
                        }
                        column(LineFormatString; LineFormatString)
                        {
                        }
                        column(NewPageTrigger; NewPageTrigger)
                        {
                        }
                        column(DocLine_LineNo; "Line No.")
                        {
                        }
                        dataitem(HeadLineText; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(HeadLineText_Number; Number)
                            {
                            }
                            column(HeadLineText_Text; ReportUtils.GetBlockLine(Number))
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                // start kfw03.MS
                                if not "Sales Shipment Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw018.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Sales Shipment Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Shipment Header"."No.", "Sales Shipment Line"."Line No.", 0));
                                // stop kfw018.tmi
                            end;
                        }
                        dataitem(Standard; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(DocLine_PosNo; "Sales Shipment Line"."Position No.")
                            {
                            }
                            column(DocLine_Description; "Sales Shipment Line".Description)
                            {
                            }
                            column(DocLine_Description2; "Sales Shipment Line"."Description 2")
                            {
                            }
                            column(DocLine_NoCrossRefSlash; NoCrossRefSlash)
                            {
                            }
                            column(DocLine_Quantity; "Sales Shipment Line".Quantity)
                            {
                                DecimalPlaces = 0 : 2;
                            }
                            column(DocLine_UOM; "Sales Shipment Line"."Unit of Measure")
                            {
                            }
                            column(DocLine_QuantityOrig; "Sales Shipment Line"."Order Quantity (Original)")
                            {
                                DecimalPlaces = 0 : 2;
                            }
                            column(DocLine_QuantityShipped; "Sales Shipment Line"."Order Qty. Shipped")
                            {
                                DecimalPlaces = 0 : 2;
                            }
                            column(DocLine_QuantityOutstanding; "Sales Shipment Line"."Order Quantity (Original)" - "Sales Shipment Line"."Order Qty. Shipped")
                            {
                                DecimalPlaces = 0 : 2;
                            }
                            column(ShowInternalInfo; ShowInternalInfo)
                            {
                            }
                            column(LogInteraction; LogInteraction)
                            {
                            }
                            column(ShowCorrectionLines; ShowCorrectionLines)
                            {
                            }
                            column(ShowLotSN; ShowLotSN)
                            {
                            }
                            column(DocLine_Type; Format("Sales Shipment Line".Type, 0, 2))
                            {
                            }
                            column(DocLine_LocationCode; StrSubstNo(C_TRD001, "Sales Shipment Line".FieldCaption("Location Code"), "Sales Shipment Line"."Location Code"))
                            {
                                Description = 'TRD01.epe';
                            }
                            column(DocLine_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // start KFW09.CMU
                                ShowConsi := false;

                                //ShowConsi := (("Sales Shipment Header"."Consignment Location Code" <> '') AND
                                //              ("Sales Shipment Line"."Location Code" = "Sales Shipment Header"."Consignment Location Code"));
                                // stop KFW09.CMU
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw018.tmi
                                if not "Sales Shipment Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, "Sales Shipment Line"."Font Style", "Sales Shipment Line".Indentation - 1);
                                // stop kfw018.tmi
                            end;
                        }
                        dataitem(FootLineText; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(FootLineText_Number; Number)
                            {
                            }
                            column(FootLineText_Text; ReportUtils.GetBlockLine(Number))
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                // start kfw03.MS
                                if not "Sales Shipment Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw018.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Sales Shipment Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Shipment Header"."No.", "Sales Shipment Line"."Line No.", 1));
                                // stop kfw018.tmi
                            end;
                        }
                        dataitem(LineDimension; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1));
                            column(LineDim_Text; DimText)
                            {
                            }
                            column(LineDim_Caption; LineDim_CaptionLbl)
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break;

                                // start kfw03.MS
                                if not "Sales Shipment Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                DimSetEntry2.SetRange("Dimension Set ID", "Sales Shipment Line"."Dimension Set ID");

                                // start kvs025.tmi
                                if not DimSetEntry2.FindSet then
                                    CurrReport.Break;
                                DimText := '';
                                repeat
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                until DimSetEntry2.Next = 0;
                                // stop kvs025.tmi
                            end;
                        }
                        dataitem(DisplayAsmInfo; "Integer")
                        {
                            DataItemTableView = SORTING(Number);
                            column(PostedAsmLineItemNo; PostedAsmLine."No.")
                            {
                            }
                            column(PostedAsmLineDescription; PostedAsmLine.Description)
                            {
                            }
                            column(PostedAsmLineQuantity; PostedAsmLine.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(PostedAsmLineUOMCode; GetUnitOfMeasureDescr(PostedAsmLine."Unit of Measure Code"))
                            {
                                DecimalPlaces = 0 : 5;
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then
                                    PostedAsmLine.FindSet
                                else
                                    PostedAsmLine.Next;
                                // start kfw025.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::Default, "Sales Shipment Line"."Font Style", "Sales Shipment Line".Indentation);
                                // stop kfw0025.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not DisplayAssemblyInformation then
                                    CurrReport.Break;
                                if not AsmHeaderExists then
                                    CurrReport.Break;

                                PostedAsmLine.SetRange("Document No.", PostedAsmHeader."No.");
                                SetRange(Number, 1, PostedAsmLine.Count);
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            LinNo := "Line No.";
                            if not ShowCorrectionLines and Correction then
                                CurrReport.Skip;

                            // start kfw018.tmi
                            LineType := GetLineType("Sales Shipment Line");
                            if "Sales Shipment Line"."Print Page Break" then
                                ForceNewPage;
                            // stop kfw018.tmi

                            if (Type = Type::"G/L Account") and (not ShowInternalInfo) then
                                "No." := '';

                            // start kfw02.ikr, kfw07.MS,kvs018.tmi
                            NoCrossRefSlash :=
                              GenLib.CalcNoCrossRefSlash(
                                '', "No.", "Cross-Reference No.", MaxStrLen(NoCrossRefSlash));

                            // stop kfw02.ikr, kfw07.MS,kvs018.tmi

                            DimSetEntry2.SetRange("Dimension Set ID", "Dimension Set ID");
                            if DisplayAssemblyInformation then
                                AsmHeaderExists := AsmToShipmentExists(PostedAsmHeader);

                            // start kfw018.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), 0);
                            // stop kfw018.tmi
                        end;

                        trigger OnPostDataItem()
                        begin
                            if ShowLotSN then begin
                                ItemTrackingDocMgt.SetRetrieveAsmItemTracking(true);
                                TrackingSpecCount :=
                                  ItemTrackingDocMgt.RetrieveDocumentItemTracking(TrackingSpecBuffer,
                                    "Sales Shipment Header"."No.", DATABASE::"Sales Shipment Header", 0);
                                ItemTrackingDocMgt.SetRetrieveAsmItemTracking(false);
                            end;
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
                    dataitem(TextFooter; "Integer")
                    {
                        DataItemLinkReference = "Sales Shipment Header";
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(TextFooter_FormatString; LineFormatString)
                        {
                        }
                        column(TextFooter_Number; Number)
                        {
                        }
                        column(TextFooter_Text; ReportUtils.GetBlockLine(Number))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            // start kfw018.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Shipment Header"."No.", 0, 1));
                            // stop kfw018.tmi
                        end;
                    }
                    dataitem(ItemTrackingLine; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(No_; TrackingSpecBuffer."Item No.")
                        {
                        }
                        column(Description; TrackingSpecBuffer.Description)
                        {
                        }
                        column(Lot_No_; TrackingSpecBuffer."Lot No.")
                        {
                        }
                        column(Serial_No_; TrackingSpecBuffer."Serial No.")
                        {
                        }
                        column(Quantity; TrackingSpecBuffer."Quantity (Base)")
                        {
                        }
                        column(ShowTotal; ShowTotal)
                        {
                        }
                        column(ShowGroup; ShowGroup)
                        {
                        }
                        column(Serial_No_Caption; Serial_No_CaptionLbl)
                        {
                        }
                        column(Lot_No_Caption; Lot_No_CaptionLbl)
                        {
                        }
                        column(No_Caption; No_CaptionLbl)
                        {
                        }
                        column(ItemTrackingLine_Number; Number)
                        {
                        }
                        dataitem(TotalItemTracking; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(Total_Quantity; TotalQty)
                            {
                            }
                            column(TotalItemTracking_Number; Number)
                            {
                            }
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                TrackingSpecBuffer.FindSet
                            else
                                TrackingSpecBuffer.Next;

                            ShowTotal := false;
                            if ItemTrackingAppendix.IsStartNewGroup(TrackingSpecBuffer) then
                                ShowTotal := true;

                            ShowGroup := false;
                            if (TrackingSpecBuffer."Source Ref. No." <> OldRefNo) or
                               (TrackingSpecBuffer."Item No." <> OldNo)
                            then begin
                                OldRefNo := TrackingSpecBuffer."Source Ref. No.";
                                OldNo := TrackingSpecBuffer."Item No.";
                                TotalQty := 0;
                            end else
                                ShowGroup := true;
                            TotalQty += TrackingSpecBuffer."Quantity (Base)";
                        end;

                        trigger OnPreDataItem()
                        begin
                            if TrackingSpecCount = 0 then
                                CurrReport.Break;
                            CurrReport.NewPage;
                            SetRange(Number, 1, TrackingSpecCount);
                            TrackingSpecBuffer.SetCurrentKey("Source ID", "Source Type", "Source Subtype", "Source Batch Name",
                              "Source Prod. Order Line", "Source Ref. No.");
                        end;
                    }

                    trigger OnPreDataItem()
                    begin
                        // Item Tracking:
                        if ShowLotSN then begin
                            TrackingSpecCount := 0;
                            OldRefNo := 0;
                            ShowGroup := false;
                        end;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then begin
                        CopyText := Text001;
                        OutputNo += 1;
                    end;
                    CurrReport.PageNo := 1;
                    TotalQty := 0;           // Item Tracking
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview then
                        ShptCountPrinted.Run("Sales Shipment Header");
                end;

                trigger OnPreDataItem()
                begin
                    // start KFW08.MS
                    // NoOfLoops := 1 + ABS(NoOfCopies);
                    NoOfLoops := 1 + Abs(NoOfCopies) + CustSellTo."Shipment Copies";
                    // stop KFW08.MS

                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                _KFWLoc_: Boolean;
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW021.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW021.tmi

                // Start TKFW027.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW027.MFS

                if not CustSellTo.Get("Sell-to Customer No.") then
                    Clear(CustSellTo);

                if "Responsibility Center" <> '' then begin
                    ResponsibilityCenter.Get("Responsibility Center");
                    SenderWindow := ResponsibilityCenter."Letter Short Address";
                end else begin
                    SenderWindow := CompanyInfo."Letter Short Address";
                end;

                if not PrintOnNotePaper then begin
                    case SalesSetup."Logo Position on Documents" of
                        SalesSetup."Logo Position on Documents"::Left,
                        SalesSetup."Logo Position on Documents"::Center:
                            begin
                                if RespCenter.Get("Responsibility Center") then begin
                                    FormatAddr.RespCenter(CompanyAddrRight, RespCenter);
                                    CompanyInfo."Phone No." := RespCenter."Phone No.";
                                    CompanyInfo."Fax No." := RespCenter."Fax No.";
                                end else
                                    FormatAddr.Company(CompanyAddrRight, CompanyInfo);
                            end;
                        SalesSetup."Logo Position on Documents"::Right,
                        SalesSetup."Logo Position on Documents"::"No Logo":
                            begin
                                if RespCenter.Get("Responsibility Center") then begin
                                    FormatAddr.RespCenter(CompanyAddrLeft, RespCenter);
                                    CompanyInfo."Phone No." := RespCenter."Phone No.";
                                    CompanyInfo."Fax No." := RespCenter."Fax No.";
                                end else
                                    FormatAddr.Company(CompanyAddrLeft, CompanyInfo);
                            end;
                    end;
                end;
                // stop kfw02.ikr + KFW08.MS + kfw012.tmi

                // start kfw014.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw014.tmi

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                // start kfw02.ikr + kfw13.dde
                // IF "Salesperson Code" = '' THEN BEGIN
                //   SalesPurchPerson.INIT;
                //   SalesPurchPersonNameCaption := '';
                // END ELSE BEGIN
                //   SalesPurchPerson.GET("Salesperson Code");
                //   SalesPurchPersonNameCaption := Text000;
                // END;
                if "Print Salesperson" = "Print Salesperson"::"Salesperson Code1" then begin
                    if "Salesperson Code" = '' then begin
                        Clear(SalesPurchPerson);
                        SalesPurchPersonNameCaption := '';
                    end else begin
                        SalesPurchPerson.Get("Salesperson Code");
                        SalesPurchPersonNameCaption := Text000;
                    end;
                end else begin
                    if "Salesperson Code 2" = '' then begin
                        Clear(SalesPurchPerson);
                        SalesPurchPersonNameCaption := '';
                    end else begin
                        SalesPurchPerson.Get("Salesperson Code 2");
                        SalesPurchPersonNameCaption := Text000;
                    end;
                end;

                // Start kfw13.dde
                //IF "Sales Shipment Header"."Assigned User ID" = '' THEN BEGIN
                if "Sales Shipment Header"."Assigned UserID" = '' then begin
                    // Stop kfw13.dde
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin
                    // Start kfw13.dde
                    //IF AssignedUser.GET("Sales Shipment Header"."Assigned User ID") THEN BEGIN
                    if AssignedUser.Get("Sales Shipment Header"."Assigned UserID") then begin
                        // Stop kfw13.dde
                        if AssignedUser."Salespers./Purch. Code" <> '' then begin
                            if SalesPurchPerson2.Get(AssignedUser."Salespers./Purch. Code") then begin
                                ClerkNameCaption := C_KFW000;
                                Clerk_Name := SalesPurchPerson2.Name;
                                SalesPurchPerson_PhoneNo := SalesPurchPerson2."Phone No.";
                                SalesPurchPerson_Email := SalesPurchPerson2."E-Mail";
                            end else begin
                                Clear(AssignedUser);
                                ClerkNameCaption := '';
                                Clerk_Name := '';
                            end;
                        end else begin
                            Clear(AssignedUser);
                            ClerkNameCaption := '';
                            Clerk_Name := '';
                        end;
                    end else begin
                        Clear(AssignedUser);
                        ClerkNameCaption := '';
                        Clerk_Name := '';
                    end;
                end;

                if SalesPurchPerson_PhoneNo = '' then begin
                    SalesPurchPerson_PhoneNo := CompanyInfo."Phone No.";
                end;

                if SalesPurchPerson_Email = '' then begin
                    SalesPurchPerson_Email := CompanyInfo."E-Mail";
                end;

                if "Sales Shipment Header"."External Document No." <> '' then begin
                    ExtDocNoCaption := C_KFW005;
                end else begin
                    ExtDocNoCaption := '';
                end;
                // stop kfw02.ikr + kfw13.dde

                if "Your Reference" = '' then
                    YourReferenceCaption := ''
                else
                    YourReferenceCaption := FieldCaption("Your Reference");
                if "VAT Registration No." = '' then
                    YourVATNoCaption := ''
                else
                    YourVATNoCaption := FieldCaption("VAT Registration No.");

                FormatAddr.SalesShptShipTo(ShipToAddr, "Sales Shipment Header");

                ShowCustAddr := FormatAddr.SalesShptBillTo(CustAddr, ShipToAddr, "Sales Shipment Header") or ("Bill-to Customer No." <> "Sell-to Customer No.");

                // start kfw02.ikr
                if ShowCustAddr then begin
                    InvoiceAddressCaption := C_KFW003;
                end else begin
                    InvoiceAddressCaption := '';
                    Clear(InvoiceToAddr);
                end;
                // stop kfw02.ikr

                // HIS.DAKO++
                CheckCompanyLocationAddr;
                CheckCompanyLocationLanguage("Language Code");
                // HIS.DAKO--

                if LogInteraction then
                    if not CurrReport.Preview then
                        SegManagement.LogDocument(
                          5, "No.", 0, 0, DATABASE::Customer, "Sell-to Customer No.", "Salesperson Code",
                          "Campaign No.", "Posting Description", '');

                // START ECM001.stw
                StartArchiveDocumentToECM("Sales Shipment Header");
                // STOP ECM001.stw
            end;

            trigger OnPreDataItem()
            begin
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
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        Caption = 'Show Internal Information';
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                    }
                    field("Show Correction Lines"; ShowCorrectionLines)
                    {
                        Caption = 'Show Correction Lines';
                    }
                    field(ShowLotSN; ShowLotSN)
                    {
                        Caption = 'Show Serial/Lot Number Appendix';
                    }
                    field(DisplayAsmInfo; DisplayAssemblyInformation)
                    {
                        Caption = 'Show Assembly Components';
                    }
                    field(PrintOnNotePaper; PrintOnNotePaper)
                    {
                        Caption = 'Print with Notepaper';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            LogInteractionEnable := true;
        end;

        trigger OnOpenPage()
        begin
            InitLogInteraction;
            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        CompanyInfo.Get;
        SalesSetup.Get;

        // start kfw014.tmi
        LogoPos := 0;
        // stop kfw014.tmi

        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin

                    // start kfw012.tmi + kfw014.tmi
                    LogoPos := 1;
                    // stop kfw012.tmi, kfw014.tmi

                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin

                    // start kfw012.tmi + kfw014.tmi
                    LogoPos := 2;
                    // stop kfw012.tmi, kfw014.tmi

                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin

                    // start kfw012.tmi + kfw014.tmi
                    LogoPos := 3;
                    // stop kfw012.tmi, kfw014.tmi

                end;
        end;

        // start kfw014.tmi
        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // stop kfw014.tmi
    end;

    trigger OnPreReport()
    begin
        if not CurrReport.UseRequestPage then
            InitLogInteraction;
        AsmHeaderExists := false;
        CheckCompanyLocationAddr;  // DAKO++
    end;

    var
        Text000: Label 'Salesperson';
        Text001: Label 'COPY';
        Text002: Label 'Sales - Shipment %1';
        Text003: Label 'Page %1';
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        Language: Record Language;
        TrackingSpecBuffer: Record "Tracking Specification" temporary;
        PostedAsmHeader: Record "Posted Assembly Header";
        PostedAsmLine: Record "Posted Assembly Line";
        ShptCountPrinted: Codeunit "Sales Shpt.-Printed";
        SegManagement: Codeunit SegManagement;
        ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
        RespCenter: Record "Responsibility Center";
        ItemTrackingAppendix: Report "Item Tracking Appendix";
        CustAddr: array[10] of Text[50];
        ShipToAddr: array[10] of Text[50];
        CompanyAddrLeft: array[10] of Text[50];
        SalesPurchPersonNameCaption: Text[20];
        YourReferenceCaption: Text[80];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        OutputNo: Integer;
        NoOfLoops: Integer;
        TrackingSpecCount: Integer;
        OldRefNo: Integer;
        OldNo: Code[20];
        CopyText: Text[30];
        ShowCustAddr: Boolean;
        i: Integer;
        FormatAddr: Codeunit "Format Address";
        DimText: Text;
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        LogInteraction: Boolean;
        ShowCorrectionLines: Boolean;
        ShowLotSN: Boolean;
        ShowTotal: Boolean;
        ShowGroup: Boolean;
        TotalQty: Decimal;
        [InDataSet]
        LogInteractionEnable: Boolean;
        DisplayAssemblyInformation: Boolean;
        AsmHeaderExists: Boolean;
        LinNo: Integer;
        _KFW_: Integer;
        AssignedUser: Record "User Setup";
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        ResponsibilityCenter: Record "Responsibility Center";
        DocLine: Record "Sales Shipment Line" temporary;
        CustSellTo: Record Customer;
        ClerkNameCaption: Text[50];
        Clerk_Name: Text[50];
        SalesPurchPerson_PhoneNo: Text[30];
        SalesPurchPerson_Email: Text[80];
        CompanyAddrRight: array[10] of Text[50];
        ExtDocNoCaption: Text[30];
        CrMemoToAddr: array[10] of Text[50];
        NoCrossRefSlash: Text[60];
        SenderWindow: Text[80];
        InvoiceAddressCaption: Text[30];
        InvoiceToAddr: array[10] of Text[50];
        YourVATNoCaption: Text[30];
        ShowInvoiceAddr: Boolean;
        PrintOnNotePaper: Boolean;
        IsBundle: Boolean;
        PrintTotalBundle: Boolean;
        BundleLevel: Integer;
        C_KFW000: Label 'Clerk';
        C_KFW001: Label 'Your Order';
        C_KFW003: Label 'Invoiceaddress';
        C_KFW004: Label '/';
        C_KFW005: Label 'Your Order';
        C_TRD001: Label 'Consignment Warehouse relevant transaction, %1: %2';
        GenLib: Codeunit "General Lib";
        ShowConsi: Boolean;
        SalesShipHeaderRef: RecordRef;
        PageCaptionLbl: Label 'Page';
        Item_Tracking_AppendixCaptionLbl: Label 'Item Tracking - Appendix';
        DocCaptionLbl: Label 'Shipment';
        PhoneNoCaptionLbl: Label 'Phone No.';
        FaxNoCaptionLbl: Label 'Fax No.';
        CustVendNoCaptionLbl: Label 'Customer';
        EmailCaptionLbl: Label 'E-Mail';
        HomePageCaptionLbl: Label 'Home Page';
        DocDateCaptionLbl: Label 'Date';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        PositionCaptionLbl: Label 'Position';
        No_ExtNoCaptionLbl: Label 'No./External No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        UOMCaptionLbl: Label 'Unit of Measure';
        OrderQuantityOrigCaptionLbl: Label ' Order Quantity';
        QuantityShippedCaptionLbl: Label 'Order Shipped';
        QuantityOutstandingCaptionLbl: Label 'Back Order ';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        Serial_No_CaptionLbl: Label 'Serial No.';
        Lot_No_CaptionLbl: Label 'Lot No.';
        No_CaptionLbl: Label 'Item No.';
        LogoPos: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Shipment No.';
        ContinuedCaptionLbl: Label 'Continued';
        JobNoCaptionLbl: Label 'Job No.';
        DocTextTranslation: Record "Document Text Translation";
        CompanyLocation: Record "Company Location";
        _ECM_: Integer;
        DocumentID: Text;
        DocumentDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML;

    [Scope('Internal')]
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractTmplCode(5) <> '';
    end;

    [Scope('Internal')]
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean; NewShowCorrectionLines: Boolean; NewShowLotSN: Boolean; DisplayAsmInfo: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
        ShowCorrectionLines := NewShowCorrectionLines;
        ShowLotSN := NewShowLotSN;
        DisplayAssemblyInformation := DisplayAsmInfo;
    end;

    local procedure GetUnitOfMeasureDescr(UOMCode: Code[10]): Text[10]
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        if not UnitOfMeasure.Get(UOMCode) then
            exit(UOMCode);
        exit(UnitOfMeasure.Description);
    end;

    local procedure _KFWF_()
    begin
    end;

    local procedure ForceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;

    local procedure GetLineType(LineRecPar: Record "Sales Shipment Line") LineTypeRet: Integer
    var
        LineFormatRecLoc: Record "Document Line Format";
    begin
        LineTypeRet := 0;

        with LineRecPar do begin
            if Type = Type::" " then
                LineTypeRet := LineFormatRecLoc."Line Type"::CommentLine;
            if Type = Type::Heading then
                LineTypeRet := LineFormatRecLoc."Line Type"::HeaderLine;
            if Type = Type::Subtotal then
                LineTypeRet := LineFormatRecLoc."Line Type"::SubtotalHeader;
            if Type = Type::Bundle then
                LineTypeRet := LineFormatRecLoc."Line Type"::BundleHeader;
            if Type = Type::"End-Subtotal/Bundle" then
                LineTypeRet := LineFormatRecLoc."Line Type"::SubtotalBundleFooter;

            if LineTypeRet = 0 then begin
                LineTypeRet := LineFormatRecLoc."Line Type"::StandardLine;
                if not ("Null Position" = "Null Position"::No) then
                    LineTypeRet := LineFormatRecLoc."Line Type"::NullPosition;
                if not (Alternative = Alternative::" ") then
                    LineTypeRet := LineFormatRecLoc."Line Type"::AlternativeLine;
            end;
        end;
    end;

    local procedure CheckCompanyLocationAddr()
    var
        UserSetupLoc: Record "User Setup";
    begin
        // start kvs008.nu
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
        // stop kvs008.nu
    end;

    local procedure _ECMF_()
    begin
    end;

    local procedure StartArchiveDocumentToECM(var SalesShipmentHeaderVar: Record "Sales Shipment Header")
    var
        Bridge: Codeunit ECMBridge;
        ECMManagement: Codeunit "ECM Management";
    begin
        // START ECM001.stw
        if (not CurrReport.Preview) and
           (ECMManagement.ECMIsLicensed) and
           not GuiAllowed
        then begin
            DocumentID := Bridge.SetIndexFields(SalesShipmentHeaderVar.TableName, SalesShipmentHeaderVar.GetPosition(false), false, false, 0, '');
        end;
        // STOP ECM001.stw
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
}

