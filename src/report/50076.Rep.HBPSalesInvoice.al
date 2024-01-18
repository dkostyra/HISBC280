report 50076 "HISHBP - Sales Invoice"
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
    // 13  2012-03-26  NU   01-06.11     Print empty lines in HeaderText and FooterText
    // 14  2012-07-09  MBA  01-20        implement ELO Print
    // 15  2012-09-18  TMI  00-31.02     Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    // 16  2012-10-02  DDE  01-21        use KFW field 5048888 "Assigned UserID" instead Standard field 9000 "Assigned User ID"
    // 17  2013-06-05  TMI  KT131        Performance improved by new date item for static elements (Logo)
    // 18  2013-07-23  TMI  KT557        Redesign MainTable and Dataitems used
    //                                   - Using unique naming of fields in Dataset
    //                                   - Correct visibility on Description2 lines, when indent string is added
    //                                   - Corrected ouput order of Description 1 and 2
    //                                   - Corrected Visibility of empty lines
    //                                   - Ensure Description2 is shown for all linetypes, if filled
    // 19  2013-08-05  TMI  KT557        Sync Trade Code cleanup
    // 20  2013-09-18  TMI  305          Integrate dynamic line format feature
    //                                   Add possibility to force page break during printing MainTable
    //                                   Summarize sections required for MainTable
    // 21  2013-09-20  TMI               Fix issue with visibility of DocHeader/Footer lines, if first line is empty
    // 22  2013-12-10  TMI  360          Change printing of document text
    // 23  2014-02-25  TMI  413          Fix issues with sum lines in MainTable
    // 24  2014-07-01  TMI  428          Report optimization
    //                                   - layout improved
    //                                   - unique field names in dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    // 25  2014-08-08  TMI               Fix issue with usign wrong dest. address
    // 26  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 27  2015-03-02  MR   682          ECM-Bridge
    // 28  2015-07-03  DDE  808          ECM-Bridge Layout Customizations
    // 029 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 030 2015-11-03  TMI  765          Cleanup/Sync 2015
    // 031 2016-02-02  TMI  1075         Fix bundle print, remove unused items, sync Invoice with CrMemo
    // 032 2016-02-04  NU   1072         Correct print of NNC_TotalExclVAT to NNC_TotalExclVAT2
    // 033 2016-02-22  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 034 2016-04-05  MFS  1157         Check SingleInstance for PrintOnNotePaper
    // 035 2016-04-05  mr   1170         DocId only if NAS is printing
    // 036 2016-08-01  TMI  1226         Show VAT totals fixed (PriceIncVAT)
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
    // 01  16.02.12    mr                Use Standard Report for Advance-Invoices too, DocCaption enlarged
    // 02  15.01.15    mz                print SourceNO (=OrderNo) for Sourcetype = Sales
    // 
    // ---------------------------------------------------------------
    // KUMAvision AG
    // Modul : KUMAvision project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // CSE  Carsten Severin
    // DDE  Daniel Detzel
    // MR   Michael Romano
    // TMI  Thomas Milz
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2013-09-05  CSE               Changing Desing + print JobNo
    // 02  2014-08-08  mr   437          ELO FactBoxes deleted
    // 03  2014-10-23  tmi  591          Check Printing Options from SalesHeader
    // 04  2015-10-20  tmi  873          DocumentFooterText removed
    // 005 2016-05-30  dde  1225         do not call Report 5025988 Posted Invoice Ledger Entries if E-Mail
    // 006 2016-05-31  dde  1135         Print "Efficiency Period"
    // 007 2016-11-03  mr   1351         Print PostedInvLedgerEntries into ECM
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-03-27  LUDU    68           Code changed in: Sales Invoice Header - OnAfterGetRecord()
    //                                      Global Variable added: _KVS_, SalesPurchPerson_FaxNo
    //                                      Layout changed
    // 002 2018-10-17  TMI     170          Copy from R50001
    //                                      - add individual fields from job
    // 003 2019-01-15  nu      251          Insert SalesDocText and Certificate Picture
    // 004 2019-01-29  nu      251          Layoutadaption
    // 005 2019-02-13  nu      251          Insert SalesInvoiceInfoText
    // 006 2019-07-09  TMI     693          Add ReqPageParam for alternate DocCaption
    // 007 2020-06-09  stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS165  2020-12-16  DAKO    200042794    Print VAT Reg. No. optional from Sales Setup
    // 002 HIS179  2021-01-18  DAKO    200044068    Your VAT Reg. No Label changed
    // 003 HIS202  2021-02-08  DAKO    HIS202       Suppress Ship-to Address
    // 004 HIS     2021-05-17  DAKO                 Length SalesInvoicePaymInfoText 30->50
    // 005 HIS284  2021-06-16  DAKO    200051037    Credit Booking (DocCaption)
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HBPSalesInvoice.rdlc';

    Caption = 'Sales - Invoice';
    Permissions = TableData "Sales Shipment Buffer" = rimd;
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales Invoice';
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
                    column(AdvOrderNoCaption; AdvOrderNoCaption)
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
                    column(SalesInvoicePaymInfoText; SalesInvoicePaymInfoText)
                    {
                    }
                    column(Adv_ShowAdv; tPrintAdv)
                    {
                    }
                    column(Adv_Net_Total; Adv_Net_Total)
                    {
                    }
                    column(Adv_Gross_Total; Adv_Gross_Total)
                    {
                    }
                }
                dataitem(AdvLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                    column(Adv_PostingDate; TempCustLedgEntry."Posting Date")
                    {
                    }
                    column(Adv_DocNo; TempCustLedgEntry."Document No.")
                    {
                    }
                    column(Adv_Amount; TempCustLedgEntry.Amount)
                    {
                    }
                    column(Adv_NetAmt; TempCustLedgEntry."Net Amount")
                    {
                    }
                    column(Adv_ClosingDate; TempCustLedgEntry."Closed at Date")
                    {
                    }
                    column(Adv_VATAmount; TempCustLedgEntry.Amount - TempCustLedgEntry."Net Amount")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then
                            TempCustLedgEntry.FindSet
                        else
                            TempCustLedgEntry.Next;
                        TempCustLedgEntry.CalcFields(Amount, "Net Amount");
                    end;

                    trigger OnPreDataItem()
                    begin
                        if tPrintAdv = '' then
                            CurrReport.Break;
                        SetRange(Number, 1, TempCustLedgEntry.Count);
                    end;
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
                            // start kfw020.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocHeaderLine);
                            // stop kfw020.tmi
                            // start kfw023.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Invoice Header"."No.", 0, 0));
                            // stop kfw023.tmi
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

                            // start kfw030.tmi
                            if not DimSetEntry1.FindSet then
                                CurrReport.Break;
                            DimText := '';
                            repeat
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                            until DimSetEntry1.Next = 0;
                            // stop kfw030.tmi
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

                                // start kfw020.tmi,kfw022.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Sales Invoice Line".Indentation - 1);
                                // stop kfw020.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Invoice Header"."No.", "Sales Invoice Line"."Line No.", 0));
                                // stop kfw022.tmi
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
                                // start kfw020.tmi
                                if ("Sales Invoice Line".Type = "Sales Invoice Line".Type::Bundle) or
                                   ("Sales Invoice Line".Type = "Sales Invoice Line".Type::Subtotal)
                                then begin
                                    "Sales Invoice Line".Subtotal := 0;
                                end;
                                // stop kfw020.tmi
                            end;

                            trigger OnPostDataItem()
                            begin
                                // start kfw020.tmi
                                if LineType = DocLineFormatRec."Line Type"::StandardLine then
                                    CarryAmount := CarryAmount + SalesInvLine2."Line Amount";
                                if ("Sales Invoice Line".Type = "Sales Invoice Line".Type::"End-Subtotal/Bundle")
                                then begin
                                    CarryAmount := CarryAmount + CarryAmountBundle;
                                    CarryAmountBundle := 0;
                                end;
                                // stop kfw020.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw020.tmi
                                if not "Sales Invoice Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // start kfw022.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, "Sales Invoice Line"."Font Style", "Sales Invoice Line".Indentation - 1);
                                // stop kfw020.tmi, kfw022.tmi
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

                                // start kfw020.tmi
                                if SalesShipmentBuffer.Count = 0 then
                                    CurrReport.Break;
                                // start kfw022.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::ShipmentLine, "Sales Invoice Line".Indentation - 1);
                                // stop kfw020.tmi,kfw022.tmi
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

                                // start kfw020.tmi,kfw022.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Sales Invoice Line".Indentation - 1);
                                // stop kfw020.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Invoice Header"."No.", "Sales Invoice Line"."Line No.", 1));
                                // stop kfw022.tmi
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
                        dataitem(AsmLoop; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(TempPostedAsmLineUOMCode; GetUnitOfMeasureDescr(TempPostedAsmLine."Unit of Measure Code"))
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(TempPostedAsmLineQuantity; TempPostedAsmLine.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(TempPostedAsmLineVariantCode; TempPostedAsmLine."Variant Code")
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(TempPostedAsmLineDescrip; TempPostedAsmLine.Description)
                            {
                            }
                            column(TempPostedAsmLineNo; TempPostedAsmLine."No.")
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then
                                    TempPostedAsmLine.FindSet
                                else
                                    TempPostedAsmLine.Next;
                            end;

                            trigger OnPreDataItem()
                            begin
                                Clear(TempPostedAsmLine);
                                if not DisplayAssemblyInfo then
                                    CurrReport.Break;
                                CollectAsmInformation;
                                Clear(TempPostedAsmLine);
                                SetRange(Number, 1, TempPostedAsmLine.Count);
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // start kfw021.tmi
                            LineType := GetLineType("Sales Invoice Line");
                            if "Sales Invoice Line"."Print Page Break" then
                                ForceNewPage;
                            // stop kfw021.tmi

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

                            if "Sales Invoice Line".Type = "Sales Invoice Line".Type::"End-Subtotal/Bundle" then begin // KFW08.sm
                                "Sales Invoice Line".CalcFields(Subtotal);
                            end;

                            if ("Sales Invoice Line".Type =
                               "Sales Invoice Line".Type::"End-Subtotal/Bundle") and ("Sales Invoice Line".Indentation = BundleLevel)
                            then begin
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

                            // start kvs022.tmi
                            NoCrossRefSlash :=
                              GenLib.CalcNoCrossRefSlash(
                                '', "No.", "Cross-Reference No.", MaxStrLen(NoCrossRefSlash));
                            // stop kfw02.sth, kfw03.MS + KFW08.sm + kfw09.MS + KFW10.CMU,kvs022.tmi

                            // start kfw020.tmi,kfw22.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), 0, "Sales Invoice Line".Indentation - 1);
                            // stop kfw020.tmi,kfw22.tmi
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
                            // start kfw021.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            // stop kfw021.tmi
                            // start kfw022.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Invoice Header"."No.", 0, 1));
                            // stop kfw022.tmi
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
                               (VATAmountLine.GetTotalVATAmount = 0)
                            then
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
                                    CurrReport.Break;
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
                            // start kvs003.nu
                            if SalesSetup."Text Code for Sales Invoice" <> '' then begin
                                SetRange(Number, 1, ReportUtils.FindExtTextBlocks(CurrReport.ObjectId(false), SalesSetup."Text Code for Sales Invoice", WorkDate, "Sales Invoice Header"."Language Code"));
                            end else begin
                                CurrReport.Break;
                            end;
                            // stop kvs003.nu
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    _PSALoc_: Boolean;
                    ECMBridgeSetupLoc: Record "ECMBridge Setup";
                    PostInvLedLoc: Record "Posted Invoice Ledger Entry";
                    DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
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

                    // Start PSA005.dde
                    if not DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                        // Stop PSA005.dde
                        // start psa007.mr
                        // START ECM001.stw
                        SetPrintAttachment("Sales Invoice Header");
                        // STOP ECM001.stw
                        // start psa003.tmi
                        //IF "Sales Invoice Header"."Print Attachement" AND GUIALLOWED THEN BEGIN
                        if "Sales Invoice Header"."Print Attachement" then begin
                            // stop psa007.mr
                            Clear(PostedInvLedgerEntries);
                            PostedInvLedgerEntries.UseRequestPage(CurrReport.Preview);
                            SalesInvHeader.SetRange("No.", "Sales Invoice Header"."No.");
                            PostedInvLedgerEntries.SetTableView(SalesInvHeader);
                            PostedInvLedgerEntries.Run;
                            "Sales Invoice Header"."Print Attachement" := not CurrReport.Preview;
                        end;
                        // stop psa003.tmi
                        // Start PSA005.dde
                    end;
                    // Stop PSA005.dde

                    // start kvs002.tmi
                    if not Job.Get("Sales Invoice Header"."Job No.") then begin
                        Job.Init;
                    end;
                    // stop kvs002.tmi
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
                _KFWLoc_: Boolean;
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
                _PSALoc_: Boolean;
                DocTextTranslationLoc: Record "Document Text Translation";
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW026.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW026.tmi

                // Start TKFW034.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW034.MFS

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
                // stop kfw02.sth + kfw015.tmi

                // start kfw017.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw017.tmi

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                // start kfw02.sth + kfw16.dde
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

                // start az02.mz
                if Advance and
                   ("Adv. Source Type" = "Adv. Source Type"::Sales) and
                   ("Adv. Source No." <> '')
                then begin
                    AdvOrderNoCaption := AdvOrderNoCaptionLbl;
                    AdvOrderNo := "Adv. Source No.";
                end else begin
                    AdvOrderNoCaption := '';
                    AdvOrderNo := '';
                end;
                // stop az02.mz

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

                // Start KVS001.LUDU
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

                // Start KVS001.LUDU
                if SalesPurchPerson_FaxNo = '' then begin
                    SalesPurchPerson_FaxNo := CompanyInfo."Fax No.";
                end;
                // Stop KVS001.LUDU

                if "Sales Invoice Header"."External Document No." <> '' then begin
                    ExtDocNoCaption := C_KFW005;
                end else begin
                    ExtDocNoCaption := '';
                end;
                // stop kfw02.ikr + kfw16.dde

                if "Your Reference" = '' then
                    YourReferenceCaption := ''
                else
                    YourReferenceCaption := FieldCaption("Your Reference");

                // start kfw030.tmi
                //IF "VAT Registration No." = '' THEN
                //  YourVATNoCaption := ''
                //ELSE
                // DAKO++
                SalesSetup.Get;
                case SalesSetup."Print VAT Registration No." of
                    SalesSetup."Print VAT Registration No."::Customer:
                        // HIS179.DAKO++
                        //YourVATNoCaption := CompanyInfo.GetRegistrationNumberLbl;
                        YourVATNoCaption := txtYourVATRegNo;
                    // HIS179.DAKO--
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
                //DAKO--
                // stop kfw030.tmi
                // start kfw017.tmi
                //YourVATNoCaption := FIELDCAPTION("VAT Registration No.");
                // start kfw030.tmi
                //YourVATNoCaption := VATRegNoCaptionLbl;
                // stop kfw017.tmi,kfw030.tmi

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

                FormatAddr.SalesInvShipTo(ShipToAddr, CustAddr, "Sales Invoice Header");

                // start kfw02.sth
                // Show Adress only when its different from the main Address
                // ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                ShowShippingAddr := false;
                ShowInvoiceAddr := false;
                // stop kfw02.sth

                for i := 1 to ArrayLen(ShipToAddr) do
                    if ShipToAddr[i] <> CustAddr[i] then
                        ShowShippingAddr := true;

                if "Ship-to Address" = '' then
                    ShowShippingAddr := false;

                GetLineFeeNoteOnReportHist("No.");

                // start kfw02.sth
                FormatAddr.SalesInvSellTo(InvoiceToAddr, "Sales Invoice Header");
                for i := 1 to ArrayLen(InvoiceToAddr) do begin
                    if InvoiceToAddr[i] <> CustAddr[i] then
                        ShowInvoiceAddr := true;
                end;

                if ShowShippingAddr then begin
                    ShipmentAddressCaption := C_KFW002;
                end else begin
                    ShipmentAddressCaption := '';
                    Clear(ShipToAddr);
                end;

                if ShowInvoiceAddr then begin
                    InvoiceAddressCaption := C_KFW003;
                end else begin
                    InvoiceAddressCaption := '';
                    Clear(InvoiceToAddr);
                end;
                // stop kfw02.sth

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
                    PaymDiscountText :=
                      StrSubstNo(
                      C_KFW007,
                      Format("Sales Invoice Header"."Pmt. Discount Date"), Format(PaymentTerms."Discount %"));
                end;
                DueText := StrSubstNo(C_KFW008, "Sales Invoice Header"."Due Date");
                // stop kfw02.sth + stop KFW10.CMU

                // HIS.DAKO++
                CheckCompanyLocationAddr;
                CheckCompanyLocationLanguage("Language Code");
                // HIS.DAKO--

                // START ECM001.stw
                StartArchiveDocumentToECM("Sales Invoice Header");
                // STOP ECM001.stw

                // Start PSA006.dde
                EfficiencyDateText := DocTextTranslationLoc.GetEfficiencyDateText("Language Code");
                // Stop PSA006.dde

                // start kvs005.nu
                if SalesSetup."Print Paym. Info on Sales Inv." then begin
                    SalesInvoicePaymInfoText := SalesInvoicePaymInfoTextLbl;
                end else begin
                    SalesInvoicePaymInfoText := '';
                end;
                // stop kvs005.nu

                // HIS.DAKO++
                Adv_Gross_Total := 0;
                Adv_Net_Total := 0;
                tPrintAdv := '';
                if "Sales Invoice Header"."Advance Document Type" = "Sales Invoice Header"."Advance Document Type"::AdvInvoice then begin
                    bAdvAvailable := true;
                    if not CollectAdvCustLedgerEntries then
                        bAdvAvailable := false;
                    if bShowAdv then
                        if bAdvAvailable then
                            tPrintAdv := txtAdv;
                end;
                // HIS.DAKO--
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
                    field(ShowAssemblyComponents; DisplayAssemblyInfo)
                    {
                        Caption = 'Show Assembly Components';
                    }
                    field(DisplayAdditionalFeeNote; DisplayAdditionalFeeNote)
                    {
                        Caption = 'Show Additional Fee Note';
                    }
                    field(ShowAdvance; bShowAdv)
                    {
                        Caption = 'Show Advance Entries';
                    }
                    field(AlternateDocCaption; AlternateDocCaption)
                    {
                        Caption = 'Alternate Doc. Caption';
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
            // HIS.DAKO++
            bShowAdv := true;
            // HIS.DAKO--
        end;

        trigger OnOpenPage()
        begin
            InitLogInteraction;
            LogInteractionEnable := LogInteraction;

            // start kvs006.tmi
            AlternateDocCaption := '';
            // stop kvs006.tmi
        end;
    }

    labels
    {
        VATCaption = 'VAT %';
        VATBaseCaptionPar = 'VAT Base';
        AmountCaptionPar = 'VAT Amount';
        VATIdentifierCaptionPar = 'VAT Identifier';
        TotalCaptionPar = 'Total';
        PaymentTermsCaption = 'Payment Terms';
        ShipmentMethodCaption = 'Shipment Method';
        DocumentDateCaption = 'Document Date';
        PSA_EfficiencyPeriodCaptionLbl = 'Efficiency Period';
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
                    // start kfw015.tmi + kfw017.tmi
                    LogoPos := 1;
                    // stop kfw015.tmi, kfw017.tmi
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    // start kfw015.tmi + kfw017.tmi
                    LogoPos := 2;
                    // stop kfw015.tmi, kfw017.tmi
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    // start kfw015.tmi + kfw017.tmi
                    LogoPos := 3;
                    // stop kfw015.tmi, kfw017.tmi
                end;
        end;

        // start kfw017.tmi
        if LogoPos > 0 then begin
            CompanyInfo.CalcFields(Picture);
        end;
        // stop kfw017.tmi

        // start kvs003.nu
        CompanyInfo.CalcFields("Certificate Picture");
        // stop kvs003.nu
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
        TempPostedAsmLine: Record "Posted Assembly Line" temporary;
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
        PaymentTermsCaptionLbl: Label 'Payment Terms';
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
        AdvOrderNoCaption: Text[30];
        AdvOrderNo: Code[20];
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
        SalesInvHeaderRef: RecordRef;
        C_AZ001: Label 'Advance Invoice';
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
        VATSpecLCY_VATIdentifierCaptionLbl: Label 'VAT Id.';
        LogoPos: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Invoice No.';
        JobNoCaptionLbl: Label 'Job No.';
        PostedInvLedgerEntries: Report "Posted Invoice Ledger Entries";
        SalesInvHeader: Record "Sales Invoice Header";
        AdvOrderNoCaptionLbl: Label 'Order No.';
        DocTextTranslation: Record "Document Text Translation";
        DocumentID: Text;
        Bridge: Codeunit ECMBridge;
        GeneralLib: Codeunit "General Lib";
        _PSA_: Boolean;
        EfficiencyDateText: Text;
        _KVS_: Integer;
        SalesPurchPerson_FaxNo: Text[30];
        Job: Record Job;
        SalesInvoicePaymInfoText: Text[50];
        SalesInvoicePaymInfoTextLbl: Label 'Please specify in case of payment';
        AlternateDocCaption: Text[50];
        txtOurVATRegNo: Label 'Our VAT Reg.-No.';
        txtYourVATRegNo: Label 'Your VAT Reg.-No.';
        txtDocCaptCrMemo: Label 'Credit Memo';
        CompanyLocation: Record "Company Location";
        TempCustLedgEntry: Record "Cust. Ledger Entry" temporary;
        bShowAdv: Boolean;
        bAdvAvailable: Boolean;
        tPrintAdv: Text[30];
        txtAdv: Label 'Advance Payments';
        Adv_Net_Total: Decimal;
        Adv_Gross_Total: Decimal;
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
            NextEntryNo := NextEntryNo + 1;
        end;
    end;

    local procedure DocCaption(): Text[250]
    var
        Job: Record Job;
    begin
        // start kvs006.tmi
        if AlternateDocCaption <> '' then begin
            exit(AlternateDocCaption);
        end;
        // stop kvs006.tmi

        if "Sales Invoice Header"."Prepayment Invoice" then
            exit(Text010);
        //start AZ001.mr
        if "Sales Invoice Header".Advance then
            exit(C_AZ001);
        //stop AZ001.mr
        // HIS284.DAKO++
        if Job.Get("Sales Invoice Header"."Job No.") then
            if Job."Credit Booking" then
                exit(txtDocCaptCrMemo);
        // HIS284.DAKO--
        exit(Text004);
    end;

    [Scope('Internal')]
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean; DisplayAsmInfo: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
        DisplayAssemblyInfo := DisplayAsmInfo;
    end;

    local procedure CollectAsmInformation()
    var
        ValueEntry: Record "Value Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PostedAsmHeader: Record "Posted Assembly Header";
        PostedAsmLine: Record "Posted Assembly Line";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        TempPostedAsmLine.DeleteAll;
        if "Sales Invoice Line".Type <> "Sales Invoice Line".Type::Item then
            exit;
        with ValueEntry do begin
            SetCurrentKey("Document No.");
            SetRange("Document No.", "Sales Invoice Line"."Document No.");
            SetRange("Document Type", "Document Type"::"Sales Invoice");
            SetRange("Document Line No.", "Sales Invoice Line"."Line No.");
            if not FindSet then
                exit;
        end;
        repeat
            if ItemLedgerEntry.Get(ValueEntry."Item Ledger Entry No.") then begin
                if ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" then begin
                    SalesShipmentLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.");
                    if SalesShipmentLine.AsmToShipmentExists(PostedAsmHeader) then begin
                        PostedAsmLine.SetRange("Document No.", PostedAsmHeader."No.");
                        if PostedAsmLine.FindSet then
                            repeat
                                TreatAsmLineBuffer(PostedAsmLine);
                            until PostedAsmLine.Next = 0;
                    end;
                end;
            end;
        until ValueEntry.Next = 0;
    end;

    local procedure TreatAsmLineBuffer(PostedAsmLine: Record "Posted Assembly Line")
    begin
        Clear(TempPostedAsmLine);
        TempPostedAsmLine.SetRange(Type, PostedAsmLine.Type);
        TempPostedAsmLine.SetRange("No.", PostedAsmLine."No.");
        TempPostedAsmLine.SetRange("Variant Code", PostedAsmLine."Variant Code");
        TempPostedAsmLine.SetRange(Description, PostedAsmLine.Description);
        TempPostedAsmLine.SetRange("Unit of Measure Code", PostedAsmLine."Unit of Measure Code");
        if TempPostedAsmLine.FindFirst then begin
            TempPostedAsmLine.Quantity += PostedAsmLine.Quantity;
            TempPostedAsmLine.Modify;
        end else begin
            Clear(TempPostedAsmLine);
            TempPostedAsmLine := PostedAsmLine;
            TempPostedAsmLine.Insert;
        end;
    end;

    local procedure GetUnitOfMeasureDescr(UOMCode: Code[10]): Text[10]
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        if not UnitOfMeasure.Get(UOMCode) then
            exit(UOMCode);
        exit(UnitOfMeasure.Description);
    end;

    local procedure BlanksForIndent(): Text[10]
    begin
        exit(PadStr('', 2, ' '));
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

    local procedure _KFWF_()
    begin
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

    local procedure CollectAdvCustLedgerEntries(): Boolean
    var
        Job: Record Job;
        CustLedgEntry: Record "Cust. Ledger Entry";
    begin
        // HIS.DAKO++
        TempCustLedgEntry.DeleteAll;
        Clear(TempCustLedgEntry);
        if Job.Get("Sales Invoice Header"."Job No.") then begin
            CustLedgEntry.Reset;
            CustLedgEntry.SetCurrentKey("Customer No.", "Advance Document Type", Advance, "Adv. Source Type", "Adv. Source No.",
            "Posting Date");
            CustLedgEntry.SetRange("Customer No.", "Sales Invoice Header"."Bill-to Customer No.");
            CustLedgEntry.SetRange(Advance, true);

            CustLedgEntry.SetRange("Adv. Source Type", CustLedgEntry."Adv. Source Type"::Job);
            CustLedgEntry.SetRange("Adv. Source No.", Job."No.");
            CustLedgEntry.SetFilter("Advance Document Type", '%1|%2', CustLedgEntry."Advance Document Type"::AdvInvoice, CustLedgEntry."Advance Document Type"::"AdvCredit Memo");
            CustLedgEntry.SetFilter("Posting Date", '..%1', "Sales Invoice Header"."Posting Date");

            if CustLedgEntry.Find('-') then
                repeat
                    CustLedgEntry.CalcFields(Amount, "Net Amount");
                    //IF CustLedgEntry."Document No." <> "Sales Invoice Header"."No." THEN BEGIN
                    TempCustLedgEntry := CustLedgEntry;
                    TempCustLedgEntry.Insert;
                    //END;
                    Adv_Gross_Total += CustLedgEntry.Amount;
                    Adv_Net_Total += CustLedgEntry."Net Amount";
                until (CustLedgEntry.Next = 0);
        end;
        exit(TempCustLedgEntry.Find('-'));
        // HIS.DAKO--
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
        if (not CurrReport.Preview) and
           ECMManagement.ECMIsLicensed and
           (not GuiAllowed)
        then begin
            DocumentID := Bridge.SetIndexFields(SalesInvoiceHeaderVar.TableName, SalesInvoiceHeaderVar.GetPosition(false), false, false, 0, '');
        end;
        // STOP ECM001.stw
    end;

    local procedure SetPrintAttachment(var SalesInvoiceHeaderVar: Record "Sales Invoice Header")
    var
        ECMBridgeSetupLoc: Record "ECMBridge Setup";
        ECMManagement: Codeunit "ECM Management";
        PostedInvoiceLedgerEntryLoc: Record "Posted Invoice Ledger Entry";
        DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
    begin
        // START ECM001.stw
        if not GuiAllowed and
           ECMManagement.ECMIsLicensed
        then begin //print for ECM-Bridge
            ECMBridgeSetupLoc.Get;
            if not ECMBridgeSetupLoc."Archive Post. Ledg. Entries" then begin
                SalesInvoiceHeaderVar."Print Attachement" := false;
            end else begin
                PostedInvoiceLedgerEntryLoc.SetRange("Posted Sales Document Type", PostedInvoiceLedgerEntryLoc."Posted Sales Document Type"::Invoice);
                PostedInvoiceLedgerEntryLoc.SetRange("Post. Sales Document No.", SalesInvoiceHeaderVar."No.");
                if not PostedInvoiceLedgerEntryLoc.FindFirst then
                    SalesInvoiceHeaderVar."Print Attachement" := false;
            end;
        end;
        // STOP ECM001.stw
    end;
}

