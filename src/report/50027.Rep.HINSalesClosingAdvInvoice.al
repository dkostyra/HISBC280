report 50027 "HIN Sales Closing Adv. Invoice"
{
    // ---------------------------------------------------------------
    // KUMAvision AG
    // Modul : KUMAvision Framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // MKL  Michael Kahlert
    // IKR  Ilona Kruck
    // SM   Stefan Martin
    // MS   Matthias Schubert
    // TMI  Thomas Milz
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-05-17  MKL  01-02        Extended "CustAddr", "CompanyAddr", "ShipToAddr"  dimensions from 8 to 11
    //                                   Added three new address fields in adress section
    // 02  2008-08-01  STH  01-12        Redesign Report, Extended "PrintOnNotePaper" in Option Requestfilter, Modified Header
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, Dimensionloop2: OnPredataitem
    //                                   - correct calculation of totals by using bundles
    // 04  2008-12-12  MS   01-12.KuQS05 calculate the CarryAmount and print it in section TransHeader and TransFooter
    // 05  2009-01-05  MS   01-12.KuQS04 Bugfixing in design:
    //                                   - correction of printing first header or following headers
    // 06  2009-07-07  MS   01-12.KuQS07 Sections in PageLoop (1), (2) changed:
    //                                   - Print a textbox with Source "DocCaption", not a fixed label "Invoice"
    //                                     (because there are also "Prepayment invoices")
    //                                     Standardvalues of Globals Text004, Text010 changed to use it in Sections
    // 07  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 08  2009-08-21  SM   01-12.KuQS10 Fix calculation of CarryAmount:
    //                 MS                - CopyLoop - OnAfterGetRecord
    //                                   - RoundLoop - OnAfterGetRecord
    //                                   - GLAccitemRessFACharge - OnAfterGetRecord,OnPostDataItem
    //                                   - SubtotalEnd-Subtl/BundBund - OnAfterGetRecord,OnPostDataItem
    // 09  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Sales Invoice Line - OnAfterGetrecord)
    // 10  2011-11-16  CMU  01-18.04     create RDLC, sets fields and variables in CC layout
    //                                   moved code from Section "Total" to corresponding DataItem
    // 11  2011-11-02  dh   01-13        Print Footer Text Sections + RDLC-Layout
    // 12  2011-12-20  CMU  01-18.01     deaktivated Transfooter/-header in RDLC
    // 13  2013-09-24  TMI               Integrate Nav7 Invoice Changes
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    //                                   - Performance improved by new date item for static elements (Logo)
    //                                   - Sync Trade Code cleanup
    //                                   - Integrate dynamic line format feature
    // 14  2013-12-11  TMI  360          Change printing of document text
    // 15  2014-08-06  TMI  428          Report optimization
    //                                   - layout improved
    //                                   - unique field names in dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    //                                   - Sync with Sales Invoice
    // 16  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 017 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 018 2015-11-09  TMI  765          Cleanup/Sync 2015
    // 019 2016-02-22  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 020 2016-02-25  TMI  813          Cleanup / Sync with R206
    //                                   - remove unused field in dataset
    // 021 2016-08-02  TMI  1226         Show VAT totals fixed (PriceIncVAT)
    // 
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 00  01.02.05 AZ.mz  Designed (Copie from Report 206 Sales Invoice)
    // 01  22.06.06 az.mr  BugFix: Error in Adv-Invoice-Line, Amount incl. VAT was wrong
    // 02  18.07.07 az.mz  new filter because of F9 Appl.
    // 03  21.04.08 mz     Always get Amt. from ClosingCMLine, output of Payment-Date changed
    // 04  29.10.10 MR     Framework
    // 05  08.10.13 mz     Unapply CM skip
    // 06  19.01.15 mz     print SourceNO (=OrderNo) for Sourcetype = Sales
    // 07  10.07.15 mz     "Sales Cr.Memo Line" VATAmountLIne.Line Amount fill with (Net)Amount
    // ---------------------------------------------------------------
    // KUMAvision AG
    // Modul : KUMAvision Advance Invoice (AZ)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // MR   Michael Romano
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  16.02.12    mr                Use Standard Report for Advance-Invoices too, DocCaption enlarged
    // 
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // DDE   Daniel Detzel
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2012-04-13  dde  32           created, Basic: R206
    // 002 2013-03-25  mz   32           Update Dim
    // 003 2013-10-28  tmi               Fix issue with missing VAT percentage
    // 004 2013-11-20  tmi  KT557        Correct visibility of DocHeader/Footer if first line is empty
    // 005 2014-03-03  tmi  KT673        Merged VAT Clause Table from Std. Sales Invoice
    // 006 2015-10-21  tmi  873          DocumentFooterText removed
    // 007 2016-02-01  DDE  1186 (KVS)   ECM-Bridge inserted
    // 008 2016-04-05  mr   1170         DocId only if NAS is printing
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-10-17  TMI     170          Copy from R67422
    //                                      - Header/Footer customizations
    //                                      - add individual fields from job (DataSet+Layout)
    // 002 2019-01-15  nu      251          Insert SalesDocText and Certificate Picture
    // 003 2019-01-29  nu      251          Layoutadaption
    // 004 2020-06-09  stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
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
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS165  2020-12-17  DAKO    200042794    VAT Reg. No. optional
    // 002 HIS202  2021-02-08  DAKO    HIS202       Suppress Ship-to Address
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HINSalesClosingAdvInvoice.rdlc';

    Caption = 'Sales - Adv.Closing Invoice';
    Permissions = TableData "Sales Shipment Buffer" = rimd;
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            CalcFields = "Amount Including VAT";
            DataItemTableView = SORTING("No.") WHERE(Advance = CONST(false));
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales ClosingInvoice';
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
                    column(DestAddrBlock; ReportUtils.GetAddrBlockFromArray(CustAddr))
                    {
                    }
                    column(ShipToAddrBlock; ReportUtils.GetAddrBlockFromArray(ShipToAddr))
                    {
                    }
                    column(InvoiceToAddrBlock; ReportUtils.GetAddrBlockFromArray(InvoiceToAddr))
                    {
                    }
                    column(ShipmentAddressCaption; ShipmentAddressCaption)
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
                    column(FooterText_Left5; DocTextTranslation."Footer Text Left 5")
                    {
                    }
                    column(FooterText_Left6; DocTextTranslation."Footer Text Left 6")
                    {
                    }
                    column(FooterText_Left7; DocTextTranslation."Footer Text Left 7")
                    {
                    }
                    column(FooterText_Center1; DocTextTranslation."Footer Text Center 1")
                    {
                    }
                    column(FooterText_Center2; DocTextTranslation."Footer Text Center 2")
                    {
                    }
                    column(FooterText_Center3; DocTextTranslation."Footer Text Center 3")
                    {
                    }
                    column(FooterText_Center4; DocTextTranslation."Footer Text Center 4")
                    {
                    }
                    column(FooterText_Center5; DocTextTranslation."Footer Text Center 5")
                    {
                    }
                    column(FooterText_Center6; DocTextTranslation."Footer Text Center 6")
                    {
                    }
                    column(FooterText_Center7; DocTextTranslation."Footer Text Center 7")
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
                    column(DocCaption; DocCaption)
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
                    column(DocDate; Format("Sales Invoice Header"."Document Date", 0, 4))
                    {
                    }
                    column(DocHeader_CustVendNo; "Sales Invoice Header"."Bill-to Customer No.")
                    {
                    }
                    column(DocHeader_ExtDocNo; "Sales Invoice Header"."External Document No.")
                    {
                    }
                    column(DocHeader_YourReference; "Sales Invoice Header"."Your Reference")
                    {
                    }
                    column(DocHeader_VATRegistrationNo; "Sales Invoice Header"."VAT Registration No.")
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
                    column(SalesPurchPerson_FaxNo; SalesPurchPerson_FaxNo)
                    {
                    }
                    column(SalesPurchPerson_Email; SalesPurchPerson_Email)
                    {
                    }
                    column(CompanyInfo_HomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(DocHeader_VAT_Base_Discount_; "Sales Invoice Header"."VAT Base Discount %")
                    {
                    }
                    column(PricesInclVATtxt; PricesInclVATtxt)
                    {
                    }
                    column(PriceIncVat; "Sales Invoice Header"."Prices Including VAT")
                    {
                    }
                    column(TotalCaption; TotalCaptionLbl)
                    {
                    }
                    column(VATIdentifierCaption; VATIdentifierCaptionLbl)
                    {
                    }
                    column(VATPercentCaption; VATPercentCaptionLbl)
                    {
                    }
                    column(VATBaseCaption; VATBaseCaptionLbl)
                    {
                    }
                    column(VATAmountCaption; VATAmountCaptionLbl)
                    {
                    }
                    column(LineAmountCaption; LineAmountCaptionLbl)
                    {
                    }
                    column(VATDiscountAmountCaption; VATDiscountAmountCaptionLbl)
                    {
                    }
                    column(VATAmountSpecificationCaption; VATAmountSpecificationCaptionLbl)
                    {
                    }
                    column(InvDiscountAmountCaption; InvDiscountAmountCaptionLbl)
                    {
                    }
                    column(InvDiscountAmount2Caption; InvDiscountAmount2CaptionLbl)
                    {
                    }
                    column(InvDiscountBaseAmountCaption; InvDiscountBaseAmountCaptionLbl)
                    {
                    }
                    column(ShipmentMethod_DescriptionCaption; ShipmentMethod_DescriptionCaptionLbl)
                    {
                    }
                    column(ShipmentMethod_Description; ShipmentMethod.Description)
                    {
                    }
                    column(OrderNoCaption; OrderNoCaption)
                    {
                    }
                    column(DocHeader_OrderNo; "Sales Invoice Header"."Order No.")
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
                    column(UnitPriceCaption; UnitPriceCaptionLbl)
                    {
                    }
                    column(DiscountCaption; DiscountCaptionLbl)
                    {
                    }
                    column(AmountCaption; AmountCaptionLbl)
                    {
                    }
                    column(SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(ShipmentDateCaption; ShipmentDateCaptionLbl)
                    {
                    }
                    column(AdvOrderNoCaption; AdvOrderNoCaptionLbl)
                    {
                    }
                    column(AdvOrderNo; AdvOrderNo)
                    {
                    }
                    column(JobNoCaption; JobNoCaptionLbl)
                    {
                    }
                    column(DocHeader_JobNo; "Sales Invoice Header"."Job No.")
                    {
                        OptionCaption = 'Project No.';
                    }
                    column(DisplayAdditionalFeeNote; DisplayAdditionalFeeNote)
                    {
                    }
                    column(DocHeader_EfficiencyPeriod; "Sales Invoice Header"."Efficiency Period")
                    {
                    }
                    column(DocHeader_EfficiencyDateText; EfficiencyDateText)
                    {
                    }
                    column(Job_IndField1Caption; Job."Individual Field Caption 1")
                    {
                    }
                    column(Job_IndField1Value; Job."Individual Field Value 1")
                    {
                    }
                    column(Job_IndField2Caption; Job."Individual Field Caption 2")
                    {
                    }
                    column(Job_IndField2Value; Job."Individual Field Value 2")
                    {
                    }
                    column(Job_IndField3Caption; Job."Individual Field Caption 3")
                    {
                    }
                    column(Job_IndField3Value; Job."Individual Field Value 3")
                    {
                    }
                    column(Job_IndField4Caption; Job."Individual Field Caption 4")
                    {
                    }
                    column(Job_IndField4Value; Job."Individual Field Value 4")
                    {
                    }
                    column(Job_IndField5Caption; Job."Individual Field Caption 5")
                    {
                    }
                    column(Job_IndField5Value; Job."Individual Field Value 5")
                    {
                    }
                    column(Job_IndField6Caption; Job."Individual Field Caption 6")
                    {
                    }
                    column(Job_IndField6Value; Job."Individual Field Value 6")
                    {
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
                        DataItemLinkReference = "Sales Invoice Header";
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
                            // start kfw013.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocHeaderLine);
                            // stop kfw013.tmi
                            // start kfw014.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Invoice Header"."No.", 0, 0));
                            // stop kfw014.tmi
                        end;
                    }
                    dataitem(HeaderDimension; "Integer")
                    {
                        DataItemLinkReference = "Sales Invoice Header";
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

                            // start kfw018.tmi
                            if not DimSetEntry1.FindSet then
                                CurrReport.Break;
                            DimText := '';
                            repeat
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                            until DimSetEntry1.Next = 0;
                            // stop kfw018.tmi
                        end;
                    }
                    dataitem("Sales Invoice Line"; "Sales Invoice Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Document No.", "Line No.");
                        column(DocLine_LineNo; "Sales Invoice Line"."Line No.")
                        {
                        }
                        column(NNC_TotalExclVAT2; NNC_TotalExclVAT2)
                        {
                        }
                        column(NNC_TotalInclVAT2; NNC_TotalInclVAT2)
                        {
                        }
                        column(NNC_TotalLCY; NNC_TotalLCY)
                        {
                        }
                        column(NNC_TotalExclVAT; NNC_TotalExclVAT)
                        {
                        }
                        column(NNC_PmtDiscOnVAT; NNC_PmtDiscOnVAT)
                        {
                        }
                        column(NNC_TotalInclVAT; NNC_TotalInclVAT)
                        {
                        }
                        column(NNC_SalesLineInvDiscAmt; NNC_SalesLineInvDiscAmt)
                        {
                        }
                        column(NNC_VatAmt2; NNC_VatAmt2)
                        {
                        }
                        column(NNC_SalesLineLineAmt; NNC_SalesLineLineAmt)
                        {
                        }
                        column(NNC_VATAmt; NNC_VATAmt)
                        {
                        }
                        column(TotalText; TotalText)
                        {
                        }
                        column(TotalExclVATText; TotalExclVATText)
                        {
                        }
                        column(TotalInclVATText; TotalInclVATText)
                        {
                        }
                        column(VATAmountLine_VATAmountText; VATAmountLine.VATAmountText)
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
                        column(DocLine_Document_No_; "Document No.")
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
                                if not "Sales Invoice Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw013.tmi,kvs014.tmi,kvs015.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Sales Invoice Line".Indentation - 1);
                                // stop kfw013.tmi,kvs015.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Invoice Header"."No.", "Sales Invoice Line"."Line No.", 0));
                                // stop kfw014.tmi
                            end;
                        }
                        dataitem(Standard; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(DocLine_PosNo; "Sales Invoice Line"."Position No.")
                            {
                            }
                            column(DocLine_Description; "Sales Invoice Line".Description)
                            {
                            }
                            column(DocLine_Description2; "Sales Invoice Line"."Description 2")
                            {
                            }
                            column(DocLine_NoCrossRefSlash; NoCrossRefSlash)
                            {
                            }
                            column(DocLine_Quantity; "Sales Invoice Line".Quantity)
                            {
                            }
                            column(DocLine_UOM; "Sales Invoice Line"."Unit of Measure")
                            {
                            }
                            column(DocLine_UnitPrice; SalesInvLine2."Unit Price")
                            {
                                AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                                AutoFormatType = 2;
                            }
                            column(DocLine_LineDiscount; SalesInvLine2."Line Discount %")
                            {
                            }
                            column(DocLine_LineAmount; SalesInvLine2."Line Amount")
                            {
                                AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                                AutoFormatType = 1;
                            }
                            column(DocLine_VAT; SalesInvLine2."VAT %")
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(DocLine_SubTotal; "Sales Invoice Line".Subtotal)
                            {
                                AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                                AutoFormatType = 1;
                            }
                            column(DocLine_NullPosType; Format("Sales Invoice Line"."Null Position"))
                            {
                            }
                            column(DocLine_NullPosLineDiscount; "Sales Invoice Line"."Line Discount %")
                            {
                            }
                            column(DocLine_ShipmentDate; Format("Sales Invoice Line"."Shipment Date", 0, 1))
                            {
                            }
                            column(DocLine_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // start kfw013.tmi
                                if ("Sales Invoice Line".Type = "Sales Invoice Line".Type::Bundle) or
                                  ("Sales Invoice Line".Type = "Sales Invoice Line".Type::Subtotal)
                                then begin
                                    "Sales Invoice Line".Subtotal := 0;
                                end;
                                // stop kfw013.tmi
                            end;

                            trigger OnPostDataItem()
                            begin
                                // start kfw013.tmi
                                if LineType = DocLineFormatRec."Line Type"::StandardLine then
                                    CarryAmount := CarryAmount + SalesInvLine2."Line Amount";
                                if ("Sales Invoice Line".Type = "Sales Invoice Line".Type::"End-Subtotal/Bundle")
                                then begin
                                    CarryAmount := CarryAmount + CarryAmountBundle;
                                    CarryAmountBundle := 0;
                                end;
                                // stop kfw013.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw013.tmi
                                if not "Sales Invoice Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // start kfw014.tmi,kvs015.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, "Sales Invoice Line"."Font Style", "Sales Invoice Line".Indentation - 1);
                                // stop kfw013.tmi,kfw014.tmi,kvs015.tmi
                            end;
                        }
                        dataitem(SalesShipment; "Integer")
                        {
                            DataItemTableView = SORTING(Number);
                            column(SalesShipment_PostingDate; Format(SalesShipmentBuffer."Posting Date", 0, 1))
                            {
                            }
                            column(SalesShipment_Quantity; SalesShipmentBuffer.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(SalesShipment_Info; C_KFW006)
                            {
                            }
                            column(SalesShipment_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then
                                    SalesShipmentBuffer.Find('-')
                                else
                                    SalesShipmentBuffer.Next;
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw02.sth
                                if not "Sales Invoice Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw02.sth

                                SalesShipmentBuffer.SetRange("Document No.", "Sales Invoice Line"."Document No.");
                                SalesShipmentBuffer.SetRange("Line No.", "Sales Invoice Line"."Line No.");

                                SetRange(Number, 1, SalesShipmentBuffer.Count);

                                // start kfw013.tmi
                                if SalesShipmentBuffer.Count = 0 then
                                    CurrReport.Break;
                                // start kfw014.tmi,kvs015.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::ShipmentLine, "Sales Invoice Line".Indentation - 1);
                                // stop kfw013.tmi,kfw014.tmi,kvs015.tmi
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
                                if not "Sales Invoice Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw013.tmi,kfw014.tmi,kvs015.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Sales Invoice Line".Indentation - 1);
                                // stop kfw013.tmi,kvs015.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Invoice Header"."No.", "Sales Invoice Line"."Line No.", 1));
                                // stop kfw014.tmi
                            end;
                        }
                        dataitem(LineDimension; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(LineDim_Text; DimText)
                            {
                            }
                            column(LineDim_Caption; LineDim_CaptionLbl)
                            {
                            }
                            column(LineDim_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    if not DimSetEntry2.FindSet then
                                        CurrReport.Break;
                                end else
                                    if not Continue then
                                        CurrReport.Break;

                                Clear(DimText);
                                Continue := false;
                                repeat
                                    OldDimText := DimText;
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText :=
                                          StrSubstNo(
                                            '%1, %2 %3', DimText,
                                            DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                    if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                        DimText := OldDimText;
                                        Continue := true;
                                        exit;
                                    end;
                                until DimSetEntry2.Next = 0;
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break;

                                // start kfw03.MS
                                if not "Sales Invoice Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                DimSetEntry2.SetRange("Dimension Set ID", "Sales Invoice Line"."Dimension Set ID");
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // start kfw013.tmi
                            LineType := GetLineType("Sales Invoice Line");
                            if "Sales Invoice Line"."Print Page Break" then
                                ForceNewPage;
                            // stop kfw013.tmi

                            PostedShipmentDate := 0D;
                            if Quantity <> 0 then
                                PostedShipmentDate := FindPostedShipmentDate;

                            if (Type = Type::"G/L Account") and (not ShowInternalInfo) then
                                "No." := '';

                            VATAmountLine.Init;
                            VATAmountLine."VAT Identifier" := "VAT Identifier";
                            VATAmountLine."VAT Calculation Type" := "VAT Calculation Type";
                            VATAmountLine."Tax Group Code" := "Tax Group Code";
                            VATAmountLine."VAT %" := "VAT %";
                            VATAmountLine."VAT Base" := Amount;
                            VATAmountLine."Amount Including VAT" := "Amount Including VAT";
                            VATAmountLine."Line Amount" := "Line Amount";
                            if "Allow Invoice Disc." then
                                VATAmountLine."Inv. Disc. Base Amount" := "Line Amount";
                            VATAmountLine."Invoice Discount Amount" := "Inv. Discount Amount";
                            VATAmountLine."VAT Clause Code" := "VAT Clause Code";
                            VATAmountLine.InsertLine;

                            TotalSubTotal += "Line Amount";
                            TotalInvoiceDiscountAmt -= "Inv. Discount Amount";
                            TotalAmount += Amount;
                            TotalAmountVAT += "Amount Including VAT" - Amount;
                            TotalAmountInclVAT += "Amount Including VAT";
                            TotalPaymentDiscountOnVAT += -("Line Amount" - "Inv. Discount Amount" - "Amount Including VAT");

                            // start kfw02.sth, kfw03.MS + KFW08.sm + kfw09.MS + KFW10.CMU
                            if "Sales Invoice Line".Type = "Sales Invoice Line".Type::Bundle then begin
                                IsBundle := true;
                                BundleLevel := "Sales Invoice Line".Indentation;
                            end;

                            if ("Sales Invoice Line".Type = "Sales Invoice Line".Type::"End-Subtotal/Bundle") then begin   // KFW08.sm
                                "Sales Invoice Line".CalcFields(Subtotal);
                            end;

                            if ("Sales Invoice Line".Type =
                            "Sales Invoice Line".Type::"End-Subtotal/Bundle") and ("Sales Invoice Line".Indentation = BundleLevel) then begin
                                IsBundle := false;
                            end;

                            SalesInvLine2 := "Sales Invoice Line";
                            if IsBundle and ("Sales Invoice Line".Type <> "Sales Invoice Line".Type::"End-Subtotal/Bundle") then begin
                                CarryAmountBundle := CarryAmountBundle + SalesInvLine2."Line Amount";
                                SalesInvLine2."Unit Price" := 0;
                                SalesInvLine2."Line Discount %" := 0;
                                SalesInvLine2.Amount := 0;
                                SalesInvLine2."VAT %" := 0;
                                SalesInvLine2."Line Amount" := 0;
                            end;

                            NNC_SalesLineLineAmt += "Sales Invoice Line"."Line Amount";
                            NNC_SalesLineInvDiscAmt += "Sales Invoice Line"."Inv. Discount Amount";
                            NNC_TotalLCY := NNC_SalesLineLineAmt - NNC_SalesLineInvDiscAmt;
                            NNC_TotalExclVAT := NNC_TotalLCY;
                            NNC_VATAmt := VATAmountLine.GetTotalVATAmount;
                            NNC_TotalInclVAT := NNC_TotalLCY - NNC_VATAmt;
                            NNC_TotalInclVAT2 := VATAmountLine.GetTotalAmountInclVAT;
                            NNC_VatAmt2 := VATAmountLine.GetTotalVATAmount;
                            NNC_TotalExclVAT2 := VATAmountLine.GetTotalVATBase;

                            // start kfw014.tmi
                            NoCrossRefSlash :=
                              GenLib.CalcNoCrossRefSlash(
                                '', "No.", "Cross-Reference No.", MaxStrLen(NoCrossRefSlash));
                            // stop kfw02.sth, kfw03.MS + KFW08.sm + kfw09.MS + KFW10.CMU,kfw014.tmi

                            // start kfw013.tmi,kfw15.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), 0, "Sales Invoice Line".Indentation - 1);
                            // stop kfw013.tmi,kfw15.tmi
                        end;

                        trigger OnPreDataItem()
                        begin
                            VATAmountLine.DeleteAll;
                            SalesShipmentBuffer.Reset;
                            SalesShipmentBuffer.DeleteAll;
                            FirstValueEntryNo := 0;
                            MoreLines := Find('+');
                            while MoreLines and (Description = '') and ("No." = '') and (Quantity = 0) and (Amount = 0) do
                                MoreLines := Next(-1) <> 0;
                            if not MoreLines then
                                CurrReport.Break;
                            SetRange("Line No.", 0, "Line No.");
                            CurrReport.CreateTotals("Line Amount", Amount, "Amount Including VAT", "Inv. Discount Amount");
                        end;
                    }
                    dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
                    {
                        CalcFields = "Amount Including VAT";
                        DataItemLink = "Applies-to Doc. No." = FIELD("No.");
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Applies-to Doc. No.", "Applies-to Doc. Type", "Advance Document Type") WHERE("Applies-to Doc. Type" = CONST(Invoice), "Advance Document Type" = CONST("AdvClos. Credit Memo"));
                        column(Adv_PrepaymentCaption; Adv_PrepaymentCaptionLbl)
                        {
                        }
                        column(Adv_DocNoCaption; Adv_DocNoCaptionLbl)
                        {
                        }
                        column(Adv_DescriptionCaption; "Sales Cr.Memo Line".FieldCaption(Description))
                        {
                        }
                        column(Adv_PostingDateCaption; PostingDateAdvanceText)
                        {
                        }
                        column(Adv_PrepaymentAmountInclVATCaption; Adv_PrepaymentAmountInclVATCaptionLbl)
                        {
                        }
                        column(Adv_RemainingAmountCaption; Adv_RemainingAmountCaptionLbl)
                        {
                        }
                        column(Adv_Amount_InclVAT; -"Amount Including VAT")
                        {
                            AutoFormatType = 1;
                        }
                        column(Adv_RemainingAmount_InclVAT; "Sales Invoice Header"."Amount Including VAT" - "Amount Including VAT")
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
                        {
                            DataItemLink = "Document No." = FIELD("No.");
                            DataItemTableView = SORTING("Document No.", "Line No.") WHERE(Type = CONST("G/L Account"));
                            column(Adv_CLE_DocNo; CustLedgEntry."Document No.")
                            {
                            }
                            column(Adv_Description; Description)
                            {
                            }
                            column(Adv_PostingDate; PostingDateAdvance)
                            {
                            }
                            column(Adv_Amount; Amount)
                            {
                            }
                            column(Adv_VATAmount; "Amount Including VAT" - Amount)
                            {
                            }
                            column(Adv_AmountInclVAT; "Amount Including VAT")
                            {
                            }
                            dataitem("Detailed Cust. Ledg. Entry"; "Detailed Cust. Ledg. Entry")
                            {
                                DataItemLink = "Cust. Ledger Entry No." = FIELD("Entry No. Advance Entry");
                                DataItemTableView = SORTING("Cust. Ledger Entry No.", "Entry Type", "Document Type", "Posting Date");

                                trigger OnAfterGetRecord()
                                var
                                    DetailAmount: Decimal;
                                    DetailNetAmount: Decimal;
                                begin
                                    // start az00.mz
                                    if AdvanceTotalLineAmount = 0 then
                                        CurrReport.Break;

                                    if ((AdvanceTotalLineAmount - Abs("Detailed Cust. Ledg. Entry"."Amount (LCY)")) > 0) then begin
                                        AdvanceTotalLineAmount := AdvanceTotalLineAmount - Abs("Detailed Cust. Ledg. Entry"."Amount (LCY)")
                                    end else begin
                                        "Detailed Cust. Ledg. Entry"."Amount (LCY)" := AdvanceTotalLineAmount;
                                        AdvanceTotalLineAmount := 0;
                                    end;
                                    if "Detailed Cust. Ledg. Entry"."Currency Code" <> "Sales Cr.Memo Header"."Currency Code" then begin
                                        DetailAmount := "Detailed Cust. Ledg. Entry".Amount;
                                        DetailNetAmount := "Detailed Cust. Ledg. Entry"."Net Amount";
                                        "Detailed Cust. Ledg. Entry".Amount :=
                                          CurrExchRate.ExchangeAmtLCYToFCY("Sales Cr.Memo Header"."Posting Date", "Sales Cr.Memo Header"."Currency Code",
                                          AdvanceTotalLineAmount, "Sales Cr.Memo Header"."Currency Factor");
                                        if DetailAmount <> 0 then
                                            "Detailed Cust. Ledg. Entry"."Net Amount" :=
                                               Round(DetailNetAmount / DetailAmount * "Detailed Cust. Ledg. Entry".Amount, Currency."Invoice Rounding Precision");
                                    end;
                                    // stop az00.mz
                                end;

                                trigger OnPreDataItem()
                                begin
                                    // start az00.mz
                                    SetRange("Entry Type", "Detailed Cust. Ledg. Entry"."Entry Type"::Application);
                                    SetRange("Document Type", "Detailed Cust. Ledg. Entry"."Document Type"::Payment);
                                    // start az02.mz
                                    // SETRANGE("Advance Document Type","Detailed Cust. Ledg. Entry"."Advance Document Type"::AdvPayment);
                                    // stop az02.mz
                                    // stop az00.mz
                                end;
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // start az00.mz
                                if not CustLedgEntry.Get("Sales Cr.Memo Line"."Entry No. Advance Entry") then
                                    CustLedgEntry.Init;

                                SalesSetup.Get;
                                if SalesSetup."Adv. Invoice in Closing CM" = SalesSetup."Adv. Invoice in Closing CM"::Paid then begin
                                    if "Sales Cr.Memo Header"."Prices Including VAT" then
                                        AdvanceTotalLineAmount := "Sales Cr.Memo Line"."Line Amount" - "Sales Cr.Memo Line"."Inv. Discount Amount"
                                    else
                                        AdvanceTotalLineAmount :=
                                          Round(
                                            ("Sales Cr.Memo Line"."Line Amount" - "Sales Cr.Memo Line"."Inv. Discount Amount") *
                                              (1 + "Sales Cr.Memo Line"."VAT %" / 100 * (1 - "Sales Cr.Memo Header"."VAT Base Discount %" / 100)),
                                              Currency."Amount Rounding Precision");
                                    if "Sales Cr.Memo Header"."Currency Code" <> '' then
                                        AdvanceTotalLineAmount :=
                                          CurrExchRate.ExchangeAmtFCYToLCY(
                                            "Sales Cr.Memo Header"."Posting Date", "Sales Cr.Memo Header"."Currency Code", AdvanceTotalLineAmount,
                                            "Sales Cr.Memo Header"."Currency Factor");
                                end;
                                // stop az00.mz
                                // start az03.mz
                                if SalesSetup."Adv. Invoice in Closing CM" = SalesSetup."Adv. Invoice in Closing CM"::Paid then begin
                                    DtldCustLedgEntry.Reset;
                                    DtldCustLedgEntry.SetCurrentKey("Cust. Ledger Entry No.", "Entry Type", "Document Type", "Posting Date");
                                    DtldCustLedgEntry.SetRange("Cust. Ledger Entry No.", "Sales Cr.Memo Line"."Entry No. Advance Entry");
                                    DtldCustLedgEntry.SetRange("Entry Type", DtldCustLedgEntry."Entry Type"::Application);
                                    DtldCustLedgEntry.SetRange("Document Type", DtldCustLedgEntry."Document Type"::Payment);
                                    if DtldCustLedgEntry.FindLast then
                                        PostingDateAdvance := DtldCustLedgEntry."Posting Date"
                                    else
                                        PostingDateAdvance := 0D;
                                end else
                                    PostingDateAdvance := CustLedgEntry."Posting Date";
                                // stop az03.mz

                                // Start psa01.dde
                                VATAmountLine.Init;
                                VATAmountLine."VAT Identifier" := "VAT Identifier";
                                VATAmountLine."VAT Calculation Type" := "VAT Calculation Type";
                                VATAmountLine."Tax Group Code" := "Tax Group Code";
                                VATAmountLine."VAT %" := "VAT %";
                                VATAmountLine."VAT Base" := -Amount;
                                VATAmountLine."Amount Including VAT" := -"Amount Including VAT";
                                // start az07.mz
                                if not ("Sales Invoice Header"."Prices Including VAT") and
                                   ("Sales Cr.Memo Header"."Prices Including VAT") then
                                    VATAmountLine."Line Amount" := -Amount // Hart den nettobetrag
                                else
                                    // stop az07.mz
                                    VATAmountLine."Line Amount" := -"Line Amount";
                                if "Allow Invoice Disc." then
                                    VATAmountLine."Inv. Disc. Base Amount" := -"Line Amount";
                                VATAmountLine."Invoice Discount Amount" := -"Inv. Discount Amount";
                                VATAmountLine.InsertLine;
                                // Stop psa01.dde
                            end;
                        }

                        trigger OnAfterGetRecord()
                        var
                            cmCustLedgEntryLoc: Record "Cust. Ledger Entry";
                            dtldCustLedgEntryLoc: Record "Detailed Cust. Ledg. Entry";
                        begin
                            // start az03.mz
                            if SalesSetup."Adv. Invoice in Closing CM" = SalesSetup."Adv. Invoice in Closing CM"::Paid then
                                PostingDateAdvanceText := C_AZ001 // Zahlungsdatum
                            else
                                PostingDateAdvanceText := C_AZ002; // Rechnunsdatum
                            // start az03.mz
                            // start az05.mz

                            // start az05.mz
                            cmCustLedgEntryLoc.Reset;
                            cmCustLedgEntryLoc.SetCurrentKey("Document No.", "Document Type", "Customer No.");
                            cmCustLedgEntryLoc.SetRange("Document Type", cmCustLedgEntryLoc."Document Type"::"Credit Memo");
                            cmCustLedgEntryLoc.SetRange("Document No.", "No.");
                            if cmCustLedgEntryLoc.FindFirst then begin
                                dtldCustLedgEntryLoc.Reset;
                                dtldCustLedgEntryLoc.SetCurrentKey("Cust. Ledger Entry No.", "Entry Type");
                                dtldCustLedgEntryLoc.SetRange("Cust. Ledger Entry No.", cmCustLedgEntryLoc."Entry No.");
                                dtldCustLedgEntryLoc.SetRange("Entry Type", dtldCustLedgEntryLoc."Entry Type"::Application);
                                dtldCustLedgEntryLoc.SetRange(Unapplied, true);
                                if not dtldCustLedgEntryLoc.IsEmpty then
                                    CurrReport.Skip;
                            end;
                            // stop az05.mz
                        end;
                    }
                    dataitem(TextFooter; "Integer")
                    {
                        DataItemLinkReference = "Sales Invoice Header";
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
                            // start kfw013.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            // stop kfw013.tmi
                            // start kfw014.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Invoice Header"."No.", 0, 1));
                            // stop kfw014.tmi
                        end;
                    }
                    dataitem(VATSpec; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATSpec_VATBase; VATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        column(VATSpec_VATAmount; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_LineAmount; VATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_InvDiscBaseAmount; VATAmountLine."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_InvDiscAmount; VATAmountLine."Invoice Discount Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_VATPercent; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATSpec_VATIdentifier; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATSpec_Number; Number)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                        end;

                        trigger OnPreDataItem()
                        begin
                            if VATAmountLine.GetTotalVATAmount = 0 then
                                CurrReport.Break;
                            SetRange(Number, 1, VATAmountLine.Count);

                            // start kfw02.sth
                            if VATAmountLine.Count <= 1 then
                                CurrReport.Break;
                            // stop kfw02.sth

                            CurrReport.CreateTotals(
                              VATAmountLine."Line Amount", VATAmountLine."Inv. Disc. Base Amount",
                              VATAmountLine."Invoice Discount Amount", VATAmountLine."VAT Base", VATAmountLine."VAT Amount");
                        end;
                    }
                    dataitem(VATClauseEntryCounter; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATClauseVATIdentifier; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATClauseCode; VATAmountLine."VAT Clause Code")
                        {
                        }
                        column(VATClauseDescription; VATClause.Description)
                        {
                        }
                        column(VATClauseDescription2; VATClause."Description 2")
                        {
                        }
                        column(VATClauseAmount; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATClausesCaption; VATClausesCap)
                        {
                        }
                        column(VATClauseVATIdentifierCaption; VATIdentifierCaptionLbl)
                        {
                        }
                        column(VATClauseVATAmtCaption; VATAmountCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                            if not VATClause.Get(VATAmountLine."VAT Clause Code") then
                                CurrReport.Skip;
                            VATClause.TranslateDescription("Sales Invoice Header"."Language Code");
                        end;

                        trigger OnPreDataItem()
                        begin
                            Clear(VATClause);
                            SetRange(Number, 1, VATAmountLine.Count);
                            CurrReport.CreateTotals(VATAmountLine."VAT Amount");
                        end;
                    }
                    dataitem(VATSpecLCY; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATSpecLCY_HeaderCaption; VATSpecLCY_HeaderCaption)
                        {
                        }
                        column(VATSpecLCY_VALExchRate; VALExchRate)
                        {
                        }
                        column(VATSpecLCY_VALVATBaseLCY; VALVATBaseLCY)
                        {
                            AutoFormatType = 1;
                        }
                        column(VATSpecLCY_VALVATAmountLCY; VALVATAmountLCY)
                        {
                            AutoFormatType = 1;
                        }
                        column(VATSpecLCY_VATPercent; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATSpecLCY_VATIdentifier; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATSpecLCY_Number; Number)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);

                            VALVATBaseLCY := Round(VATAmountLine."VAT Base" / "Sales Invoice Header"."Currency Factor");
                            VALVATAmountLCY := Round(VATAmountLine."VAT Amount" / "Sales Invoice Header"."Currency Factor");
                        end;

                        trigger OnPreDataItem()
                        begin
                            if (not GLSetup."Print VAT specification in LCY") or
                               ("Sales Invoice Header"."Currency Code" = '') or
                               (VATAmountLine.GetTotalVATAmount = 0) then
                                CurrReport.Break;

                            SetRange(Number, 1, VATAmountLine.Count);
                            CurrReport.CreateTotals(VALVATBaseLCY, VALVATAmountLCY);

                            if GLSetup."LCY Code" = '' then
                                VATSpecLCY_HeaderCaption := Text007 + Text008
                            else
                                VATSpecLCY_HeaderCaption := Text007 + Format(GLSetup."LCY Code");

                            CurrExchRate.FindCurrency("Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code", 1);
                            CalculatedExchRate := Round(1 / "Sales Invoice Header"."Currency Factor" * CurrExchRate."Exchange Rate Amount", 0.000001);
                            VALExchRate := StrSubstNo(Text009, CalculatedExchRate, CurrExchRate."Exchange Rate Amount");
                        end;
                    }
                    dataitem(Total; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(Total_DueText; DueText)
                        {
                        }
                        column(Total_CurrencyText; CurrencyText)
                        {
                        }
                        column(Total_AmtIncVATCalc; AmtIncVATCalc)
                        {
                        }
                        column(Total_PaymDiscountText; PaymDiscountText)
                        {
                        }
                        column(Total_PaymentDiscount; PaymentDiscount)
                        {
                        }
                        column(Total_Number; Number)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // start kfw02.sth + KFW10.cmu
                            PaymentDiscount := NNC_TotalInclVAT2 -
                              (Round(NNC_TotalInclVAT2 * PaymentTerms."Discount %" / 100));
                            AmtIncVATCalc := NNC_TotalInclVAT2;
                            // stop kfw02.sth + KFW10.cmu

                            // Start psa01.dde
                            AmtIncVATCalc := AmtIncVATCalc - "Sales Cr.Memo Header"."Amount Including VAT";
                            if "Sales Invoice Header"."Payment Discount %" <> 0 then begin
                                // PaymentDiscount := PaymentDiscount -"Sales Cr.Memo Header"."Amount Including VAT"; // HIS.DAKO--
                                // HIS.DAKO HOER46-69++
                                PaymentDiscount := AmtIncVATCalc - Round(((AmtIncVATCalc / 100) * "Sales Invoice Header"."Payment Discount %"), 0.01);
                                // HIS.DAKO--
                            end;
                            // Stop psa01.dde
                        end;
                    }
                    dataitem(LineFee; "Integer")
                    {
                        DataItemTableView = SORTING(Number) ORDER(Ascending) WHERE(Number = FILTER(1 ..));
                        column(LineFeeCaptionLbl; TempLineFeeNoteOnReportHist.ReportText)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if not DisplayAdditionalFeeNote then
                                CurrReport.Break;

                            if Number = 1 then begin
                                if not TempLineFeeNoteOnReportHist.FindSet then
                                    CurrReport.Break
                            end else
                                if TempLineFeeNoteOnReportHist.Next = 0 then
                                    CurrReport.Break;
                        end;
                    }
                    dataitem(SalesDocText; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(Number_SalesDocText; Number)
                        {
                        }
                        column(Text_SalesDocText; ReportUtils.GetBlockLine(Number))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            // start kvs002.nu
                            if SalesSetup."Text Code for Sales Invoice" <> '' then begin
                                SetRange(Number, 1, ReportUtils.FindExtTextBlocks(CurrReport.ObjectId(false), SalesSetup."Text Code for Sales Invoice", WorkDate, "Sales Invoice Header"."Language Code"));
                            end else begin
                                CurrReport.Break;
                            end;
                            // stop kvs002.nu
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then begin
                        CopyText := Text003;
                        OutputNo += 1;
                    end;

                    // start KFW10.CMU
                    NNC_TotalLCY := 0;
                    NNC_TotalExclVAT := 0;
                    NNC_VATAmt := 0;
                    NNC_TotalInclVAT := 0;
                    NNC_PmtDiscOnVAT := 0;
                    NNC_TotalInclVAT2 := 0;
                    NNC_VatAmt2 := 0;
                    NNC_TotalExclVAT2 := 0;
                    NNC_SalesLineLineAmt := 0;
                    NNC_SalesLineInvDiscAmt := 0;
                    PaymentDiscount := 0;
                    AmtIncVATCalc := 0;
                    // stop KFW10.CMU

                    // start kfw04.MS, kfw08.MS
                    CarryAmount := 0;
                    CarryAmountBundle := 0;
                    // stop kfw04.MS, kfw08.MS

                    TotalSubTotal := 0;
                    TotalInvoiceDiscountAmt := 0;
                    TotalAmount := 0;
                    TotalAmountVAT := 0;
                    TotalAmountInclVAT := 0;
                    TotalPaymentDiscountOnVAT := 0;

                    // start kvs001.tmi
                    if not Job.Get("Sales Invoice Header"."Job No.") then begin
                        Job.Init;
                    end;
                    // stop kvs001.tmi
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview then
                        SalesInvCountPrinted.Run("Sales Invoice Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + Cust."Invoice Copies" + 1;
                    if NoOfLoops <= 0 then
                        NoOfLoops := 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                DocTextTranslationLoc: Record "Document Text Translation";
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW016.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW016.tmi

                // start kfw02.sth + kfw013.tmi
                // IF RespCenter.GET("Responsibility Center") THEN BEGIN
                //   FormatAddr.RespCenter(CompanyAddr,RespCenter);
                //   CompanyInfo."Phone No." := RespCenter."Phone No.";
                //   CompanyInfo."Fax No." := RespCenter."Fax No.";
                // END ELSE BEGIN
                //   FormatAddr.Company(CompanyAddr,CompanyInfo);
                // END;

                if "Responsibility Center" <> '' then begin
                    ResponsibilityCenter.Get("Responsibility Center");
                    SenderWindow := ResponsibilityCenter."Letter Short Address";
                end
                else begin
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
                // stop kfw02.sth + kfw013.tmi

                // start kfw013.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw013.tmi

                // start psa002.mz
                // PostedDocDim1.SETRANGE("Table ID",DATABASE::"Sales Invoice Header");
                // PostedDocDim1.SETRANGE("Document No.","Sales Invoice Header"."No.");
                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");
                // stop psa002.mz

                // start kfw02.sth
                // Print Salespersonlogic
                // IF "Salesperson Code" = '' THEN BEGIN
                //   SalesPurchPerson.INIT;
                //   SalesPurchPersonNameCaption := '';
                // END ELSE BEGIN
                //   SalesPurchPerson.GET("Salesperson Code");
                //   SalesPurchPersonNameCaption := Text000;
                // END;

                if "Order No." = '' then
                    OrderNoCaption := ''
                else
                    OrderNoCaption := FieldCaption("Order No.");


                if "Print Salesperson" = "Print Salesperson"::"Salesperson Code1" then begin
                    if "Salesperson Code" = '' then begin
                        Clear(SalesPurchPerson);
                        SalesPurchPersonNameCaption := '';
                    end else begin
                        SalesPurchPerson.Get("Salesperson Code");
                        SalesPurchPersonNameCaption := Text000;
                    end;
                end
                else begin
                    if "Salesperson Code 2" = '' then begin
                        Clear(SalesPurchPerson);
                        SalesPurchPersonNameCaption := '';
                    end else begin
                        SalesPurchPerson.Get("Salesperson Code 2");
                        SalesPurchPersonNameCaption := Text000;
                    end;
                end;

                // start kvs001.tmi
                if not SalesPurchPerson.IsEmpty then begin
                    if SalesPurchPerson."Phone No." <> '' then begin
                        SalesPurchPerson_PhoneNo := SalesPurchPerson."Phone No.";
                    end;
                    if SalesPurchPerson."E-Mail" <> '' then begin
                        SalesPurchPerson_Email := SalesPurchPerson."E-Mail";
                    end;
                    if SalesPurchPerson."Fax No." <> '' then begin
                        SalesPurchPerson_FaxNo := SalesPurchPerson."Fax No.";
                    end;
                end;
                // stop kvs001.tmi

                if "Sales Invoice Header"."Assigned UserID" = '' then begin
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin

                    if AssignedUser.Get("Sales Invoice Header"."Assigned UserID") then begin
                        if AssignedUser."Salespers./Purch. Code" <> '' then begin
                            if SalesPurchPerson2.Get(AssignedUser."Salespers./Purch. Code") then begin
                                ClerkNameCaption := C_KFW000;
                                Clerk_Name := SalesPurchPerson2.Name;
                                SalesPurchPerson_PhoneNo := SalesPurchPerson2."Phone No.";
                                SalesPurchPerson_Email := SalesPurchPerson2."E-Mail";
                            end
                            else begin
                                Clear(AssignedUser);
                                ClerkNameCaption := '';
                                Clerk_Name := '';
                            end;
                        end
                        else begin
                            Clear(AssignedUser);
                            ClerkNameCaption := '';
                            Clerk_Name := '';
                        end;
                    end
                    else begin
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

                // start kvs001.tmi
                if SalesPurchPerson_FaxNo = '' then begin
                    SalesPurchPerson_FaxNo := CompanyInfo."Fax No.";
                end;
                // stop kvs001.tmi

                // New variable "External Document No."
                if "Sales Invoice Header"."External Document No." <> '' then begin
                    ExtDocNoCaption := C_KFW005;
                end
                else begin
                    ExtDocNoCaption := '';
                end;
                // stop kfw02.ikr

                if "Your Reference" = '' then
                    YourReferenceCaption := ''
                else
                    YourReferenceCaption := FieldCaption("Your Reference");

                // start kfw018.tmi
                //IF "VAT Registration No." = '' THEN
                //  YourVATNoCaption := ''
                //ELSE
                //YourVATNoCaption := CompanyInfo.GetRegistrationNumberLbl;
                // HIS165.DAKO++
                SalesSetup.Get;
                case SalesSetup."Print VAT Registration No." of
                    SalesSetup."Print VAT Registration No."::Customer:
                        YourVATNoCaption := CompanyInfo.GetRegistrationNumberLbl;
                    SalesSetup."Print VAT Registration No."::Company:
                        begin
                            YourVATNoCaption := txtOurVATRegNo;
                            CompanyInfo.Get;
                            "Sales Invoice Header"."VAT Registration No." := CompanyInfo."VAT Registration No.";
                        end;
                    SalesSetup."Print VAT Registration No."::None:
                        begin
                            YourVATNoCaption := '';
                            "Sales Invoice Header"."VAT Registration No." := '';
                        end;
                end;  //CASE
                // HIS165.DAKO--

                // DAKO++
                // Start PSA006.dde
                EfficiencyDateText := DocTextTranslationLoc.GetEfficiencyDateText("Language Code");
                // Stop PSA006.dde
                // DAKO--

                // stop kfw018.tmi
                // start kfw013.tmi
                //YourVATNoCaption := FIELDCAPTION("VAT Registration No.");
                // start kfw018.tmi
                //YourVATNoCaption := VATRegNoCaptionLbl;
                // stop kfw013.tmi,kfw018.tmi

                if "Currency Code" = '' then begin
                    GLSetup.TestField("LCY Code");
                    TotalText := StrSubstNo(Text001, GLSetup."LCY Code");
                    TotalInclVATText := StrSubstNo(Text002, GLSetup."LCY Code");
                    TotalExclVATText := StrSubstNo(Text006, GLSetup."LCY Code");
                end else begin
                    TotalText := StrSubstNo(Text001, "Currency Code");
                    TotalInclVATText := StrSubstNo(Text002, "Currency Code");
                    TotalExclVATText := StrSubstNo(Text006, "Currency Code");
                end;

                FormatAddr.SalesInvBillTo(CustAddr, "Sales Invoice Header");
                if not Cust.Get("Bill-to Customer No.") then
                    Clear(Cust);

                if "Payment Terms Code" = '' then
                    PaymentTerms.Init
                else begin
                    PaymentTerms.Get("Payment Terms Code");
                    PaymentTerms.TranslateDescription(PaymentTerms, "Language Code");
                end;

                if "Shipment Method Code" = '' then
                    ShipmentMethod.Init
                else begin
                    ShipmentMethod.Get("Shipment Method Code");
                    ShipmentMethod.TranslateDescription(ShipmentMethod, "Language Code");
                end;

                ShowShippingAddr := FormatAddr.SalesInvShipTo(ShipToAddr, CustAddr, "Sales Invoice Header");

                // start kfw02.sth
                // Show Adress only when its different from the main Address
                // ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                ShowInvoiceAddr := false;
                // stop kfw02.sth

                GetLineFeeNoteOnReportHist("No.");

                // start kfw02.sth
                FormatAddr.SalesInvSellTo(InvoiceToAddr, "Sales Invoice Header");
                for i := 1 to ArrayLen(InvoiceToAddr) do begin
                    if InvoiceToAddr[i] <> CustAddr[i] then
                        ShowInvoiceAddr := true;
                end;

                if ShowShippingAddr then begin
                    ShipmentAddressCaption := C_KFW002;
                end
                else begin
                    ShipmentAddressCaption := '';
                    Clear(ShipToAddr);
                end;

                if ShowInvoiceAddr then begin
                    InvoiceAddressCaption := C_KFW003;
                end
                else begin
                    InvoiceAddressCaption := '';
                    Clear(InvoiceToAddr);
                end;
                // stop kfw02.sth
                // HIS.DAKO++
                CheckCompanyLocationAddr;
                CheckCompanyLocationLanguage("Language Code");
                // HIS.DAKO--

                if LogInteraction then
                    if not CurrReport.Preview then begin
                        if "Bill-to Contact No." <> '' then
                            SegManagement.LogDocument(
                              4, "No.", 0, 0, DATABASE::Contact, "Bill-to Contact No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '')
                        else
                            SegManagement.LogDocument(
                              4, "No.", 0, 0, DATABASE::Customer, "Bill-to Customer No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '');
                    end;

                // start kfw02.sth + KFW10.CMU
                PricesInclVATtxt := Format("Sales Invoice Header"."Prices Including VAT");
                // Moved from Section Total Body (2)
                if "Sales Invoice Header"."Currency Code" = '' then begin
                    CurrencyText := GLSetup."LCY Code";
                end else begin
                    CurrencyText := "Sales Invoice Header"."Currency Code";
                end;
                if PaymentTerms."Discount %" <> 0 then begin
                    PaymDiscountText := StrSubstNo(
                     C_KFW007,
                     Format("Sales Invoice Header"."Pmt. Discount Date"), Format(PaymentTerms."Discount %"));
                end;
                DueText := StrSubstNo(C_KFW008, "Sales Invoice Header"."Due Date");
                // stop kfw02.sth + stop KFW10.CMU
                // start az06.mz
                // findung letzter SChlussgutschrift
                "Sales Cr.Memo Header".Reset;
                "Sales Cr.Memo Header".SetCurrentKey("Applies-to Doc. No.", "Applies-to Doc. Type", "Advance Document Type");
                "Sales Cr.Memo Header".SetRange("Applies-to Doc. Type", "Sales Cr.Memo Header"."Applies-to Doc. Type"::Invoice);
                "Sales Cr.Memo Header".SetRange("Applies-to Doc. No.", "No.");
                "Sales Cr.Memo Header".SetRange("Advance Document Type", "Sales Cr.Memo Header"."Advance Document Type"::"AdvClos. Credit Memo");
                if "Sales Cr.Memo Header".FindLast then begin
                    if ("Sales Cr.Memo Header"."Adv. Source Type" = "Sales Cr.Memo Header"."Adv. Source Type"::Sales) and
                       ("Sales Cr.Memo Header"."Adv. Source No." <> '') then begin
                        AdvOrderNo := "Sales Cr.Memo Header"."Adv. Source No.";
                    end else begin
                        AdvOrderNo := '';
                    end;
                end;
                // stop az06.mz

                // START ECM001.stw
                StartArchiveDocumentToECM("Sales Invoice Header");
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
            column(CertificatePicture; CompanyInfo."Certificate Picture")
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
                    field(PrintOnNotePaper; PrintOnNotePaper)
                    {
                        Caption = 'Print with Notepaper';
                    }
                    field(DisplayAdditionalFeeNote; DisplayAdditionalFeeNote)
                    {
                        Caption = 'Show Additional Fee Note';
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
        GLSetup.Get;
        CompanyInfo.Get;
        SalesSetup.Get;

        // start kfw017.tmi
        LogoPos := 0;
        // stop kfw017.tmi

        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    // start kfw013.tmi
                    LogoPos := 1;
                    // stop kfw013.tmi
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    // start kfw013.tmi
                    LogoPos := 2;
                    // stop kfw013tmi
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    // start kfw013.tmi
                    LogoPos := 3;
                    // stop kfw013.tmi
                end;
        end;

        // start kfw013.tmi
        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // stop kfw013.tmi

        // start kvs002.nu
        CompanyInfo.CalcFields("Certificate Picture");
        // stop kvs002.nu
    end;

    trigger OnPreReport()
    begin
        if not CurrReport.UseRequestPage then
            InitLogInteraction;
        CheckCompanyLocationAddr;  // DAKO++
    end;

    var
        Text000: Label 'Salesperson';
        Text001: Label 'Total %1';
        Text002: Label 'Total %1 Incl. VAT';
        Text003: Label 'COPY';
        Text004: Label 'Invoice';
        Text005: Label 'Page %1';
        Text006: Label 'Total %1 Excl. VAT';
        GLSetup: Record "General Ledger Setup";
        ShipmentMethod: Record "Shipment Method";
        PaymentTerms: Record "Payment Terms";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        Cust: Record Customer;
        VATAmountLine: Record "VAT Amount Line" temporary;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        RespCenter: Record "Responsibility Center";
        Language: Record Language;
        CurrExchRate: Record "Currency Exchange Rate";
        VATClause: Record "VAT Clause";
        TempLineFeeNoteOnReportHist: Record "Line Fee Note on Report Hist." temporary;
        SalesInvCountPrinted: Codeunit "Sales Inv.-Printed";
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        SalesShipmentBuffer: Record "Sales Shipment Buffer" temporary;
        PostedShipmentDate: Date;
        CustAddr: array[10] of Text[50];
        ShipToAddr: array[10] of Text[50];
        CompanyAddrLeft: array[10] of Text[50];
        OrderNoCaption: Text[30];
        SalesPurchPersonNameCaption: Text[30];
        YourVATNoCaption: Text[80];
        PricesInclVATtxt: Text[30];
        YourReferenceCaption: Text[80];
        TotalText: Text[50];
        TotalExclVATText: Text[50];
        TotalInclVATText: Text[50];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        ShowShippingAddr: Boolean;
        i: Integer;
        NextEntryNo: Integer;
        FirstValueEntryNo: Integer;
        DimText: Text;
        OldDimText: Text[75];
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        LogInteraction: Boolean;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        VATSpecLCY_HeaderCaption: Text[80];
        Text007: Label 'VAT Amount Specification in ';
        Text008: Label 'Local Currency';
        VALExchRate: Text[50];
        Text009: Label 'Exchange rate: %1/%2';
        CalculatedExchRate: Decimal;
        Text010: Label 'Prepayment Invoice';
        OutputNo: Integer;
        TotalSubTotal: Decimal;
        TotalAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalAmountVAT: Decimal;
        TotalInvoiceDiscountAmt: Decimal;
        TotalPaymentDiscountOnVAT: Decimal;
        [InDataSet]
        LogInteractionEnable: Boolean;
        DisplayAssemblyInfo: Boolean;
        PhoneNoCaptionLbl: Label 'Phone No.';
        HomePageCaptionLbl: Label 'Home Page';
        GiroNoCaptionLbl: Label 'Giro No.';
        BankNameCaptionLbl: Label 'Bank';
        BankAccountNoCaptionLbl: Label 'Account No.';
        DueDateCaptionLbl: Label 'Due Date';
        InvoiceNoCaptionLbl: Label 'Invoice No.';
        PostingDateCaptionLbl: Label 'Posting Date';
        RegNoCaptionLbl: Label 'Registration No.';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        UnitPriceCaptionLbl: Label 'Unit Price';
        DiscountCaptionLbl: Label 'Discount %';
        AmountCaptionLbl: Label 'Amount';
        VATClausesCap: Label 'VAT Clause';
        PostedShipmentDateCaptionLbl: Label 'Posted Shipment Date';
        SubtotalCaptionLbl: Label 'Subtotal';
        VATDiscountAmountCaptionLbl: Label 'Payment Discount on VAT';
        ShipmentCaptionLbl: Label 'Shipment';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        VATAmountSpecificationCaptionLbl: Label 'VAT Amount Specification';
        InvDiscountBaseAmountCaptionLbl: Label 'Invoice Discount Base Amount';
        LineAmountCaptionLbl: Label 'Line Amount';
        ShipToAddressCaptionLbl: Label 'Ship-to Address';
        EmailCaptionLbl: Label 'E-Mail';
        InvDiscountAmountCaptionLbl: Label 'Inv. Discount Amount';
        VATPercentCaptionLbl: Label 'VAT %';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        TotalCaptionLbl: Label 'Total';
        ShipmentMethod_DescriptionCaptionLbl: Label 'Shipment Method';
        DocDateCaptionLbl: Label 'Date';
        DisplayAdditionalFeeNote: Boolean;
        _KFW_: Integer;
        C_KFW000: Label 'Clerk';
        C_KFW001: Label 'Your Order';
        AssignedUser: Record "User Setup";
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        ResponsibilityCenter: Record "Responsibility Center";
        SalesInvLine2: Record "Sales Invoice Line";
        ClerkNameCaption: Text[50];
        Clerk_Name: Text[50];
        SalesPurchPerson_PhoneNo: Text[30];
        SalesPurchPerson_Email: Text[80];
        CompanyAddrRight: array[10] of Text[50];
        ExtDocNoCaption: Text[30];
        ShipmentAddressCaption: Text[30];
        InvoiceAddressCaption: Text[30];
        InvoiceToAddr: array[10] of Text[50];
        NoCrossRefSlash: Text[60];
        SenderWindow: Text[80];
        PrintOnNotePaper: Boolean;
        IsBundle: Boolean;
        PrintTotalBundle: Boolean;
        ShowInvoiceAddr: Boolean;
        BundleLevel: Integer;
        C_KFW002: Label 'Shippingaddress';
        C_KFW003: Label 'Salesaddress';
        C_KFW004: Label '/';
        C_KFW005: Label 'Your Order';
        C_KFW006: Label 'Shipment';
        CurrencyText: Text[80];
        PaymDiscountText: Text[80];
        C_KFW007: Label 'Payment until %1 with discount of %2 %:';
        DueText: Text[80];
        C_KFW008: Label 'Payment until %1 without discount: ';
        CarryAmount: Decimal;
        CarryAmountBundle: Decimal;
        GenLib: Codeunit "General Lib";
        NNC_TotalLCY: Decimal;
        NNC_TotalExclVAT: Decimal;
        NNC_VATAmt: Decimal;
        NNC_TotalInclVAT: Decimal;
        NNC_PmtDiscOnVAT: Decimal;
        NNC_TotalInclVAT2: Decimal;
        NNC_VatAmt2: Decimal;
        NNC_TotalExclVAT2: Decimal;
        NNC_SalesLineLineAmt: Decimal;
        NNC_SalesLineInvDiscAmt: Decimal;
        PaymentDiscount: Decimal;
        AmtIncVATCalc: Decimal;
        _AZ_: Boolean;
        CustLedgEntry: Record "Cust. Ledger Entry";
        Currency: Record Currency;
        PostingDateAdvanceText: Text[30];
        PostingDateAdvanceText2: Text[30];
        PostingDateAdvance: Date;
        AdvanceTotalLineAmount: Decimal;
        C_AZ001: Label 'Last pay.- date';
        C_AZ002: Label 'Invoice- Date';
        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        C_AZ010: Label 'Prepayment Invoice';
        C_AZ011: Label 'Advance Invoice';
        C_AZ012: Label 'Closing Invoice';
        CustVendNoCaptionLbl: Label 'Customer No.';
        FaxNoCaptionLbl: Label 'Fax No.';
        PageCaptionLbl: Label 'Page';
        PositionCaptionLbl: Label 'Position';
        No_ExtNoCaptionLbl: Label 'No./External No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        UOMCaptionLbl: Label 'Unit of Measure';
        ShipmentDateCaptionLbl: Label 'Ship. Date';
        ContinuedCaptionLbl: Label 'Continued';
        InvDiscountAmount2CaptionLbl: Label 'Invoice Discount Amount';
        Adv_PrepaymentCaptionLbl: Label 'Advance';
        Adv_DocNoCaptionLbl: Label 'Doc. No.';
        Adv_VATAmountCaptionLbl: Label 'VAT';
        Adv_PrepaymentAmountInclVATCaptionLbl: Label 'Advance';
        Adv_RemainingAmountCaptionLbl: Label 'Open Amount';
        VATSpecLCY_VATIdentifierCaptionLbl: Label 'VAT Id.';
        LogoPos: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Invoice No.';
        JobNoCaptionLbl: Label 'Job No.';
        AdvOrderNo: Code[20];
        AdvOrderNoCaptionLbl: Label 'Order No.';
        DocTextTranslation: Record "Document Text Translation";
        _ECM_: Integer;
        DocumentID: Text;
        _KVS_: Integer;
        SalesPurchPerson_FaxNo: Text[30];
        Job: Record Job;
        txtOurVATRegNo: Label 'Our VAT Reg.-No.';
        CompanyLocation: Record "Company Location";
        EfficiencyDateText: Text;
        DocumentDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML;

    [Scope('Internal')]
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractTmplCode(4) <> '';
    end;

    local procedure FindPostedShipmentDate(): Date
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentBuffer2: Record "Sales Shipment Buffer" temporary;
    begin
        NextEntryNo := 1;
        if "Sales Invoice Line"."Shipment No." <> '' then
            if SalesShipmentHeader.Get("Sales Invoice Line"."Shipment No.") then
                exit(SalesShipmentHeader."Posting Date");

        if "Sales Invoice Header"."Order No." = '' then
            exit("Sales Invoice Header"."Posting Date");

        case "Sales Invoice Line".Type of
            "Sales Invoice Line".Type::Item:
                GenerateBufferFromValueEntry("Sales Invoice Line");
            "Sales Invoice Line".Type::"G/L Account", "Sales Invoice Line".Type::Resource,
          "Sales Invoice Line".Type::"Charge (Item)", "Sales Invoice Line".Type::"Fixed Asset":
                GenerateBufferFromShipment("Sales Invoice Line");
            "Sales Invoice Line".Type::" ":
                exit(0D);
        end;

        SalesShipmentBuffer.Reset;
        SalesShipmentBuffer.SetRange("Document No.", "Sales Invoice Line"."Document No.");
        SalesShipmentBuffer.SetRange("Line No.", "Sales Invoice Line"."Line No.");
        if SalesShipmentBuffer.Find('-') then begin
            SalesShipmentBuffer2 := SalesShipmentBuffer;
            if SalesShipmentBuffer.Next = 0 then begin
                SalesShipmentBuffer.Get(
                  SalesShipmentBuffer2."Document No.", SalesShipmentBuffer2."Line No.", SalesShipmentBuffer2."Entry No.");
                SalesShipmentBuffer.Delete;
                exit(SalesShipmentBuffer2."Posting Date");
            end;
            SalesShipmentBuffer.CalcSums(Quantity);
            if SalesShipmentBuffer.Quantity <> "Sales Invoice Line".Quantity then begin
                SalesShipmentBuffer.DeleteAll;
                exit("Sales Invoice Header"."Posting Date");
            end;
        end else
            exit("Sales Invoice Header"."Posting Date");
    end;

    local procedure GenerateBufferFromValueEntry(SalesInvoiceLine2: Record "Sales Invoice Line")
    var
        ValueEntry: Record "Value Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
        TotalQuantity: Decimal;
        Quantity: Decimal;
    begin
        TotalQuantity := SalesInvoiceLine2."Quantity (Base)";
        ValueEntry.SetCurrentKey("Document No.");
        ValueEntry.SetRange("Document No.", SalesInvoiceLine2."Document No.");
        ValueEntry.SetRange("Posting Date", "Sales Invoice Header"."Posting Date");
        ValueEntry.SetRange("Item Charge No.", '');
        ValueEntry.SetFilter("Entry No.", '%1..', FirstValueEntryNo);
        if ValueEntry.Find('-') then
            repeat
                if ItemLedgerEntry.Get(ValueEntry."Item Ledger Entry No.") then begin
                    if SalesInvoiceLine2."Qty. per Unit of Measure" <> 0 then
                        Quantity := ValueEntry."Invoiced Quantity" / SalesInvoiceLine2."Qty. per Unit of Measure"
                    else
                        Quantity := ValueEntry."Invoiced Quantity";
                    AddBufferEntry(
                      SalesInvoiceLine2,
                      -Quantity,
                      ItemLedgerEntry."Posting Date");
                    TotalQuantity := TotalQuantity + ValueEntry."Invoiced Quantity";
                end;
                FirstValueEntryNo := ValueEntry."Entry No." + 1;
            until (ValueEntry.Next = 0) or (TotalQuantity = 0);
    end;

    local procedure GenerateBufferFromShipment(SalesInvoiceLine: Record "Sales Invoice Line")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine2: Record "Sales Invoice Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        TotalQuantity: Decimal;
        Quantity: Decimal;
    begin
        TotalQuantity := 0;
        SalesInvoiceHeader.SetCurrentKey("Order No.");
        SalesInvoiceHeader.SetFilter("No.", '..%1', "Sales Invoice Header"."No.");
        SalesInvoiceHeader.SetRange("Order No.", "Sales Invoice Header"."Order No.");
        if SalesInvoiceHeader.Find('-') then
            repeat
                SalesInvoiceLine2.SetRange("Document No.", SalesInvoiceHeader."No.");
                SalesInvoiceLine2.SetRange("Line No.", SalesInvoiceLine."Line No.");
                SalesInvoiceLine2.SetRange(Type, SalesInvoiceLine.Type);
                SalesInvoiceLine2.SetRange("No.", SalesInvoiceLine."No.");
                SalesInvoiceLine2.SetRange("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
                if SalesInvoiceLine2.Find('-') then
                    repeat
                        TotalQuantity := TotalQuantity + SalesInvoiceLine2.Quantity;
                    until SalesInvoiceLine2.Next = 0;
            until SalesInvoiceHeader.Next = 0;

        SalesShipmentLine.SetCurrentKey("Order No.", "Order Line No.");
        SalesShipmentLine.SetRange("Order No.", "Sales Invoice Header"."Order No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentLine.SetRange("Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentLine.SetRange(Type, SalesInvoiceLine.Type);
        SalesShipmentLine.SetRange("No.", SalesInvoiceLine."No.");
        SalesShipmentLine.SetRange("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
        SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);

        if SalesShipmentLine.Find('-') then
            repeat
                if "Sales Invoice Header"."Get Shipment Used" then
                    CorrectShipment(SalesShipmentLine);
                if Abs(SalesShipmentLine.Quantity) <= Abs(TotalQuantity - SalesInvoiceLine.Quantity) then
                    TotalQuantity := TotalQuantity - SalesShipmentLine.Quantity
                else begin
                    if Abs(SalesShipmentLine.Quantity) > Abs(TotalQuantity) then
                        SalesShipmentLine.Quantity := TotalQuantity;
                    Quantity :=
                      SalesShipmentLine.Quantity - (TotalQuantity - SalesInvoiceLine.Quantity);

                    TotalQuantity := TotalQuantity - SalesShipmentLine.Quantity;
                    SalesInvoiceLine.Quantity := SalesInvoiceLine.Quantity - Quantity;

                    if SalesShipmentHeader.Get(SalesShipmentLine."Document No.") then begin
                        AddBufferEntry(
                          SalesInvoiceLine,
                          Quantity,
                          SalesShipmentHeader."Posting Date");
                    end;
                end;
            until (SalesShipmentLine.Next = 0) or (TotalQuantity = 0);
    end;

    local procedure CorrectShipment(var SalesShipmentLine: Record "Sales Shipment Line")
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine.SetCurrentKey("Shipment No.", "Shipment Line No.");
        SalesInvoiceLine.SetRange("Shipment No.", SalesShipmentLine."Document No.");
        SalesInvoiceLine.SetRange("Shipment Line No.", SalesShipmentLine."Line No.");
        if SalesInvoiceLine.Find('-') then
            repeat
                SalesShipmentLine.Quantity := SalesShipmentLine.Quantity - SalesInvoiceLine.Quantity;
            until SalesInvoiceLine.Next = 0;
    end;

    local procedure AddBufferEntry(SalesInvoiceLine: Record "Sales Invoice Line"; QtyOnShipment: Decimal; PostingDate: Date)
    begin
        SalesShipmentBuffer.SetRange("Document No.", SalesInvoiceLine."Document No.");
        SalesShipmentBuffer.SetRange("Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentBuffer.SetRange("Posting Date", PostingDate);
        if SalesShipmentBuffer.Find('-') then begin
            SalesShipmentBuffer.Quantity := SalesShipmentBuffer.Quantity + QtyOnShipment;
            SalesShipmentBuffer.Modify;
            exit;
        end;

        with SalesShipmentBuffer do begin
            "Document No." := SalesInvoiceLine."Document No.";
            "Line No." := SalesInvoiceLine."Line No.";
            "Entry No." := NextEntryNo;
            Type := SalesInvoiceLine.Type;
            "No." := SalesInvoiceLine."No.";
            Quantity := QtyOnShipment;
            "Posting Date" := PostingDate;
            Insert;
            NextEntryNo := NextEntryNo + 1
        end;
    end;

    local procedure DocCaption(): Text[250]
    begin
        if "Sales Invoice Header"."Prepayment Invoice" then
            exit(C_AZ010);
        // Start AZ001.mr
        if "Sales Invoice Header".Advance then
            exit(C_AZ011);
        // Stop AZ001.mr
        exit(C_AZ012);
    end;

    [Scope('Internal')]
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean; DisplayAsmInfo: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
    end;

    local procedure GetLineFeeNoteOnReportHist(SalesInvoiceHeaderNo: Code[20])
    var
        LineFeeNoteOnReportHist: Record "Line Fee Note on Report Hist.";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        Customer: Record Customer;
    begin
        TempLineFeeNoteOnReportHist.DeleteAll;
        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Invoice);
        CustLedgerEntry.SetRange("Document No.", SalesInvoiceHeaderNo);
        if not CustLedgerEntry.FindFirst then
            exit;

        if not Customer.Get(CustLedgerEntry."Customer No.") then
            exit;

        LineFeeNoteOnReportHist.SetRange("Cust. Ledger Entry No", CustLedgerEntry."Entry No.");
        LineFeeNoteOnReportHist.SetRange("Language Code", Customer."Language Code");
        if LineFeeNoteOnReportHist.FindSet then begin
            repeat
                TempLineFeeNoteOnReportHist.Init;
                TempLineFeeNoteOnReportHist.Copy(LineFeeNoteOnReportHist);
                TempLineFeeNoteOnReportHist.Insert;
            until LineFeeNoteOnReportHist.Next = 0;
        end else begin
            LineFeeNoteOnReportHist.SetRange("Language Code", Language.GetUserLanguage);
            if LineFeeNoteOnReportHist.FindSet then
                repeat
                    TempLineFeeNoteOnReportHist.Init;
                    TempLineFeeNoteOnReportHist.Copy(LineFeeNoteOnReportHist);
                    TempLineFeeNoteOnReportHist.Insert;
                until LineFeeNoteOnReportHist.Next = 0;
        end;
    end;

    local procedure ForceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;

    local procedure GetLineType(LineRecPar: Record "Sales Invoice Line") LineTypeRet: Integer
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

    local procedure StartArchiveDocumentToECM(var SalesInvoiceHeaderVar: Record "Sales Invoice Header")
    var
        Bridge: Codeunit ECMBridge;
        ECMManagement: Codeunit "ECM Management";
    begin
        // START ECM001.stw
        if not CurrReport.Preview and
           ECMManagement.ECMIsLicensed and
           not GuiAllowed
        then begin
            DocumentID := Bridge.SetIndexFields(SalesInvoiceHeaderVar.TableName, SalesInvoiceHeaderVar.GetPosition(false), false, false, 0, '');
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

