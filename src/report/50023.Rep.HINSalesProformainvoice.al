report 50023 "HIN - Sales Pro forma invoice"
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
    // CMU  Christoph Maute
    // TMI  Thomas Milz
    // stw  Stephan Weidmann
    // WME  Walter Melchior
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-05-17  MKL  01-02        Extended "CustAddr", "CompanyAddr", "ShipToAddr"  dimensions from 8 to 11
    //                                   Added three new address fields in adress section
    // 02  2008-07-31  IKR  01-12        Redesign Report, Extended "PrintOnNotePaper" in Option Requestfilter, Modified Header
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, Dimensionloop2: OnPredataitem
    // 04  2008-12-12  MS   01-12.KuQS05 calculate the CarryAmount and print it in section TransHeader and TransFooter
    // 05  2008-12-17  MS   01-06.01     checking the Subtotal-structure in the Sales Lines integrated in "Sales Header" OnAfterGetRecord
    //                                   checking the field "Position No." of the lines in "Sales Header" OnAfterGetRecord
    // 06  2009-01-05  MS   01-12.KuQS04 Bugfixing in design:
    //                                   - correction of printing first header or following headers
    // 07  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 08  2009-08-18  SM   01-12.KuQS10 Fix calculation of CarryAmount:
    //                 MS                - CopyLoop - OnAfterGetRecord
    //                                   - RoundLoop - OnAfterGetRecord
    //                                   - GLAccitemRessFACharge - OnAfterGetRecord,OnPostDataItem
    //                                   - SubtotalEnd-Subtl/BundBund - OnAfterGetRecord,OnPostDataItem
    // 09  2009-08-21  MS   01-12.KuQS11 call the Check of Subtotal-structure with an additional parameter:
    //                                   - Sales Header - OnAfterGetRecord
    // 10  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Roundloop - OnAfterGetrecord)
    // 
    // 11  2010-08-16  MS   01-12.02     The report has been new created on the base of report 204 (order Confirmation).
    //                                   The report contains all changes of report 204 until point KFW10.
    //                                   Additional changes:
    //                                   - print InvoiceAdrr in the top, print CustAddr in the button of the report
    //                                   - Print TextLines filtered by "Posted Invoice Print"(not by "Order Print") (4x)
    //                                   - Calculate new globals InvoiceNo, OrderNo, OrderNoCaption
    //                                     (see new function CalculateInvoiceNo. this function contains COMMIT!)
    // 12  2011-07-15  MS   01-06.08     run calculation of Position No. in Sales Lines at first before starting to print
    //                                   Note: this call contains finish with a COMMIT !
    //                                   - "Sale Header" - OnAfterGetrecord
    // 13  2011-12-15  CMU  01-18.18     created RDLC Layout and added fields in CC Layout
    // 14  2012-03-26  NU   01-06.11     Print empty lines in HeaderText and FooterText
    // 15  2012-09-18  TMI  PA0038758    Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    // 16  2013-06-24  TMI  KT131        Performance improved by new date item for static elements (Logo)
    // 17  2013-07-15  TMI  KT131        Correct Printing of LineText/Order/Empty Lines...
    // 18  2013-07-23  TMI  KT557        Redesign MainTable and Dataitems used
    //                                   - Using unique naming of fields in Dataset
    //                                   - Correct visibility on Description2 lines, when indent string is added
    //                                   - Corrected ouput order of Description 1 and 2
    //                                   - Corrected Visibility of empty lines
    //                                   - Ensure Description2 is shown for all linetypes, if filled
    // 19  2013-08-06  TMI  KT557        Sync Trade Code cleanup
    //                                   - Sync and remove unused labels as in PSA
    // 20  2013-09-11  TMI               Integrate dynamic line format feature
    //                                   Add possibility to force page break during printing MainTable
    //                                   Summarize sections required for MainTable
    //                                   Cleanup unused fields
    // 21  2013-09-20  TMI               Fix issue with visibility of DocHeader/Footer lines, if first line is empty
    // 22  2013-12-10  TMI  360          Change printing of document text
    // 23  2014-02-25  TMI  413          Fix issues with sum lines in MainTable
    // 24  2014-07-02  TMI  428          Report optimization
    //                                   - layout improved
    //                                   - unique field names in dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    // 25  2014-07-22  TMI  516          - Correct calculation of SubTotal value
    // 26  2014-10-14  stw  588          Bugfix: Proforma Invoice Print for Orders Or Invoice
    // 27  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 028 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 029 2015-11-04  TMI  765          Cleanup 2015
    // 030 2016-02-04  NU   1072         Correct print of NNC_TotalExclVAT to NNC_TotalExclVAT2
    // 031 2016-02-22  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 032 2016-04-05  MFS  1157         Check SingleInstance for PrintOnNotePaper
    // 033 2016-08-01  TMI  1226         Show VAT totals fixed (PriceIncVAT)
    // 034 2016-02-10  wme  943          If sanction check is activated in setup, check that "Status" is "Released".
    //                                   Do not check "Status" on preview.
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // DDE  Daniel Detzel
    // MR   Michael Romano
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  24.05.12    mr                Filter enlarged Document Type=FILTER(Order|Invoice)
    // 02  09.09.13    mr                Proforma-Invoice for Orders (only Qty to Invoice)
    // 03  03.03.14    tmi  KT673        Merged VAT Clause Table from Std. Sales Invoice
    // 004 2015-08-25  stw  872          Deactivate remaining usage of "Assigned User ID" (Shifting to Assigned UserID)
    // 005 2016-05-31  dde  1135         Print "Efficiency Period"
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-10-18  TMI     170          Copy from R5048962
    //                                      - layout changes acc. to R50001
    //                                      - add individual fields from job
    // 002 2019-01-15  nu      251          Insert SalesDocText and Certificate Picture
    // 003 2019-01-29  nu      251          Layoutadaption
    // 004 2019-02-13  nu      251          Insert SalesInvoiceInfoText
    // 005 2019-12-02  tmi     710          Proforma Invoices
    // 006 2020-06-09  stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS165  2020-12-17  DAKO    200042794    VAT Reg. No. optional
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HINSalesProformainvoice.rdlc';

    Caption = 'Sales - Pro forma invoice';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            DataItemTableView = SORTING("Document Type", "No.") WHERE("Document Type" = FILTER(Order | Invoice));
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Sales Document';
            column(DocType; "Document Type")
            {
            }
            column(DocHeader_No; "No.")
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
                    column(DestAddrBlock; ReportUtils.GetAddrBlockFromArray(InvoiceToAddr))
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
                    column(DocDate; Format("Sales Header"."Document Date", 0, 4))
                    {
                    }
                    column(DocHeader_CustVendNo; "Sales Header"."Bill-to Customer No.")
                    {
                    }
                    column(DocHeader_ExtDocNo; "Sales Header"."External Document No.")
                    {
                    }
                    column(DocHeader_YourReference; "Sales Header"."Your Reference")
                    {
                    }
                    column(DocHeader_VATRegistrationNo; "Sales Header"."VAT Registration No.")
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
                    column(DocHeader_VAT_Base_Discount_; "Sales Header"."VAT Base Discount %")
                    {
                    }
                    column(PriceIncVat; "Sales Header"."Prices Including VAT")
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
                    column(InvDiscountBaseAmountCaption; InvDiscountBaseAmountCaptionLbl)
                    {
                    }
                    column(PaymentTerms_DescriptionCaption; PaymentTerms_DescriptionCaptionLbl)
                    {
                    }
                    column(PaymentTerms_Description; PaymentTerms.Description)
                    {
                    }
                    column(ShipmentMethod_DescriptionCaption; ShipmentMethod_DescriptionCaptionLbl)
                    {
                    }
                    column(ShipmentMethod_Description; ShipmentMethod.Description)
                    {
                    }
                    column(InvoiceNo; InvoiceNo)
                    {
                    }
                    column(OrderNoCaption; OrderNoCaption)
                    {
                    }
                    column(DocHeader_OrderNo; OrderNo)
                    {
                    }
                    column(JobNoCaption; JobNoCaptionLbl)
                    {
                    }
                    column(DocHeader_JobNo; "Sales Header"."Job No.")
                    {
                        OptionCaption = 'Project No.';
                    }
                    column(DocHeader_EfficiencyPeriod; "Sales Header"."Efficiency Period")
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
                }
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(PageLoop_Number; Number)
                    {
                    }
                    dataitem(TextHeader; "Integer")
                    {
                        DataItemLinkReference = "Sales Header";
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
                            // start kfw022.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Header"."No.", 0, 0));
                            // stop kfw022.tmi
                        end;
                    }
                    dataitem(HeaderDimension; "Integer")
                    {
                        DataItemLinkReference = "Sales Header";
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

                            // start kfw029.tmi
                            if not DimSetEntry1.FindSet then
                                CurrReport.Break;
                            DimText := '';
                            repeat
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                            until DimSetEntry1.Next = 0;
                            // stop kfw029.tmi
                        end;
                    }
                    dataitem("Sales Line"; "Sales Line")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Header";
                        DataItemTableView = SORTING("Document Type", "Document No.", "Line No.");

                        trigger OnPreDataItem()
                        begin
                            CurrReport.Break;
                        end;
                    }
                    dataitem(RoundLoop; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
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
                        column(DocLine_LineNo; "Sales Line"."Line No.")
                        {
                        }
                        column(CarryAmount; CarryAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(DocLine__Inv__Discount_Amount_; -SalesLine."Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(DocLine__Line_Amount_; SalesLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalText; TotalText)
                        {
                        }
                        column(DocLine__Line_Amount__SalesLine__Inv__Discount_Amount_; SalesLine."Line Amount" - SalesLine."Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine_VATAmountText; VATAmountLine.VATAmountText)
                        {
                        }
                        column(TotalExclVATText; TotalExclVATText)
                        {
                        }
                        column(TotalInclVATText; TotalInclVATText)
                        {
                        }
                        column(VATAmount; VATAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(DocLine__LineAmt_InvDiscAmt_VATAmount; SalesLine."Line Amount" - SalesLine."Inv. Discount Amount" + VATAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATDiscountAmount; -VATDiscountAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmountInclVAT; TotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATBaseAmount; VATBaseAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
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
                        column(LineType; LineType)
                        {
                        }
                        column(LineFormatString; LineFormatString)
                        {
                        }
                        column(NewPageTrigger; NewPageTrigger)
                        {
                        }
                        column(RoundLoop_Number; Number)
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
                                if not "Sales Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw020.tmi,kfw022.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Sales Line".Indentation - 1);
                                // stop kfw020.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Header"."No.", "Sales Line"."Line No.", 0));
                                // stop kfw022.tmi
                            end;
                        }
                        dataitem(Standard; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(DocLine_PosNo; "Sales Line"."Position No.")
                            {
                            }
                            column(DocLine_Description; "Sales Line".Description)
                            {
                            }
                            column(DocLine_Description2; "Sales Line"."Description 2")
                            {
                            }
                            column(DocLine_NoCrossRefSlash; NoCrossRefSlash)
                            {
                            }
                            column(DocLine_Quantity; "Sales Line".Quantity)
                            {
                            }
                            column(DocLine_UOM; "Sales Line"."Unit of Measure")
                            {
                            }
                            column(DocLine_UnitPrice; "Sales Line"."Unit Price")
                            {
                                AutoFormatExpression = "Sales Header"."Currency Code";
                                AutoFormatType = 2;
                            }
                            column(DocLine_LineDiscount; "Sales Line"."Line Discount %")
                            {
                            }
                            column(DocLine_LineAmount; "Sales Line"."Line Amount")
                            {
                                AutoFormatExpression = "Sales Header"."Currency Code";
                                AutoFormatType = 1;
                            }
                            column(DocLine_VAT; "Sales Line"."VAT %")
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(DocLine_SubTotal; SubTotalNew)
                            {
                                AutoFormatExpression = "Sales Header"."Currency Code";
                                AutoFormatType = 1;
                            }
                            column(DocLine_NullPosType; Format("Sales Line"."Null Position"))
                            {
                            }
                            column(DocLine_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // start kfw020.tmi
                                if ("Sales Line".Type = "Sales Line".Type::Bundle) or
                                  ("Sales Line".Type = "Sales Line".Type::Subtotal)
                                then begin
                                    "Sales Line".Subtotal := 0;
                                    // start kvs025.tmi
                                    SubTotalNew := 0;
                                    // stop kvs025.tmi
                                end;
                                // stop kfw020.tmi
                            end;

                            trigger OnPostDataItem()
                            begin
                                // start kfw020.tmi
                                if LineType = DocLineFormatRec."Line Type"::StandardLine then
                                    CarryAmount := CarryAmount + "Sales Line"."Line Amount";

                                if "Sales Line".Type = "Sales Line".Type::"End-Subtotal/Bundle" then begin
                                    CarryAmount := CarryAmount + CarryAmountBundle;
                                    CarryAmountBundle := 0;
                                end;
                                // stop kfw020.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw020.tmi
                                if not "Sales Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // start kfw022.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, "Sales Line"."Font Style", "Sales Line".Indentation - 1);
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
                                if not "Sales Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw020.tmi,kfw022.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Sales Line".Indentation - 1);
                                // stop kfw020.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Header"."No.", "Sales Line"."Line No.", 1));
                                // stop kfw022.tmi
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
                                if not "Sales Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // Start kfw15.dde
                                DimSetEntry2.SetRange("Dimension Set ID", "Sales Line"."Dimension Set ID");
                                // Stop kfw15.dde

                                // start kfw029.tmi
                                if not DimSetEntry2.FindSet then
                                    CurrReport.Break;
                                DimText := '';
                                repeat
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                until DimSetEntry2.Next = 0;
                                // stop kfw029.tmi
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                SalesLine.Find('-')
                            else
                                SalesLine.Next;
                            "Sales Line" := SalesLine;

                            // start kfw020.tmi,kfw022.tmi
                            LineType := ReportUtils.GetSalesLineType("Sales Line");
                            if "Sales Line"."Print Page Break" then
                                forceNewPage;
                            // stop kfw020.tmi,kfw022.tmi

                            // start kfw02.ikr + KFW08.sm
                            if "Sales Line".Type = "Sales Line".Type::Bundle then begin
                                IsBundle := true;
                                BundleLevel := "Sales Line".Indentation;
                            end;

                            // start kfw025.tmi
                            if ("Sales Line".Type = "Sales Line".Type::Bundle) or
                              ("Sales Line".Type = "Sales Line".Type::Subtotal)
                            then begin
                                if ("Sales Line".Indentation >= 0) and ("Sales Line".Indentation < ArrayLen(SubTotalOnLevel))
                                then begin
                                    SubTotalOnLevel["Sales Line".Indentation + 1] := 0;
                                end;
                            end;
                            // stop kfw025.tmi

                            if ("Sales Line".Type = "Sales Line".Type::"End-Subtotal/Bundle") then begin   // KFW08.sm
                                "Sales Line".CalcFields(Subtotal);
                                // start kfw025.tmi
                                if ("Sales Line".Indentation > 0) and ("Sales Line".Indentation < ArrayLen(SubTotalOnLevel))
                                then begin
                                    SubTotalOnLevel["Sales Line".Indentation] := SubTotalOnLevel["Sales Line".Indentation] + "Sales Line"."Line Amount";
                                    SubTotalNew := SubTotalOnLevel["Sales Line".Indentation + 1];
                                    SubTotalOnLevel["Sales Line".Indentation] := SubTotalOnLevel["Sales Line".Indentation] + SubTotalOnLevel["Sales Line".Indentation + 1];
                                end;
                                // stop kfw025.tmi
                            end;

                            if ("Sales Line".Type = "Sales Line".Type::"End-Subtotal/Bundle") and ("Sales Line".Indentation = BundleLevel) then begin
                                IsBundle := false;
                            end;

                            if IsBundle and ("Sales Line".Type <> "Sales Line".Type::"End-Subtotal/Bundle") then begin
                                CarryAmountBundle := CarryAmountBundle + "Sales Line"."Line Amount";
                                "Sales Line"."Unit Price" := 0;
                                "Sales Line"."Line Discount %" := 0;
                                "Sales Line".Amount := 0;
                                "Sales Line"."VAT %" := 0;
                                "Sales Line"."Line Amount" := 0;
                            end;
                            // stop kfw02.ikr + KFW08.sm

                            if not "Sales Header"."Prices Including VAT" and
                               (SalesLine."VAT Calculation Type" = SalesLine."VAT Calculation Type"::"Full VAT")
                            then
                                SalesLine."Line Amount" := 0;

                            if (SalesLine.Type = SalesLine.Type::"G/L Account") and (not ShowInternalInfo) then
                                "Sales Line"."No." := '';

                            NNC_SalesLineLineAmt += SalesLine."Line Amount";
                            NNC_SalesLineInvDiscAmt += SalesLine."Inv. Discount Amount";
                            NNC_TotalLCY := NNC_SalesLineLineAmt - NNC_SalesLineInvDiscAmt;
                            NNC_TotalExclVAT := NNC_TotalLCY;
                            NNC_VATAmt := VATAmount;
                            NNC_TotalInclVAT := NNC_TotalLCY - NNC_VATAmt;
                            NNC_PmtDiscOnVAT := -VATDiscountAmount;
                            NNC_TotalInclVAT2 := TotalAmountInclVAT;
                            NNC_VatAmt2 := VATAmount;
                            NNC_TotalExclVAT2 := VATBaseAmount;

                            // start kfw02.ikr, kfw10.MS,kfw022.tmi
                            NoCrossRefSlash :=
                              GenLib.CalcNoCrossRefSlash(
                                '', "Sales Line"."No.", "Sales Line"."Cross-Reference No.", MaxStrLen(NoCrossRefSlash));
                            // stop kfw02.ikr, kfw10.MS

                            // start kfw020.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), 0, "Sales Line".Indentation - 1);
                            // stop kfw020.tmi,kfw022.tmi

                            // start kfw025.tmi
                            if ("Sales Line".Indentation > 0) and ("Sales Line".Indentation < ArrayLen(SubTotalOnLevel))
                            then begin
                                SubTotalOnLevel["Sales Line".Indentation] := SubTotalOnLevel["Sales Line".Indentation] + "Sales Line"."Line Amount";
                            end;
                            // stop kfw025.tmi
                        end;

                        trigger OnPostDataItem()
                        begin
                            SalesLine.DeleteAll;
                        end;

                        trigger OnPreDataItem()
                        begin
                            MoreLines := SalesLine.Find('+');
                            while MoreLines and (SalesLine.Description = '') and (SalesLine."Description 2" = '') and
                                  (SalesLine."No." = '') and (SalesLine.Quantity = 0) and
                                  (SalesLine.Amount = 0)
                            do
                                MoreLines := SalesLine.Next(-1) <> 0;
                            if not MoreLines then
                                CurrReport.Break;
                            SalesLine.SetRange("Line No.", 0, SalesLine."Line No.");
                            SetRange(Number, 1, SalesLine.Count);
                            CurrReport.CreateTotals(SalesLine."Line Amount", SalesLine."Inv. Discount Amount");

                            // start kfw025.tmi
                            Clear(SubTotalOnLevel);
                            // stop kfw025.tmi
                        end;
                    }
                    dataitem(TextFooter; "Integer")
                    {
                        DataItemLinkReference = "Sales Header";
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
                            // start kfw020.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            // stop kfw020.tmi
                            // start kfw022.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Header"."No.", 0, 1));
                            // stop kfw022.tmi
                        end;
                    }
                    dataitem(VATSpec; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATSpec_VATBase; VATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_VATAmount; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_LineAmount; VATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_InvDiscBaseAmount; VATAmountLine."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_InvDiscAmount; VATAmountLine."Invoice Discount Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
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
                            if VATAmount = 0 then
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
                            AutoFormatExpression = "Sales Header"."Currency Code";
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
                            VATClause.TranslateDescription("Sales Header"."Language Code");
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

                            VALVATBaseLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                                               "Sales Header"."Posting Date", "Sales Header"."Currency Code",
                                               VATAmountLine."VAT Base", "Sales Header"."Currency Factor"));
                            VALVATAmountLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                                                 "Sales Header"."Posting Date", "Sales Header"."Currency Code",
                                                 VATAmountLine."VAT Amount", "Sales Header"."Currency Factor"));
                        end;

                        trigger OnPreDataItem()
                        begin
                            if (not GLSetup."Print VAT specification in LCY") or
                               ("Sales Header"."Currency Code" = '') or
                               (VATAmountLine.GetTotalVATAmount = 0) then
                                CurrReport.Break;

                            SetRange(Number, 1, VATAmountLine.Count);
                            CurrReport.CreateTotals(VALVATBaseLCY, VALVATAmountLCY);

                            if GLSetup."LCY Code" = '' then
                                VATSpecLCY_HeaderCaption := Text007 + Text008
                            else
                                VATSpecLCY_HeaderCaption := Text007 + Format(GLSetup."LCY Code");

                            CurrExchRate.FindCurrency("Sales Header"."Posting Date", "Sales Header"."Currency Code", 1);
                            VALExchRate := StrSubstNo(Text009, CurrExchRate."Relational Exch. Rate Amount", CurrExchRate."Exchange Rate Amount");
                        end;
                    }
                    dataitem(PrepmtLoop; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(PrepmtLineAmount; PrepmtLineAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtInvBuf_Description; PrepmtInvBuf.Description)
                        {
                        }
                        column(PrepmtInvBuf__G_L_Account_No__; PrepmtInvBuf."G/L Account No.")
                        {
                        }
                        column(Prepmt_TotalExclVATText; TotalExclVATText)
                        {
                        }
                        column(Prepmt_VATAmountText; PrepmtVATAmountLine.VATAmountText)
                        {
                        }
                        column(Prepmt_TotalInclVATText; TotalInclVATText)
                        {
                        }
                        column(PrepmtInvBuf_Amount; PrepmtInvBuf.Amount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATAmount; PrepmtVATAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtInvBuf_AmountPlusVATAmount; PrepmtInvBuf.Amount + PrepmtVATAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtTotalAmountInclVAT; PrepmtTotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATBaseAmount; PrepmtVATBaseAmount)
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(Prepmt_AmountCaption; Prepmt_AmountCaptionLbl)
                        {
                        }
                        column(PrepmtInvBuf_DescriptionCaption; PrepmtInvBuf_DescriptionCaptionLbl)
                        {
                        }
                        column(PrepmtInvBuf__G_L_Account_No__Caption; PrepmtInvBuf__G_L_Account_No__CaptionLbl)
                        {
                        }
                        column(Prepayment_SpecificationCaption; Prepayment_SpecificationCaptionLbl)
                        {
                        }
                        column(PrepmtLoop_Number; Number)
                        {
                        }
                        dataitem(PrepmtDimLoop; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1));
                            column(PrepmtDimLoop_DimText; DimText)
                            {
                            }
                            column(PrepmtDim_Caption; PrepmtDim_CaptionLbl)
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break;

                                // start kfw029.tmi
                                if not PrepmtDimSetEntry.FindSet then
                                    CurrReport.Break;
                                DimText := '';
                                repeat
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                    else
                                        DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                                until DimSetEntry1.Next = 0;
                                // stop kfw029.tmi
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not PrepmtInvBuf.Find('-') then
                                    CurrReport.Break;
                            end else
                                if PrepmtInvBuf.Next = 0 then
                                    CurrReport.Break;

                            if ShowInternalInfo then

                                // Start kfw15.dde
                                DimMgt.GetDimensionSet(PrepmtDimSetEntry, PrepmtInvBuf."Dimension Set ID");
                            // Stop kfw15.dde

                            if "Sales Header"."Prices Including VAT" then
                                PrepmtLineAmount := PrepmtInvBuf."Amount Incl. VAT"
                            else
                                PrepmtLineAmount := PrepmtInvBuf.Amount;
                        end;

                        trigger OnPreDataItem()
                        begin
                            CurrReport.CreateTotals(
                              PrepmtInvBuf.Amount, PrepmtInvBuf."Amount Incl. VAT",
                              PrepmtVATAmountLine."Line Amount", PrepmtVATAmountLine."VAT Base",
                              PrepmtVATAmountLine."VAT Amount",
                              PrepmtLineAmount);
                        end;
                    }
                    dataitem(PrepmtVATCounter; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(PrepmtVATSpec_VATAmount; PrepmtVATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATSpec_VATBase; PrepmtVATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATSpec_LineAmount; PrepmtVATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATSpec_VATPercent; PrepmtVATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(PrepmtVATSpec_VATIdentifier; PrepmtVATAmountLine."VAT Identifier")
                        {
                        }
                        column(PrepmtVATAmountSpecCaption; PrepmtVATAmountSpecCaptionLbl)
                        {
                        }
                        column(PrepmtVATIdentifierCaption; PrepmtVATIdentifierCaptionLbl)
                        {
                        }
                        column(PrepmtVATCounter_Number; Number)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            PrepmtVATAmountLine.GetLine(Number);
                        end;

                        trigger OnPreDataItem()
                        begin
                            SetRange(Number, 1, PrepmtVATAmountLine.Count);
                        end;
                    }
                    dataitem(PrepmtTotal; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(PrepmtPaymentTerms_Description; PrepmtPaymentTerms.Description)
                        {
                        }
                        column(PrepmtPaymentTerms_DescriptionCaption; PrepmtPaymentTerms_DescriptionCaptionLbl)
                        {
                        }
                        column(PrepmtTotal_Number; Number)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            if not PrepmtInvBuf.Find('-') then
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
                                SetRange(Number, 1, ReportUtils.FindExtTextBlocks(CurrReport.ObjectId(false), SalesSetup."Text Code for Sales Invoice", WorkDate, "Sales Header"."Language Code"));
                            end else begin
                                CurrReport.Break;
                            end;
                            // stop kvs002.nu
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    PrepmtSalesLine: Record "Sales Line" temporary;
                    SalesPost: Codeunit "Sales-Post";
                begin
                    Clear(SalesLine);
                    Clear(SalesPost);
                    SalesLine.DeleteAll;
                    VATAmountLine.DeleteAll;

                    // Start psa02.mr
                    //SalesPost.GetSalesLines("Sales Header",SalesLine,0);
                    //SalesLine.CalcVATAmountLines(0,"Sales Header",SalesLine,VATAmountLine);
                    //SalesLine.UpdateVATOnLines(0,"Sales Header",SalesLine,VATAmountLine);
                    QtyType := 0;
                    if "Sales Header"."Document Type" = "Sales Header"."Document Type"::Order then
                        QtyType := 1;
                    SalesPost.GetSalesLines("Sales Header", SalesLine, QtyType);
                    SalesLine.CalcVATAmountLines(QtyType, "Sales Header", SalesLine, VATAmountLine);
                    SalesLine.UpdateVATOnLines(QtyType, "Sales Header", SalesLine, VATAmountLine);
                    // stop psa02.mr

                    VATAmount := VATAmountLine.GetTotalVATAmount;
                    VATBaseAmount := VATAmountLine.GetTotalVATBase;
                    VATDiscountAmount :=
                      VATAmountLine.GetTotalVATDiscount("Sales Header"."Currency Code", "Sales Header"."Prices Including VAT");
                    TotalAmountInclVAT := VATAmountLine.GetTotalAmountInclVAT;

                    PrepmtInvBuf.DeleteAll;
                    SalesPostPrepmt.GetSalesLines("Sales Header", 0, PrepmtSalesLine);
                    SalesPostPrepmt.CalcVATAmountLines("Sales Header", PrepmtSalesLine, PrepmtVATAmountLine, 0);
                    SalesPostPrepmt.UpdateVATOnLines("Sales Header", PrepmtSalesLine, PrepmtVATAmountLine, 0);
                    SalesPostPrepmt.BuildInvLineBuffer2("Sales Header", PrepmtSalesLine, 0, PrepmtInvBuf);
                    PrepmtVATAmount := PrepmtVATAmountLine.GetTotalVATAmount;
                    PrepmtVATBaseAmount := PrepmtVATAmountLine.GetTotalVATBase;
                    PrepmtTotalAmountInclVAT := PrepmtVATAmountLine.GetTotalAmountInclVAT;

                    if Number > 1 then begin
                        CopyText := Text003;
                        OutputNo += 1;
                    end;
                    CurrReport.PageNo := 1;

                    // start kfw04.MS, kfw08.MS
                    CarryAmount := 0;
                    CarryAmountBundle := 0;
                    // stop kfw04.MS, kfw08.MS

                    // Start kfw015.tmi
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
                    // Stop kfw015.tmi

                    // start kvs001.tmi
                    if not Job.Get("Sales Header"."Job No.") then begin
                        Job.Init;
                    end;
                    // stop kvs001.tmi
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview then
                        SalesCountPrinted.Run("Sales Header");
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
                _PSALoc_: Boolean;
                DocTextTranslationLoc: Record "Document Text Translation";
                Cust: Record Customer;
            begin
                // Start TKFW032.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW032.MFS

                // start TKFW12.MS
                if SalesLib.RunCalcPosNoInSalesLines("Sales Header", false) then begin
                    if Status = Status::Open then begin
                        SalesLib.RunCalcPosNoInSalesLines("Sales Header", true);
                        Commit;
                    end;
                end;
                // stop TKFW12.MS

                // start kfw05.MS, kfw09.MS
                SalesLib.CheckTotalStructureInSalesLine(
                  "Sales Header",
                  true);        // TRUE: Also check field Totaling in the lines

                if SalesSetup."Check Pos.-No. In Sales Lines" <> SalesSetup."Check Pos.-No. In Sales Lines"::" " then begin
                    SalesLib.CheckPosNoNotEmptyInSalesLine("Sales Header");
                end;
                // stop kfw05.MS, kfw09.MS

                // start KFW11.MS
                calculateInvoiceNo(
                  "Sales Header",
                  InvoiceNo, OrderNo, OrderNoCaption);
                // stop KFW11.MS

                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW027.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW027.tmi

                // start kfw02.ikr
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
                // stop kfw02.ikr

                // start kfw029.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw029.tmi

                // start kfw02.ikr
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
                // START PSA004.stw
                if "Assigned User ID" = '' then begin
                    // STOP PSA004.stw
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin
                    // START PSA004.stw
                    // IF AssignedUser.GET("Sales Header"."Assigned User ID") THEN BEGIN
                    if AssignedUser.Get("Assigned User ID") then begin
                        // STOP PSA004.stw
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

                // start kvs001.tmi
                if SalesPurchPerson_FaxNo = '' then begin
                    SalesPurchPerson_FaxNo := CompanyInfo."Fax No.";
                end;
                // stop kvs001.tmi

                if "Sales Header"."External Document No." <> '' then begin
                    ExtDocNoCaption := C_KFW005;
                end else begin
                    ExtDocNoCaption := '';
                end;
                // stop kfw02.ikr

                if "Your Reference" = '' then
                    YourReferenceCaption := ''
                else
                    YourReferenceCaption := FieldCaption("Your Reference");

                //IF "VAT Registration No." = '' THEN
                //  YourVATNoCaption := ''
                //ELSE
                //  YourVATNoCaption := FIELDCAPTION("VAT Registration No.");

                /*
                // HIS165.DAKO++
                SalesSetup.GET;
                CASE SalesSetup."Print VAT Registration No." OF
                  SalesSetup."Print VAT Registration No."::Customer:
                    YourVATNoCaption := FIELDCAPTION("VAT Registration No.");
                  SalesSetup."Print VAT Registration No."::Company:
                    BEGIN
                      YourVATNoCaption := txtOurVATRegNo;
                      CompanyInfo.GET;
                      "Sales Header"."VAT Registration No." := CompanyInfo."VAT Registration No.";
                    END;
                  SalesSetup."Print VAT Registration No."::None:
                    BEGIN
                      YourVATNoCaption := '';
                      "Sales Header"."VAT Registration No." := '';
                    END;
                END;  //CASE
                // HIS165.DAKO--
                */
                // DAKO++
                SalesSetup.Get;
                case SalesSetup."Print VAT Registration No." of
                    SalesSetup."Print VAT Registration No."::Customer:
                        begin
                            Cust.Get("Sales Header"."Bill-to Customer No.");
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
                            Cust.Get("Sales Header"."Bill-to Customer No.");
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
                    TotalExclVATText := StrSubstNo(Text006, GLSetup."LCY Code");
                end else begin
                    TotalText := StrSubstNo(Text001, "Currency Code");
                    TotalInclVATText := StrSubstNo(Text002, "Currency Code");
                    TotalExclVATText := StrSubstNo(Text006, "Currency Code");
                end;

                if "Payment Terms Code" = '' then
                    PaymentTerms.Init
                else begin
                    PaymentTerms.Get("Payment Terms Code");
                    PaymentTerms.TranslateDescription(PaymentTerms, "Language Code");
                end;

                if "Prepmt. Payment Terms Code" = '' then
                    PrepmtPaymentTerms.Init
                else begin
                    PrepmtPaymentTerms.Get("Prepmt. Payment Terms Code");
                    PrepmtPaymentTerms.TranslateDescription(PrepmtPaymentTerms, "Sales Header"."Language Code");
                end;
                if "Shipment Method Code" = '' then
                    ShipmentMethod.Init
                else begin
                    ShipmentMethod.Get("Shipment Method Code");
                    ShipmentMethod.TranslateDescription(ShipmentMethod, "Language Code");
                end;

                ShowShippingAddr := FormatAddr.SalesHeaderShipTo(ShipToAddr, CustAddr, "Sales Header");

                // start kfw02.ikr, KFW11.MS
                ShowShippingAddr := false;
                ShowSellToAddr := false;
                // stop kfw02.ikr, KFW11.MS

                // start kfw02.ikr, KFW11.MS
                FormatAddr.SalesHeaderBillTo(InvoiceToAddr, "Sales Header");
                for i := 1 to ArrayLen(InvoiceToAddr) do begin
                    if InvoiceToAddr[i] <> CustAddr[i] then
                        ShowSellToAddr := true;
                end;

                if ShowShippingAddr then begin
                    ShipmentAddressCaption := C_KFW002;
                end else begin
                    ShipmentAddressCaption := '';
                    Clear(ShipToAddr);
                end;

                if ShowSellToAddr then begin
                    InvoiceAddressCaption := C_KFW003;
                end else begin
                    InvoiceAddressCaption := '';
                    Clear(CustAddr);
                end;
                // stop kfw02.ikr, KFW11.MS
                // HIS.DAKO++
                CheckCompanyLocationAddr;
                CheckCompanyLocationLanguage("Language Code");
                // HIS.DAKO--

                if not CurrReport.Preview then begin
                    if ArchiveDocument then
                        ArchiveManagement.StoreSalesDocument("Sales Header", LogInteraction);

                    if LogInteraction then begin
                        CalcFields("No. of Archived Versions");
                        if "Bill-to Contact No." <> '' then
                            SegManagement.LogDocument(
                              3, "No.", "Doc. No. Occurrence",
                              "No. of Archived Versions", DATABASE::Contact, "Bill-to Contact No."
                              , "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.")
                        else
                            SegManagement.LogDocument(
                              3, "No.", "Doc. No. Occurrence",
                              "No. of Archived Versions", DATABASE::Customer, "Bill-to Customer No.",
                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                    end;
                end;

                // START KFW026.stw
                ReportUtils.SetSalesProformaDocType("Sales Header");
                // STOP KFW026.stw

                // Start PSA005.dde
                EfficiencyDateText := DocTextTranslationLoc.GetEfficiencyDateText("Language Code");
                // Stop PSA005.dde

                // start kvs004.nu
                if SalesSetup."Print Paym. Info on Sales Inv." then begin
                    SalesInvoicePaymInfoText := SalesInvoicePaymInfoTextLbl;
                end else begin
                    SalesInvoicePaymInfoText := '';
                end;
                // stop kvs004.nu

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
                    field(ArchiveDocument; ArchiveDocument)
                    {
                        Caption = 'Archive Document';

                        trigger OnValidate()
                        begin
                            if not ArchiveDocument then
                                LogInteraction := false;
                        end;
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;

                        trigger OnValidate()
                        begin
                            if LogInteraction then
                                ArchiveDocument := ArchiveDocumentEnable;
                        end;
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
            ArchiveDocument := SalesSetup."Arch. Orders and Ret. Orders";
            LogInteraction := SegManagement.FindInteractTmplCode(3) <> '';

            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
        PSA_EfficiencyPeriodCaptionLbl = 'Efficiency Period';
    }

    trigger OnInitReport()
    begin
        GLSetup.Get;
        CompanyInfo.Get;
        SalesSetup.Get;

        // start kfw016.tmi
        LogoPos := 0;
        // stop kfw016.tmi

        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    // start kfw015.tmi
                    LogoPos := 1;
                    // stop kfw015.tmi, kfw016.tmi
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    // start kfw015.tmi
                    LogoPos := 2;
                    // stop kfw015.tmi, kfw016.tmi
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    // start kfw015.tmi
                    LogoPos := 3;
                    // stop kfw015.tmi, kfw016.tmi
                end;
        end;
        // start kfw017.tmi
        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // stop kfw017.tmi

        // start kvs002.nu
        CompanyInfo.CalcFields("Certificate Picture");
        // stop kvs002.nu
    end;

    trigger OnPreReport()
    begin
        CheckCompanyLocationAddr;  // DAKO++
    end;

    var
        Text000: Label 'Salesperson';
        Text001: Label 'Total %1';
        Text002: Label 'Total %1 Incl. VAT';
        Text003: Label 'COPY';
        Text004: Label 'Order Confirmation %1';
        Text005: Label 'Page %1';
        Text006: Label 'Total %1 Excl. VAT';
        GLSetup: Record "General Ledger Setup";
        ShipmentMethod: Record "Shipment Method";
        PaymentTerms: Record "Payment Terms";
        PrepmtPaymentTerms: Record "Payment Terms";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        VATAmountLine: Record "VAT Amount Line" temporary;
        PrepmtVATAmountLine: Record "VAT Amount Line" temporary;
        PrepmtVATAmountLineDeduct: Record "VAT Amount Line" temporary;
        SalesLine: Record "Sales Line" temporary;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        PrepmtInvBuf: Record "Prepayment Inv. Line Buffer" temporary;
        RespCenter: Record "Responsibility Center";
        Language: Record Language;
        CurrExchRate: Record "Currency Exchange Rate";
        VATClause: Record "VAT Clause";
        SalesCountPrinted: Codeunit "Sales-Printed";
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        ArchiveManagement: Codeunit ArchiveManagement;
        SalesPostPrepmt: Codeunit "Sales-Post Prepayments";
        CustAddr: array[10] of Text[50];
        ShipToAddr: array[10] of Text[50];
        CompanyAddrRight: array[10] of Text[50];
        SalesPurchPersonNameCaption: Text[30];
        YourVATNoCaption: Text[80];
        YourVATNo: Text[30];
        OurVATNoCaption: Text[80];
        OurVATNo: Text[30];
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
        DimText: Text;
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        ArchiveDocument: Boolean;
        LogInteraction: Boolean;
        VATAmount: Decimal;
        VATBaseAmount: Decimal;
        VATDiscountAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        VATSpecLCY_HeaderCaption: Text[80];
        Text007: Label 'VAT Amount Specification in ';
        Text008: Label 'Local Currency';
        Text009: Label 'Exchange rate: %1/%2';
        VALExchRate: Text[50];
        PrepmtVATAmount: Decimal;
        PrepmtVATBaseAmount: Decimal;
        PrepmtAmountInclVAT: Decimal;
        PrepmtTotalAmountInclVAT: Decimal;
        PrepmtLineAmount: Decimal;
        OutputNo: Integer;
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
        [InDataSet]
        ArchiveDocumentEnable: Boolean;
        [InDataSet]
        LogInteractionEnable: Boolean;
        VATClausesCap: Label 'VAT Clause';
        _KFW_: Integer;
        AssignedUser: Record "User Setup";
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        ResponsibilityCenter: Record "Responsibility Center";
        ClerkNameCaption: Text[50];
        C_KFW000: Label 'Clerk';
        Clerk_Name: Text[50];
        SalesPurchPerson_PhoneNo: Text[30];
        SalesPurchPerson_Email: Text[80];
        CompanyAddrLeft: array[10] of Text[50];
        ExtDocNoCaption: Text[30];
        ShipmentAddressCaption: Text[30];
        InvoiceAddressCaption: Text[30];
        InvoiceToAddr: array[10] of Text[50];
        NoCrossRefSlash: Text[60];
        SenderWindow: Text[80];
        PrintOnNotePaper: Boolean;
        C_KFW001: Label 'Your Order';
        IsBundle: Boolean;
        PrintTotalBundle: Boolean;
        ShowSellToAddr: Boolean;
        C_KFW002: Label 'Shippingaddress';
        C_KFW003: Label 'Customeraddress';
        C_KFW004: Label '/';
        C_KFW005: Label 'Your Order';
        BundleLevel: Integer;
        CarryAmount: Decimal;
        CarryAmountBundle: Decimal;
        GenLib: Codeunit "General Lib";
        SalesLib: Codeunit "Sales Lib";
        InvoiceNo: Code[20];
        OrderNo: Code[20];
        OrderNoCaption: Text[30];
        VATId: Code[10];
        VATPercent: Decimal;
        VATLineAmt: Decimal;
        VATInvDiscAmt: Decimal;
        VATBase: Decimal;
        VATAmt: Decimal;
        VATInDiscBaseAmt: Decimal;
        PhoneNoCaptionLbl: Label 'Phone No.';
        FaxNoCaptionLbl: Label 'Fax No.';
        CustVendNoCaptionLbl: Label 'Customer No.';
        EmailCaptionLbl: Label 'E-Mail';
        HomePageCaptionLbl: Label 'Home Page';
        DocCaptionLbl: Label 'Pro forma invoice';
        DocDateCaptionLbl: Label 'Date';
        PageCaptionLbl: Label 'Page';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        PositionCaptionLbl: Label 'Position';
        No_ExtNoCaptionLbl: Label 'No./External No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        UOMCaptionLbl: Label 'Unit of Measure';
        UnitPriceCaptionLbl: Label 'Unit Price';
        DiscountCaptionLbl: Label 'Disc. %';
        VATPercentCaptionLbl: Label 'VAT %';
        AmountCaptionLbl: Label 'Amount';
        ContinuedCaptionLbl: Label 'Continued';
        InvDiscountAmountCaptionLbl: Label 'Inv. Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';
        VATDiscountAmountCaptionLbl: Label 'Payment Discount on VAT';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VATAmountSpecificationCaptionLbl: Label 'VAT Amount Specification';
        InvDiscountBaseAmountCaptionLbl: Label 'Inv. Disc. Base Amount';
        LineAmountCaptionLbl: Label 'Line Amount';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        TotalCaptionLbl: Label 'Total';
        PaymentTerms_DescriptionCaptionLbl: Label 'Payment Terms';
        ShipmentMethod_DescriptionCaptionLbl: Label 'Shipment Method';
        Prepmt_AmountCaptionLbl: Label 'Amount';
        PrepmtInvBuf_DescriptionCaptionLbl: Label 'Description';
        PrepmtInvBuf__G_L_Account_No__CaptionLbl: Label 'G/L Account No.';
        Prepayment_SpecificationCaptionLbl: Label 'Prepayment Specification';
        PrepmtDim_CaptionLbl: Label 'Line Dimensions';
        PrepmtVATAmountLine_VATAmountCaptionLbl: Label 'VAT Amount';
        PrepmtVATAmountSpecCaptionLbl: Label 'Prepayment VAT Amount Specification';
        PrepmtVATIdentifierCaptionLbl: Label 'VAT Identifier';
        PrepmtPaymentTerms_DescriptionCaptionLbl: Label 'Prepmt. Payment Terms';
        DimMgt: Codeunit DimensionManagement;
        PrepmtDimSetEntry: Record "Dimension Set Entry";
        LogoPos: Integer;
        QtyType: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Invoice No.';
        JobNoCaptionLbl: Label 'Job No.';
        SubTotalOnLevel: array[10] of Decimal;
        SubTotalNew: Decimal;
        DocTextTranslation: Record "Document Text Translation";
        _PSA_: Boolean;
        EfficiencyDateText: Text;
        _KVS_: Integer;
        SalesPurchPerson_FaxNo: Text[30];
        Job: Record Job;
        SalesInvoicePaymInfoText: Text[50];
        SalesInvoicePaymInfoTextLbl: Label 'Please specify in case of payment';
        C_KVS_ProformaAdvanceInvoice: Label 'Proforma Advance Invoice';
        C_KVS_ProformaPrepaymentInvoice: Label 'Proforma Prepayment Invoice';
        CompanyLocation: Record "Company Location";
        DocumentDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML;
        txtOurVATRegNo: Label 'Our VAT Reg.-No.';
        txtYourVATRegNo: Label 'Your VAT Reg.-No.';

    local procedure _KFWF_()
    begin
    end;

    local procedure calculateInvoiceNo(var salesHeaderVar: Record "Sales Header"; var invoiceNoVar: Code[20]; var orderNoVar: Code[20]; var OrderNoCaptionVar: Text[30])
    var
        noSeriesMgtLoc: Codeunit NoSeriesManagement;
        C_KFW001Loc: Label 'Order No.';
    begin
        // start KFW11.MS
        if not SalesSetup."Get Invoice No. print. Prof." then begin
            invoiceNoVar := salesHeaderVar."No.";
            orderNoVar := '';
            OrderNoCaptionVar := '';
            exit;
        end;

        orderNoVar := salesHeaderVar."No.";
        OrderNoCaptionVar := C_KFW001Loc;

        if salesHeaderVar."Posting No." <> '' then begin
            invoiceNoVar := salesHeaderVar."Posting No.";
            exit;
        end;

        salesHeaderVar.TestField("Posting No. Series");
        salesHeaderVar.TestField("Posting Date");

        salesHeaderVar."Posting No." :=
          noSeriesMgtLoc.GetNextNo(
            salesHeaderVar."Posting No. Series", salesHeaderVar."Posting Date", true);
        salesHeaderVar.Modify;

        invoiceNoVar := salesHeaderVar."Posting No.";
        // stop KFW11.MS
    end;

    local procedure forceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;

    local procedure _KVSF_()
    begin
    end;

    local procedure DocCaption(): Text[250]
    begin
        // start kvs005.tmi
        if "Sales Header".Advance then
            exit(C_KVS_ProformaAdvanceInvoice);
        exit(DocCaptionLbl);
        // stop kvs005.tmi
    end;

    local procedure CheckCompanyLocationAddr()
    var
        UserSetupLoc: Record "User Setup";
    begin
        // start kvs008.nu
        UserSetupLoc.Get(UserId);
        CompanyLocation.SetAutoCalcFields("Footer Logo");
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
        CompanyLocation.SetAutoCalcFields("Footer Logo");
        if CompanyLocation.Get(UserSetupLoc."Company Location Code") then begin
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
        if "Sales Header"."Company Location Code" <> '' then
            CompanyLocation.SetRange(Code, "Sales Header"."Company Location Code");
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

