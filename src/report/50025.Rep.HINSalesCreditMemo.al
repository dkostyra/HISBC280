report 50025 "HISHIN - Sales Credit Memo"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION Framework (KFW)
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
    // 02  2008-07-31  IKR  01-12        Redesign Report, Extended "PrintOnNotePaper" in Option Requestfilter, Modified Header
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, Dimensionloop2: OnPredataitem
    //                                   - Used filter of the document text lines corrected
    //                                   - "Sales Cr.Memo Line" - OnAfterGetRecord: Code added to calculate some new globals
    //                                   - correct calculation of totals by using bundles
    // 04  2008-12-12  MS   01-12.KuQS05 calculate the CarryAmount and print it in section TransHeader and TransFooter
    // 05  2009-01-05  MS   01-12.KuQS04 Bugfixing in design:
    //                                   - print correct page number
    //                                   - correction of printing first header or following headers
    // 06  2009-07-07  MS   01-12.KuQS07 Sections in PageLoop (1), (2) changed:
    //                                   - Print a textbox with Source "DocumentCaption", not a fixed label "Credit Memo"
    //                                     (because there are also "Prepayment Credit Memos")
    //                                     Standardvalues of Globals Text005, Text011 changed to use it in Sections
    // 07  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 08  2009-08-21  SM   01-12.KuQS10 Fix calculation of CarryAmount:
    //                 MS                - CopyLoop - OnAfterGetRecord
    //                                   - RoundLoop - OnAfterGetRecord
    //                                   - GLAccitemRessFACharge - OnAfterGetRecord,OnPostDataItem
    //                                   - SubtotalEnd-Subtl/BundBund - OnAfterGetRecord,OnPostDataItem
    // 09  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Sales CR.Memo Line - OnAfterGetrecord)
    // 10  2011-04-16  GKU  01-12.05      Report Transformation Done for RTC(Code & Fields Added)
    // 11  2011-11-02  dh   01-13         print Document Footer Text
    // 12  2012-03-26  NU   01-06.11     Print empty lines in HeaderText and FooterText
    // 13  2012-09-18  TMI  00-31.02     Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    // 14  2012-10-02  DDE  01-21        use KFW field 5048888 "Assigned UserID" instead Standard field 9000 "Assigned User ID"
    // 15  2013-06-03  TMI  KT131        Performance improved by new date item for static elements (Logo)
    // 16  2013-07-23  TMI  KT557        Redesign MainTable and Dataitems used
    //                                   - Using unique naming of fields in Dataset
    //                                   - Correct visibility on Description2 lines, when indent string is added
    //                                   - Corrected ouput order of Description 1 and 2
    //                                   - Corrected Visibility of empty lines
    //                                   - Ensure Description2 is shown for all linetypes, if filled
    // 17  2013-08-06  TMI  KT557        Sync Trade Code cleanup
    // 18  2013-09-18  TMI  305          Integrate dynamic line format feature
    //                                   Add possibility to force page break during printing MainTable
    //                                   Summarize sections required for MainTable
    // 19  2013-09-20  TMI               Fix issue with visibility of DocHeader/Footer lines, if first line is empty
    // 20  2013-12-11  TMI  360          Change printing of document text
    // 21  2014-02-25  TMI  413          Fix issues with sum lines in MainTable
    // 22  2014-07-02  TMI  428          Report optimization
    //                                   - layout improved
    //                                   - unique field names in dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    // 23  2014-09-25  mr                Gutschriftstext analog zu NAV2013 Standard
    // 24  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 25  2015-03-02  MR   682          ECM-Bridge
    // 26  2015-07-03  DDE  808          ECM-Bridge Layout Customizations
    // 027 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 028 2015-11-03  TMI  765          Cleanup 2015
    // 029 2016-02-02  TMI  1075         Fix bundle print, remove unused items, sync Invoice with CrMemo
    // 030 2016-02-22  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 031 2016-04-05  MFS  1157         Check SingleInstance for PrintOnNotePaper
    // 032 2016-04-05  mr   1170         DocId only if NAS is printing
    // 033 2016-08-01  TMI  1226         Show VAT totals fixed (PriceIncVAT)
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION PSA (PSA)
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // TMI  Thomas Milz
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2015-10-20  tmi  873          DocumentFooterText removed
    // 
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
    // 01  16.02.12    mr                Use Standard-Report for Advance-Invoice too,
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
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-04-24  nu      68           Layoutadaption
    // 002 2018-05-02  nu      68           Layoutadaption
    // 003 2018-10-18  tmi     170          Copy from R50003 for HIN
    //                                      - add individual fields from job
    // 004 2019-01-15  nu      251          Insert SalesDocText and Certificate Picture
    // 005 2019-01-29  nu      251          Layoutadaption
    // 006 2020-06-09  stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    // 007 2021-11-26  stw     1594         Shipping Addr.
    // 
    // 001 2021-06-16  DAKO   200051037    DocCaption
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HINSalesCreditMemo.rdlc';

    Caption = 'Sales - Credit Memo';
    Permissions = TableData "Sales Shipment Buffer" = rimd;
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales Credit Memo';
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
                    column(InvoiceToAddrBlock; ReportUtils.GetAddrBlockFromArray(CustAddr))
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
                    column(PageCaption; StrSubstNo(Text006, ''))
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
                    column(OurVATNoCaption; OurVATNoCaption)
                    {
                    }
                    column(YourVATNo; YourVATNo)
                    {
                    }
                    column(OurVATNo; OurVATNo)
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
                    column(DocDate; Format("Sales Cr.Memo Header"."Document Date", 0, 4))
                    {
                    }
                    column(DocHeader_CustVendNo; "Sales Cr.Memo Header"."Bill-to Customer No.")
                    {
                    }
                    column(DocHeader_ExtDocNo; "Sales Cr.Memo Header"."External Document No.")
                    {
                    }
                    column(DocHeader_YourReference; "Sales Cr.Memo Header"."Your Reference")
                    {
                    }
                    column(DocHeader_VATRegistrationNo; "Sales Cr.Memo Header"."VAT Registration No.")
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
                    column(DocHeader_VAT_Base_Discount_; "Sales Cr.Memo Header"."VAT Base Discount %")
                    {
                    }
                    column(PricesInclVATtxt; PricesInclVATtxt)
                    {
                    }
                    column(PriceIncVat; "Sales Cr.Memo Header"."Prices Including VAT")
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
                    column(ReturnOrderNoCaption; ReturnOrderNoCaption)
                    {
                    }
                    column(JobNoCaption; JobNoCaptionLbl)
                    {
                    }
                    column(DocHeader_JobNo; "Sales Cr.Memo Header"."Job No.")
                    {
                        OptionCaption = 'Project No.';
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
                        DataItemLinkReference = "Sales Cr.Memo Header";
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
                            // stop kfw018.tmi
                            // start kfw020.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Cr.Memo Header"."No.", 0, 0));
                            // stop kfw020.tmi
                        end;
                    }
                    dataitem(HeaderDimension; "Integer")
                    {
                        DataItemLinkReference = "Sales Cr.Memo Header";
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

                            // start kfw028.tmi
                            if not DimSetEntry1.FindSet then
                                CurrReport.Break;
                            DimText := '';
                            repeat
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                            until DimSetEntry1.Next = 0;
                            // stop kfw028.tmi
                        end;
                    }
                    dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Cr.Memo Header";
                        DataItemTableView = SORTING("Document No.", "Line No.");
                        column(DocLine_LineNo; "Sales Cr.Memo Line"."Line No.")
                        {
                        }
                        column(NNC_TotalAmount; NNC_TotalAmount)
                        {
                        }
                        column(NNC_TotalInvDiscAmount; NNC_TotalInvDiscAmount)
                        {
                        }
                        column(NNC_TotalAmountInclVat; NNC_TotalAmountInclVat)
                        {
                        }
                        column(NNC_TotalLineAmount; NNC_TotalLineAmount)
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
                        column(DiscountCaption; DiscountCaption)
                        {
                        }
                        column(AmountCaption; AmountCaptionLbl)
                        {
                        }
                        column(SubTotalCaption; SubTotalCaptionLbl)
                        {
                        }
                        column(RetDateCaption; RetDateCaptionLbl)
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
                                if not "Sales Cr.Memo Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw018.tmi,kfw020.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Sales Cr.Memo Line".Indentation - 1);
                                // stop kfw018.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Cr.Memo Header"."No.", "Sales Cr.Memo Line"."Line No.", 0));
                                // stop kfw020.tmi
                            end;
                        }
                        dataitem(Standard; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(DocLine_PosNo; "Sales Cr.Memo Line"."Position No.")
                            {
                            }
                            column(DocLine_Description; "Sales Cr.Memo Line".Description)
                            {
                            }
                            column(DocLine_Description2; "Sales Cr.Memo Line"."Description 2")
                            {
                            }
                            column(DocLine_NoCrossRefSlash; NoCrossRefSlash)
                            {
                            }
                            column(DocLine_Quantity; "Sales Cr.Memo Line".Quantity)
                            {
                            }
                            column(DocLine_UOM; "Sales Cr.Memo Line"."Unit of Measure")
                            {
                            }
                            column(DocLine_UnitPrice; SalesCrMemoLine2."Unit Price")
                            {
                                AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                                AutoFormatType = 2;
                            }
                            column(DocLine_LineDiscount; SalesCrMemoLine2."Line Discount %")
                            {
                            }
                            column(DocLine_LineAmount; SalesCrMemoLine2."Line Amount")
                            {
                                AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                                AutoFormatType = 1;
                            }
                            column(DocLine_VAT; SalesCrMemoLine2."VAT %")
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(DocLine_SubTotal; "Sales Cr.Memo Line".Subtotal)
                            {
                                AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                                AutoFormatType = 1;
                            }
                            column(DocLine_NullPosType; Format("Sales Cr.Memo Line"."Null Position"))
                            {
                            }
                            column(DocLine_NullPosLineDiscount; SalesCrMemoLine2."Line Discount %")
                            {
                            }
                            column(DocLine_PostedReceiptDate; Format(PostedReceiptDate))
                            {
                            }
                            column(DocLine_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // start kfw018.tmi
                                if ("Sales Cr.Memo Line".Type = "Sales Cr.Memo Line".Type::Bundle) or
                                   ("Sales Cr.Memo Line".Type = "Sales Cr.Memo Line".Type::Subtotal)
                                then begin
                                    "Sales Cr.Memo Line".Subtotal := 0;
                                end;
                                // stop kfw018.tmi
                            end;

                            trigger OnPostDataItem()
                            begin
                                // start kfw018.tmi
                                if LineType = DocLineFormatRec."Line Type"::StandardLine then
                                    CarryAmount := CarryAmount + SalesCrMemoLine2."Line Amount";
                                if ("Sales Cr.Memo Line".Type = "Sales Cr.Memo Line".Type::"End-Subtotal/Bundle")
                                then begin
                                    CarryAmount := CarryAmount + CarryAmountBundle;
                                    CarryAmountBundle := 0;
                                end;
                                // stop kfw018.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw018.tmi
                                if not "Sales Cr.Memo Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // start kfw020.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, "Sales Cr.Memo Line"."Font Style", "Sales Cr.Memo Line".Indentation - 1);
                                // stop kfw018.tmi,kfw020.tmi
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
                                // start kfw02.ikr
                                if not "Sales Cr.Memo Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw02.ikr

                                SetRange(Number, 1, SalesShipmentBuffer.Count);

                                // start kfw018.tmi
                                if SalesShipmentBuffer.Count = 0 then
                                    CurrReport.Break;
                                // start kfw020.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::ShipmentLine, "Sales Cr.Memo Line".Indentation - 1);
                                // stop kfw018.tmi,kfw020.tmi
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
                                if not "Sales Cr.Memo Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw018.tmi,kfw020.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Sales Cr.Memo Line".Indentation - 1);
                                // stop kfw018.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Cr.Memo Header"."No.", "Sales Cr.Memo Line"."Line No.", 1));
                                // stop kfw020.tmi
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
                                if not "Sales Cr.Memo Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                DimSetEntry2.SetRange("Dimension Set ID", "Sales Cr.Memo Line"."Dimension Set ID");
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // start kfw018.tmi
                            LineType := GetLineType("Sales Cr.Memo Line");
                            if "Sales Cr.Memo Line"."Print Page Break" then
                                ForceNewPage;
                            // stop kfw018.tmi

                            NNC_TotalLineAmount += "Line Amount";
                            NNC_TotalAmountInclVat += "Amount Including VAT";
                            NNC_TotalInvDiscAmount += "Inv. Discount Amount";
                            NNC_TotalAmount += Amount;

                            SalesShipmentBuffer.DeleteAll;
                            PostedReceiptDate := 0D;
                            if Quantity <> 0 then
                                PostedReceiptDate := FindPostedShipmentDate;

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

                            // start kfw03.MS + KFW08.sm + kfw09.MS
                            if "Sales Cr.Memo Line".Type = "Sales Cr.Memo Line".Type::Bundle then begin
                                IsBundle := true;
                                BundleLevel := "Sales Cr.Memo Line".Indentation;
                            end;

                            if "Sales Cr.Memo Line".Type = "Sales Cr.Memo Line".Type::"End-Subtotal/Bundle" then begin // KFW08.sm
                                "Sales Cr.Memo Line".CalcFields(Subtotal);
                            end;

                            if ("Sales Cr.Memo Line".Type = "Sales Cr.Memo Line".Type::"End-Subtotal/Bundle") and
                               ("Sales Cr.Memo Line".Indentation = BundleLevel)
                            then begin
                                IsBundle := false;
                            end;

                            SalesCrMemoLine2 := "Sales Cr.Memo Line";
                            if IsBundle and ("Sales Cr.Memo Line".Type <> "Sales Cr.Memo Line".Type::"End-Subtotal/Bundle") then begin
                                CarryAmountBundle := CarryAmountBundle + SalesCrMemoLine2."Line Amount";
                                SalesCrMemoLine2."Unit Price" := 0;
                                SalesCrMemoLine2."Line Discount %" := 0;
                                SalesCrMemoLine2.Amount := 0;
                                SalesCrMemoLine2."VAT %" := 0;
                                SalesCrMemoLine2."Line Amount" := 0;
                            end;

                            // start kvs020.tmi
                            NoCrossRefSlash :=
                              GenLib.CalcNoCrossRefSlash(
                                '', "No.", "Cross-Reference No.", MaxStrLen(NoCrossRefSlash));
                            // stop kfw03.MS + KFW08.sm + kfw09.MS, kvs020.tmi

                            // start kfw020.tmi,kfw029.tmi
                            //LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.OBJECTID(FALSE),0);
                            LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), 0, "Sales Cr.Memo Line".Indentation - 1);
                            // stop kfw020.tmi,kfw029.tmi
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
                            CurrReport.CreateTotals(Amount, "Amount Including VAT", "Inv. Discount Amount");
                        end;
                    }
                    dataitem(TextFooter; "Integer")
                    {
                        DataItemLinkReference = "Sales Cr.Memo Header";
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
                            // stop kfw018.tmi
                            // start kfw020.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Cr.Memo Header"."No.", 0, 1));
                            // stop kfw020.tmi
                        end;
                    }
                    dataitem(VATSpec; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATSpec_VATBase; VATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_VATAmount; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_LineAmount; VATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_InvDiscBaseAmount; VATAmountLine."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_InvDiscAmount; VATAmountLine."Invoice Discount Amount")
                        {
                            AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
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

                            // start kfw02.ikr
                            if VATAmountLine.Count <= 1 then
                                CurrReport.Break;
                            // stop kfw02.ikr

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
                            AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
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
                            VATClause.TranslateDescription("Sales Cr.Memo Header"."Language Code");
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

                            VALVATBaseLCY := Round(VATAmountLine."VAT Base" / "Sales Cr.Memo Header"."Currency Factor");
                            VALVATAmountLCY := Round(VATAmountLine."VAT Amount" / "Sales Cr.Memo Header"."Currency Factor");
                        end;

                        trigger OnPreDataItem()
                        begin
                            if (not GLSetup."Print VAT specification in LCY") or
                               ("Sales Cr.Memo Header"."Currency Code" = '') or
                               (VATAmountLine.GetTotalVATAmount = 0)
                            then
                                CurrReport.Break;

                            SetRange(Number, 1, VATAmountLine.Count);
                            CurrReport.CreateTotals(VALVATBaseLCY, VALVATAmountLCY);

                            if GLSetup."LCY Code" = '' then
                                VATSpecLCY_HeaderCaption := Text008 + Text009
                            else
                                VATSpecLCY_HeaderCaption := Text008 + Format(GLSetup."LCY Code");

                            CurrExchRate.FindCurrency("Sales Cr.Memo Header"."Posting Date", "Sales Cr.Memo Header"."Currency Code", 1);
                            CalculatedExchRate := Round(1 / "Sales Cr.Memo Header"."Currency Factor" * CurrExchRate."Exchange Rate Amount", 0.000001);
                            VALExchRate := StrSubstNo(Text010, CalculatedExchRate, CurrExchRate."Exchange Rate Amount");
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
                            // start kvs004.nu
                            if SalesSetup."Text Code for Sales Cr. Memo" <> '' then begin
                                SetRange(Number, 1, ReportUtils.FindExtTextBlocks(CurrReport.ObjectId(false), SalesSetup."Text Code for Sales Cr. Memo", WorkDate, "Sales Cr.Memo Header"."Language Code"));
                            end else begin
                                CurrReport.Break;
                            end;
                            // stop kvs004.nu
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then begin
                        CopyText := Text004;
                        OutputNo += 1;
                    end;

                    // start kfw04.MS, kfw08.MS
                    CarryAmount := 0;
                    CarryAmountBundle := 0;
                    // stop kfw04.MS, kfw08.MS

                    NNC_TotalLineAmount := 0;
                    NNC_TotalAmountInclVat := 0;
                    NNC_TotalInvDiscAmount := 0;
                    NNC_TotalAmount := 0;

                    // start kvs003.tmi
                    if not Job.Get("Sales Cr.Memo Header"."Job No.") then begin
                        Job.Init;
                    end;
                    // stop kvs003.tmi
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview then
                        SalesCrMemoCountPrinted.Run("Sales Cr.Memo Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                _KFWLoc_: Boolean;
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
                _KVSLoc_: Boolean;
                SalesCrMemoLineLoc: Record "Sales Cr.Memo Line";
                Cust: Record Customer;
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW024.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW024.tmi

                // Start TKFW031.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW031.MFS

                // start kfw.02.ikr + kfw013.tmi
                // CompanyInfo.GET;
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
                // stop kfw02.ikr + kfw013.tmi

                // start kfw015.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw015.tmi

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                if "Return Order No." = '' then
                    ReturnOrderNoCaption := ''
                else
                    ReturnOrderNoCaption := FieldCaption("Return Order No.");

                // start kfw02.ikr +  kfw14.dde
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

                // Assigned Userid logic
                // Start kfw14.dde
                //IF "Sales Cr.Memo Header"."Assigned User ID" = '' THEN BEGIN
                if "Sales Cr.Memo Header"."Assigned UserID" = '' then begin
                    // Stop kfw14.dde
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin
                    // Start kfw14.dde
                    //  IF AssignedUser.GET("Sales Cr.Memo Header"."Assigned User ID") THEN BEGIN
                    if AssignedUser.Get("Sales Cr.Memo Header"."Assigned UserID") then begin
                        // Stop kfw14.dde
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

                if "Sales Cr.Memo Header"."External Document No." <> '' then begin
                    ExtDocNoCaption := C_KFW005;
                end else begin
                    ExtDocNoCaption := '';
                end;
                // stop kfw02.ikr + kfw14.dde

                if "Your Reference" = '' then
                    YourReferenceCaption := ''
                else
                    YourReferenceCaption := FieldCaption("Your Reference");

                // start kfw028.tmi
                //IF "VAT Registration No." = '' THEN
                //  YourVATNoCaption := ''
                //ELSE
                // start kvs002.nu
                //YourVATNoCaption := CompanyInfo.GetRegistrationNumberLbl;
                //YourVATNoCaption := YourVATNoCaptionLbl;
                // stop kvs002.nu
                // stop kfw028.tmi
                // start kfw017.tmi
                //YourVATNoCaption := FIELDCAPTION("VAT Registration No.");
                // start kfw028.tmi
                //YourVATNoCaption := VATRegNoCaptionLbl;
                // stop kfw017.tmi,kfw028.tmi

                // DAKO++
                SalesSetup.Get;
                case SalesSetup."Print VAT Registration No." of
                    SalesSetup."Print VAT Registration No."::Customer:
                        begin
                            Cust.Get("Sales Cr.Memo Header"."Bill-to Customer No.");
                            YourVATNo := Cust."VAT Registration No.";
                            YourVATNoCaption := txtYourVATRegNo;
                            OurVATNo := '';
                            OurVATNoCaption := '';
                        end;
                    SalesSetup."Print VAT Registration No."::Company:
                        begin
                            //CompanyInfo.GET;
                            OurVATNoCaption := txtOurVATRegNo;
                            OurVATNo := GetOurVATNo;
                            YourVATNo := '';
                            YourVATNoCaption := '';
                        end;
                    SalesSetup."Print VAT Registration No."::None:
                        begin
                            YourVATNo := '';
                            YourVATNoCaption := '';
                            OurVATNo := '';
                            OurVATNoCaption := '';
                        end;
                    SalesSetup."Print VAT Registration No."::Both:
                        begin
                            Cust.Get("Sales Cr.Memo Header"."Bill-to Customer No.");
                            YourVATNo := Cust."VAT Registration No.";
                            YourVATNoCaption := txtYourVATRegNo;
                            OurVATNoCaption := txtOurVATRegNo;
                            OurVATNo := GetOurVATNo;
                        end;
                end;  //CASE
                // DAKO--

                if "Currency Code" = '' then begin
                    GLSetup.TestField("LCY Code");
                    TotalText := StrSubstNo(Text001, GLSetup."LCY Code");
                    TotalInclVATText := StrSubstNo(Text002, GLSetup."LCY Code");
                    TotalExclVATText := StrSubstNo(Text007, GLSetup."LCY Code");
                end else begin
                    TotalText := StrSubstNo(Text001, "Currency Code");
                    TotalInclVATText := StrSubstNo(Text002, "Currency Code");
                    TotalExclVATText := StrSubstNo(Text007, "Currency Code");
                end;
                FormatAddr.SalesCrMemoBillTo(CustAddr, "Sales Cr.Memo Header");
                if "Applies-to Doc. No." = '' then
                    AppliedToText := ''
                else
                    AppliedToText := StrSubstNo(Text003, "Applies-to Doc. Type", "Applies-to Doc. No.");

                // START KVS007.stw
                ShowShippingAddr := FormatAddr.SalesCrMemoShipTo(ShipToAddr, CustAddr, "Sales Cr.Memo Header");
                // STOP KVS007.stw
                // HIS.DAKO++
                ShowShippingAddr := false;
                // HIS.DAko--
                // start kfw02.ikr
                // ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                ShowCrMemoAddr := false;
                // stop kfw02.ikr

                // start kfw02.ikr
                FormatAddr.SalesCrMemoSellTo(CrMemoToAddr, "Sales Cr.Memo Header");
                for i := 1 to ArrayLen(CrMemoToAddr) do begin
                    if CrMemoToAddr[i] <> CustAddr[i] then
                        ShowCrMemoAddr := true;
                end;

                if ShowShippingAddr then begin
                    ShipmentAddressCaption := C_KFW002;
                end else begin
                    ShipmentAddressCaption := '';
                    Clear(ShipToAddr);
                end;

                if ShowCrMemoAddr then begin
                    InvoiceAddressCaption := C_KFW003;
                end else begin
                    InvoiceAddressCaption := '';
                    Clear(CrMemoToAddr);
                end;
                // stop kfw02.ikr

                if LogInteraction then
                    if not CurrReport.Preview then
                        if "Bill-to Contact No." <> '' then
                            SegManagement.LogDocument(
                              6, "No.", 0, 0, DATABASE::Contact, "Bill-to Contact No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '')
                        else
                            SegManagement.LogDocument(
                              6, "No.", 0, 0, DATABASE::Customer, "Sell-to Customer No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '');

                // HIS.DAKO++
                CheckCompanyLocationAddr;
                CheckCompanyLocationLanguage("Language Code");
                // HIS.DAKO--

                // START ECM001.stw
                StartArchiveDocumentToECM("Sales Cr.Memo Header");
                // STOP ECM001.stw

                // start kvs002.nu
                DiscountCaption := '';
                SalesCrMemoLineLoc.SetRange("Document No.", "No.");
                if SalesCrMemoLineLoc.FindSet then begin
                    repeat
                        if SalesCrMemoLineLoc."Line Discount %" <> 0 then begin
                            DiscountCaption := DiscountCaptionLbl;
                        end;
                    until SalesCrMemoLineLoc.Next = 0;
                end;
                // stop kvs002.nu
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
            LogInteraction := SegManagement.FindInteractTmplCode(6) <> '';
            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        GLSetup.Get;
        SalesSetup.Get;

        // start kfw02.ikr
        CompanyInfo.Get;
        // stop kfw02.ikr

        // start kfw015.tmi
        LogoPos := 0;
        // stop kfw015.tmi

        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    // start kfw013.tmi + kfw015.tmi
                    LogoPos := 1;
                    // stop kfw013.tmi, kfw015.tmi

                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    // start kfw013.tmi + kfw015.tmi
                    LogoPos := 2;
                    // stop kfw013.tmi, kfw015.tmi

                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    // start kfw013.tmi + kfw015.tmi
                    LogoPos := 3;
                    // stop kfw013.tmi, kfw015.tmi
                end;
        end;

        // start kfw015.tmi
        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // stop kfw015.tmi

        // start kvs004.nu
        CompanyInfo.CalcFields("Certificate Picture");
        // stop kvs004.nu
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
        Text003: Label '(Applies to %1 %2)';
        Text004: Label 'COPY';
        Text005: Label 'Credit Memo';
        Text006: Label 'Page %1';
        Text007: Label 'Total %1 Excl. VAT';
        GLSetup: Record "General Ledger Setup";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        VATAmountLine: Record "VAT Amount Line" temporary;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        Language: Record Language;
        SalesShipmentBuffer: Record "Sales Shipment Buffer" temporary;
        CurrExchRate: Record "Currency Exchange Rate";
        SalesSetup: Record "Sales & Receivables Setup";
        VATClause: Record "VAT Clause";
        SalesCrMemoCountPrinted: Codeunit "Sales Cr. Memo-Printed";
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        RespCenter: Record "Responsibility Center";
        CustAddr: array[10] of Text[50];
        ShipToAddr: array[10] of Text[50];
        CompanyAddrLeft: array[10] of Text[50];
        ReturnOrderNoCaption: Text[80];
        SalesPurchPersonNameCaption: Text[30];
        YourVATNoCaption: Text[80];
        txtOurVATRegNo: Label 'Our VAT Reg.-No.';
        txtYourVATRegNo: Label 'Your VAT Reg.-No.';
        YourVATNo: Text[30];
        OurVATNoCaption: Text[80];
        OurVATNo: Text[30];
        YourReferenceCaption: Text[80];
        AppliedToText: Text[40];
        TotalText: Text[50];
        TotalExclVATText: Text[50];
        TotalInclVATText: Text[50];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        ShowShippingAddr: Boolean;
        i: Integer;
        DimText: Text[120];
        OldDimText: Text[75];
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        LogInteraction: Boolean;
        FirstValueEntryNo: Integer;
        PostedReceiptDate: Date;
        NextEntryNo: Integer;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        Text008: Label 'VAT Amount Specification in ';
        Text009: Label 'Local Currency';
        Text010: Label 'Exchange rate: %1/%2';
        VATSpecLCY_HeaderCaption: Text[80];
        VALExchRate: Text[50];
        CalculatedExchRate: Decimal;
        Text011: Label 'Prepmt. Credit Memo';
        OutputNo: Integer;
        NNC_TotalLineAmount: Decimal;
        NNC_TotalAmountInclVat: Decimal;
        NNC_TotalInvDiscAmount: Decimal;
        NNC_TotalAmount: Decimal;
        [InDataSet]
        LogInteractionEnable: Boolean;
        _KFW_: Integer;
        AssignedUser: Record "User Setup";
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        ResponsibilityCenter: Record "Responsibility Center";
        SalesCrMemoLine2: Record "Sales Cr.Memo Line";
        ClerkNameCaption: Text[50];
        Clerk_Name: Text[50];
        SalesPurchPerson_PhoneNo: Text[30];
        SalesPurchPerson_Email: Text[80];
        CompanyAddrRight: array[10] of Text[50];
        ExtDocNoCaption: Text[30];
        ShipmentAddressCaption: Text[30];
        InvoiceAddressCaption: Text[30];
        CrMemoToAddr: array[10] of Text[50];
        NoCrossRefSlash: Text[60];
        SenderWindow: Text[80];
        PrintOnNotePaper: Boolean;
        IsBundle: Boolean;
        PrintTotalBundle: Boolean;
        ShowCrMemoAddr: Boolean;
        BundleLevel: Integer;
        C_KFW000: Label 'Clerk';
        C_KFW001: Label 'Your Order';
        C_KFW002: Label 'Shippingaddress';
        C_KFW003: Label 'Invoiceaddress';
        C_KFW004: Label '/';
        C_KFW005: Label 'Your Order';
        C_KFW006: Label 'Shipment';
        CarryAmount: Decimal;
        CarryAmountBundle: Decimal;
        GenLib: Codeunit "General Lib";
        PricesInclVATtxt: Text[30];
        C_AZ001: Label 'Advance Credit Memo';
        DocDateCaptionLbl: Label 'Date';
        CustVendNoCaptionLbl: Label 'Customer';
        HomePageCaptionLbl: Label 'Home Page';
        FaxNoCaptionLbl: Label 'Fax No.';
        EmailCaptionLbl: Label 'E-Mail';
        PhoneNoCaptionLbl: Label 'Phone No.';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        PositionCaptionLbl: Label 'Position';
        No_ExtNoCaptionLbl: Label 'No./External No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        UOMCaptionLbl: Label 'Unit of Measure';
        RetDateCaptionLbl: Label 'Po.Re.Date';
        UnitPriceCaptionLbl: Label 'Unit Price';
        DiscountCaptionLbl: Label 'Disc. %';
        VATPercentCaptionLbl: Label 'VAT %';
        AmountCaptionLbl: Label 'Amount';
        ContinuedCaptionLbl: Label 'Continued';
        InvDiscountAmountCaptionLbl: Label 'Inv. Discount Amount';
        SubTotalCaptionLbl: Label 'Subtotal';
        VATDiscountAmountCaptionLbl: Label 'Payment Discount on VAT';
        VATClausesCap: Label 'VAT Clause';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        VATAmountSpecificationCaptionLbl: Label 'VAT Amount Specification';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        LineAmountCaptionLbl: Label 'Line Amount';
        InvDiscountBaseAmountCaptionLbl: Label 'Inv. Disc. Base Amount';
        InvDiscountAmount2CaptionLbl: Label 'Invoice Discount Amount';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATAmountCaptionLbl: Label 'VAT Amount';
        TotalCaptionLbl: Label 'Total';
        LogoPos: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Cr.Memo No.';
        JobNoCaptionLbl: Label 'Job No.';
        DocCreditMemoCap: Label 'Sales - Credit Memo %1', Comment = 'Substitute can be COPY or blank';
        DocCreditMemoPrepmtCap: Label 'Sales - Prepmt. Credit Memo %1', Comment = 'Substitute can be COPY or blank';
        DocDECap: Label 'Sales - Corrective Invoice %1', Comment = 'Subsitute can be COPY or blank';
        DocDEPrepmtCap: Label 'Sales - Prepmt. Corrective Invoice %1', Comment = 'Substitute can be COPY or blank';
        DocTextTranslation: Record "Document Text Translation";
        _ECM_: Boolean;
        DocumentID: Text;
        DocDECredBookStd: Label 'Sales - Corrective Invoice %1';
        DocDECredBookCor: Label 'Sales - Corrective Invoice %1';
        YourVATNoCaptionLbl: Label 'Your VAT Reg.No.';
        _KVSV_: Boolean;
        DiscountCaption: Text[20];
        Job: Record Job;
        CompanyLocation: Record "Company Location";
        DocumentDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML;

    [Scope('Internal')]
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractTmplCode(6) <> '';
    end;

    local procedure FindPostedShipmentDate(): Date
    var
        ReturnReceiptHeader: Record "Return Receipt Header";
        SalesShipmentBuffer2: Record "Sales Shipment Buffer" temporary;
    begin
        NextEntryNo := 1;
        if "Sales Cr.Memo Line"."Return Receipt No." <> '' then
            if ReturnReceiptHeader.Get("Sales Cr.Memo Line"."Return Receipt No.") then
                exit(ReturnReceiptHeader."Posting Date");
        if "Sales Cr.Memo Header"."Return Order No." = '' then
            exit("Sales Cr.Memo Header"."Posting Date");

        case "Sales Cr.Memo Line".Type of
            "Sales Cr.Memo Line".Type::Item:
                GenerateBufferFromValueEntry("Sales Cr.Memo Line");
            "Sales Cr.Memo Line".Type::"G/L Account", "Sales Cr.Memo Line".Type::Resource,
          "Sales Cr.Memo Line".Type::"Charge (Item)", "Sales Cr.Memo Line".Type::"Fixed Asset":
                GenerateBufferFromShipment("Sales Cr.Memo Line");
            "Sales Cr.Memo Line".Type::" ":
                exit(0D);
        end;

        SalesShipmentBuffer.Reset;
        SalesShipmentBuffer.SetRange("Document No.", "Sales Cr.Memo Line"."Document No.");
        SalesShipmentBuffer.SetRange("Line No.", "Sales Cr.Memo Line"."Line No.");

        if SalesShipmentBuffer.Find('-') then begin
            SalesShipmentBuffer2 := SalesShipmentBuffer;
            if SalesShipmentBuffer.Next = 0 then begin
                SalesShipmentBuffer.Get(SalesShipmentBuffer2."Document No.", SalesShipmentBuffer2."Line No.", SalesShipmentBuffer2."Entry No."
                );
                SalesShipmentBuffer.Delete;
                exit(SalesShipmentBuffer2."Posting Date");
                ;
            end;
            SalesShipmentBuffer.CalcSums(Quantity);
            if SalesShipmentBuffer.Quantity <> "Sales Cr.Memo Line".Quantity then begin
                SalesShipmentBuffer.DeleteAll;
                exit("Sales Cr.Memo Header"."Posting Date");
            end;
        end else
            exit("Sales Cr.Memo Header"."Posting Date");
    end;

    local procedure GenerateBufferFromValueEntry(SalesCrMemoLine2: Record "Sales Cr.Memo Line")
    var
        ValueEntry: Record "Value Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
        TotalQuantity: Decimal;
        Quantity: Decimal;
    begin
        TotalQuantity := SalesCrMemoLine2."Quantity (Base)";
        ValueEntry.SetCurrentKey("Document No.");
        ValueEntry.SetRange("Document No.", SalesCrMemoLine2."Document No.");
        ValueEntry.SetRange("Posting Date", "Sales Cr.Memo Header"."Posting Date");
        ValueEntry.SetRange("Item Charge No.", '');
        ValueEntry.SetFilter("Entry No.", '%1..', FirstValueEntryNo);
        if ValueEntry.Find('-') then
            repeat
                if ItemLedgerEntry.Get(ValueEntry."Item Ledger Entry No.") then begin
                    if SalesCrMemoLine2."Qty. per Unit of Measure" <> 0 then
                        Quantity := ValueEntry."Invoiced Quantity" / SalesCrMemoLine2."Qty. per Unit of Measure"
                    else
                        Quantity := ValueEntry."Invoiced Quantity";
                    AddBufferEntry(
                      SalesCrMemoLine2,
                      -Quantity,
                      ItemLedgerEntry."Posting Date");
                    TotalQuantity := TotalQuantity - ValueEntry."Invoiced Quantity";
                end;
                FirstValueEntryNo := ValueEntry."Entry No." + 1;
            until (ValueEntry.Next = 0) or (TotalQuantity = 0);
    end;

    local procedure GenerateBufferFromShipment(SalesCrMemoLine: Record "Sales Cr.Memo Line")
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesCrMemoLine2: Record "Sales Cr.Memo Line";
        ReturnReceiptHeader: Record "Return Receipt Header";
        ReturnReceiptLine: Record "Return Receipt Line";
        TotalQuantity: Decimal;
        Quantity: Decimal;
    begin
        TotalQuantity := 0;
        SalesCrMemoHeader.SetCurrentKey("Return Order No.");
        SalesCrMemoHeader.SetFilter("No.", '..%1', "Sales Cr.Memo Header"."No.");
        SalesCrMemoHeader.SetRange("Return Order No.", "Sales Cr.Memo Header"."Return Order No.");
        if SalesCrMemoHeader.Find('-') then
            repeat
                SalesCrMemoLine2.SetRange("Document No.", SalesCrMemoHeader."No.");
                SalesCrMemoLine2.SetRange("Line No.", SalesCrMemoLine."Line No.");
                SalesCrMemoLine2.SetRange(Type, SalesCrMemoLine.Type);
                SalesCrMemoLine2.SetRange("No.", SalesCrMemoLine."No.");
                SalesCrMemoLine2.SetRange("Unit of Measure Code", SalesCrMemoLine."Unit of Measure Code");
                if SalesCrMemoLine2.Find('-') then
                    repeat
                        TotalQuantity := TotalQuantity + SalesCrMemoLine2.Quantity;
                    until SalesCrMemoLine2.Next = 0;
            until SalesCrMemoHeader.Next = 0;

        ReturnReceiptLine.SetCurrentKey("Return Order No.", "Return Order Line No.");
        ReturnReceiptLine.SetRange("Return Order No.", "Sales Cr.Memo Header"."Return Order No.");
        ReturnReceiptLine.SetRange("Return Order Line No.", SalesCrMemoLine."Line No.");
        ReturnReceiptLine.SetRange("Line No.", SalesCrMemoLine."Line No.");
        ReturnReceiptLine.SetRange(Type, SalesCrMemoLine.Type);
        ReturnReceiptLine.SetRange("No.", SalesCrMemoLine."No.");
        ReturnReceiptLine.SetRange("Unit of Measure Code", SalesCrMemoLine."Unit of Measure Code");
        ReturnReceiptLine.SetFilter(Quantity, '<>%1', 0);

        if ReturnReceiptLine.Find('-') then
            repeat
                if "Sales Cr.Memo Header"."Get Return Receipt Used" then
                    CorrectShipment(ReturnReceiptLine);
                if Abs(ReturnReceiptLine.Quantity) <= Abs(TotalQuantity - SalesCrMemoLine.Quantity) then
                    TotalQuantity := TotalQuantity - ReturnReceiptLine.Quantity
                else begin
                    if Abs(ReturnReceiptLine.Quantity) > Abs(TotalQuantity) then
                        ReturnReceiptLine.Quantity := TotalQuantity;
                    Quantity :=
                      ReturnReceiptLine.Quantity - (TotalQuantity - SalesCrMemoLine.Quantity);

                    SalesCrMemoLine.Quantity := SalesCrMemoLine.Quantity - Quantity;
                    TotalQuantity := TotalQuantity - ReturnReceiptLine.Quantity;

                    if ReturnReceiptHeader.Get(ReturnReceiptLine."Document No.") then begin
                        AddBufferEntry(
                          SalesCrMemoLine,
                          -Quantity,
                          ReturnReceiptHeader."Posting Date");
                    end;
                end;
            until (ReturnReceiptLine.Next = 0) or (TotalQuantity = 0);
    end;

    local procedure CorrectShipment(var ReturnReceiptLine: Record "Return Receipt Line")
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        SalesCrMemoLine.SetCurrentKey("Return Receipt No.", "Return Receipt Line No.");
        SalesCrMemoLine.SetRange("Return Receipt No.", ReturnReceiptLine."Document No.");
        SalesCrMemoLine.SetRange("Return Receipt Line No.", ReturnReceiptLine."Line No.");
        if SalesCrMemoLine.Find('-') then
            repeat
                ReturnReceiptLine.Quantity := ReturnReceiptLine.Quantity - SalesCrMemoLine.Quantity;
            until SalesCrMemoLine.Next = 0;
    end;

    local procedure AddBufferEntry(SalesCrMemoLine: Record "Sales Cr.Memo Line"; QtyOnShipment: Decimal; PostingDate: Date)
    begin
        SalesShipmentBuffer.SetRange("Document No.", SalesCrMemoLine."Document No.");
        SalesShipmentBuffer.SetRange("Line No.", SalesCrMemoLine."Line No.");
        SalesShipmentBuffer.SetRange("Posting Date", PostingDate);
        if SalesShipmentBuffer.Find('-') then begin
            SalesShipmentBuffer.Quantity := SalesShipmentBuffer.Quantity - QtyOnShipment;
            SalesShipmentBuffer.Modify;
            exit;
        end;

        with SalesShipmentBuffer do begin
            Init;
            "Document No." := SalesCrMemoLine."Document No.";
            "Line No." := SalesCrMemoLine."Line No.";
            "Entry No." := NextEntryNo;
            Type := SalesCrMemoLine.Type;
            "No." := SalesCrMemoLine."No.";
            Quantity := -QtyOnShipment;
            "Posting Date" := PostingDate;
            Insert;
            NextEntryNo := NextEntryNo + 1;
        end;
    end;

    local procedure DocCaption(): Text[250]
    var
        Caption: Text;
        Job: Record Job;
    begin
        //start kfw023.mr
        if CompanyInfo."Country/Region Code" = 'DE' then begin
            if "Sales Cr.Memo Header"."Prepayment Credit Memo" then
                Caption := DocDEPrepmtCap
            else
                if "Sales Cr.Memo Header".Advance then
                    Caption := C_AZ001
                else
                    if "Sales Cr.Memo Header".Correction then
                        Caption := DocDECap
                    // HIS284.DAKO++
                    else
                        Caption := DocCreditMemoCap;
            if Job.Get("Sales Cr.Memo Header"."Job No.") then
                if Job."Credit Booking" then begin
                    Caption := DocDECredBookStd;
                    if "Sales Cr.Memo Header".Correction then
                        Caption := DocDECredBookCor;
                end;
            // HIS284.DAKO--
        end else begin
            if "Sales Cr.Memo Header"."Prepayment Credit Memo" then
                Caption := DocCreditMemoPrepmtCap
            else
                if "Sales Cr.Memo Header".Advance then
                    Caption := C_AZ001
                else
                    Caption := DocCreditMemoCap;
        end;
        exit(StrSubstNo(Caption, CopyText));

        /*
        
        IF "Sales Cr.Memo Header"."Prepayment Credit Memo" THEN
          EXIT(Text011);
        //start AZ01.mr
        IF "Sales Cr.Memo Header".Advance THEN
          EXIT(C_AZ001);
        //stop AZ01.mr
        EXIT(Text005);
        */
        ;
        //stop kfw023.mr

    end;

    [Scope('Internal')]
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
    end;

    local procedure ForceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;

    local procedure GetLineType(LineRecPar: Record "Sales Cr.Memo Line") LineTypeRet: Integer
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

    local procedure StartArchiveDocumentToECM(var SalesCrMemoHeaderVar: Record "Sales Cr.Memo Header")
    var
        Bridge: Codeunit ECMBridge;
        ECMManagement: Codeunit "ECM Management";
    begin
        // START ECM001.stw
        if not CurrReport.Preview and
          ECMManagement.ECMIsLicensed and
          not GuiAllowed
        then begin
            DocumentID := Bridge.SetIndexFields(SalesCrMemoHeaderVar.TableName, SalesCrMemoHeaderVar.GetPosition(false), false, false, 0, '');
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

    local procedure GetOurVATNo() pVATNo: Text[30]
    var
        CompLoc: Record "Company Location";
        lUserSetup: Record "User Setup";
    begin
        if lUserSetup.Get(UserId) then
            if lUserSetup."Company Location Code" <> '' then
                CompanyLocation.SetRange(Code, lUserSetup."Company Location Code");
        if "Sales Cr.Memo Header"."Company Location Code" <> '' then
            CompanyLocation.SetRange(Code, "Sales Cr.Memo Header"."Company Location Code");
        if CompanyLocation.GetFilter(Code) <> '' then
            if CompanyLocation.FindFirst then
                pVATNo := CompanyLocation."VAT Registration No.";
        if pVATNo = '' then begin
            //CompanyInfo.GET;
            pVATNo := CompanyInfo."VAT Registration No.";
        end;
        exit(pVATNo);
    end;
}

