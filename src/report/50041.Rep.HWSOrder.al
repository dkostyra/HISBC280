report 50041 "HISHWS - Order"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION Framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // MKL  Michael Kahlert
    // IKR  Ilona Kruck
    // STH  Sebastian Thies
    // SM   Stefan Martin
    // MS   Matthias Schubert
    // TMI  Thomas Milz
    // stw  Stephan Weidmann
    // WME  Walter Melchior
    // ---------------------------------------------------------------
    // No. Date        DEV      ToDo     Description
    // ---------------------------------------------------------------
    // 01  2007-05-17  MKL      01-02    Extended "VendAddr", "CompanyAddr", "ShipToAddr"  dimensions from 8 to 11
    //                                   Added three new address fields in adress section
    // 02  2008-08-08  IKR/STH  01-12    Redesign Report, Extended "PrintOnNotePaper" in Option Requestfilter, Modified Header
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, Dimensionloop2: OnPredataitem
    // 04  2008-12-12  MS   01-12.KuQS05 calculate the CarryAmount and print it in section TransHeader and TransFooter
    // 05  2008-12-17  MS   01-06.01     checking the Subtotal-structure in the Purch. Lines integrated in "Purch. Header" OnAfterGetRecord
    //                                   checking the field "Position No." of the lines in "Purchase Header" OnAfterGetRecord
    // 06  2009-01-05  MS   01-12.KuQS04 Bugfixing in design:
    //                                   - print correct page number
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
    // 11  2011-03-28  GKU  01-12.05     Report Transformation Done for RTC(Code & Fields Added)
    // 12  2011-07-15  MS   01-06.08     run calculation of Position No. in Purchase Lines at first before starting to print
    //                                   Note: this call contains finish with a COMMIT !
    //                                   - "Purchase Header" - OnAfterGetrecord
    // 13  2011-11-23  CMU  00-07.05     fixed bug in bundle calculation and RDLC Layout
    // 14  2012-03-27  NU   01-06.11     Print empty lines in HeaderText and FooterText
    // 15  2012-09-18  TMI  00-31.02     Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    // 16  2012-10-02  DDE  01-21        use KFW field 5048888 "Assigned UserID" instead Standard field 9000 "Assigned User ID"
    // 17  2013-06-24  TMI  KT131        Performance improved by new date item for static elements (Logo)
    // 18  2013-07-23  TMI  KT557        Redesign MainTable and Dataitems used
    //                                   - Using unique naming of fields in Dataset
    //                                   - Correct visibility on Description2 lines, when indent string is added
    //                                   - Corrected ouput order of Description 1 and 2
    //                                   - Corrected Visibility of empty lines
    //                                   - Ensure Description2 is shown for all linetypes, if filled
    // 19  2013-08-06  TMI  KT557        Sync Trade Code cleanup
    // 20  2013-09-27  TMI  305          Integrate dynamic line format feature
    //                                   Add possibility to force page break during printing MainTable
    //                                   Summarize sections required for MainTable
    // 21  2013-12-12  TMI  360          Change printing of document text
    // 22  2014-02-25  TMI  413          Fix issues with sum lines in MainTable
    // 23  2014-07-03  TMI  428          Report optimization
    //                                   - layout improved
    //                                   - unique field names in dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    // 24  2015-01-09  TMI  654          Fix visibility of Shipment/Invoice-Adress
    // 25  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 26  2015-04-09  MR   682          ECM-Bridge
    // 27  2015-07-03  DDE  808          ECM-Bridge Layout Customizations
    // 028 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 029 2015-11-04  TMI  765          Cleanup 2015
    // 030 2016-02-04  NU   1072         Correct print of NNC_TotalExclVAT to NNC_TotalExclVAT2
    // 031 2016-02-10  wme  943          If sanction check is activated in setup, check that "Status" is "Released" or
    //                                   "Pending Prepayment". Do not check "Status" on preview.
    // 032 2016-02-22  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 033 2016-04-04  MFS  1157         Check SingleInstance for PrintOnNotePaper
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2015-08-25  stw  872          Deactivate remaining usage of "Assigned User ID" (Shifting to Assigned UserID)
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-20  stw     1594         Implemented ECM Back Again
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2018-11-21  tmi     212          created/customized based on R50002
    // 001 2018-12-17  LUDU    238          Check status released
    // 002 2019-01-15  nu      251          Insert Certificate Picture
    // 003 2019-01-29  nu      251          Layoutadaption
    // 004 2019-07-02  LUDU    619          skip check on status is print preview
    // 005 2019-07-12  nu      618          Do not print DocLine_VAT
    // 006 2019-08-27  nu      618          Do not print empty line if DocLine_LineDiscount = 0
    // 007 2019-11-25  nu      910          Layoutadaption
    // 008 2019-12-06  nu      910          Layoutadaption
    // 009 2020-03-19  stw     1084         Import Modification from Customer
    // 010 2020-06-09  stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS049  2020-01-24  DAKO    KT1054       New Field "Vendor Item No."
    // 002 HIS049  2020-01-29  DAKO    KT1054       Get Vendor Item No from Item record in case no Vend. Item No. is present on line level.
    // 003 HIS051  2020-01-30  DAKO    100050033    Option to hide Price information, initial setting = TRue (hide)
    // 004 HIS109  2020-08-12  DAKO    100057653    New Function "CheckCompanyLocationLanguage"
    // 005         2020-09-16  kha     KT1097       optionally suppress archiving
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HWSOrder.rdlc';

    Caption = 'Order';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = SORTING("Document Type", "No.") WHERE("Document Type" = CONST(Order));
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Purchase Order';
            column(DocType; "Document Type")
            {
            }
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
                    column(HidePrices; bHidePrices)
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
                    column(DestAddrBlock; ReportUtils.GetAddrBlockFromArray(VendAddr))
                    {
                    }
                    column(ShipToAddrBlock; ReportUtils.GetAddrBlockFromArray(ShipToAddr))
                    {
                    }
                    column(InvoiceToAddrBlock; ReportUtils.GetAddrBlockFromArray(BuyFromAddr))
                    {
                    }
                    column(ShipmentAddressCaption; ShipmentAddressCaption)
                    {
                    }
                    column(InvoiceAddressCaption; InvoiceAddressCaption)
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
                    column(DocDate; Format("Purchase Header"."Document Date", 0, 4))
                    {
                    }
                    column(DocHeader_CustVendNo; "Purchase Header"."Pay-to Vendor No.")
                    {
                    }
                    column(DocHeader_ExtDocNo; "Purchase Header"."Vendor Order No.")
                    {
                    }
                    column(DocHeader_YourReference; "Purchase Header"."Your Reference")
                    {
                    }
                    column(DocHeader_VATRegistrationNo; "Purchase Header"."VAT Registration No.")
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
                    column(PricesInclVATtxt; PricesInclVATtxt)
                    {
                    }
                    column(DocHeader_VAT_BaseDiscount; "Purchase Header"."VAT Base Discount %")
                    {
                    }
                    column(PriceIncVat; "Purchase Header"."Prices Including VAT")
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
                    column(JobNoCaption; JobNoCaptionLbl)
                    {
                    }
                    column(DocHeader_JobNo; "Purchase Header"."Job No.")
                    {
                        OptionCaption = 'Project No.';
                    }
                    column(DocHeader_OurAccountNo; Vendor."Our Account No.")
                    {
                    }
                    column(DocHeader_OurAccountNoCaption; OurAccountNoCaptionLbl)
                    {
                    }
                    column(CompanyInfo_OurVATRegNo; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfo_OurVATRegNoCaption; OurVATRegNoCaptionLbl)
                    {
                    }
                    column(ExpRcptDate; "Purchase Header"."Requested Receipt Date")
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
                        DataItemLinkReference = "Purchase Header";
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
                            // start kfw06.MS
                            FirstPage := false;
                            // stop kfw06.MS
                            // start kfw020.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocHeaderLine);
                            // stop kfw020.tmi
                            // start kfw021.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", 0, 0));
                            // stop kfw021.tmi
                        end;
                    }
                    dataitem(HeaderDimension; "Integer")
                    {
                        DataItemLinkReference = "Purchase Header";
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
                    dataitem("Purchase Line"; "Purchase Line")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                        DataItemLinkReference = "Purchase Header";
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
                        column(NNC_PurchLineInvDiscAmt; NNC_PurchLineInvDiscAmt)
                        {
                        }
                        column(NNC_VatAmt2; NNC_VatAmt2)
                        {
                        }
                        column(NNC_PurchLineLineAmt; NNC_PurchLineLineAmt)
                        {
                        }
                        column(NNC_VATAmt; NNC_VATAmt)
                        {
                        }
                        column(DocLine_LineNo; "Purchase Line"."Line No.")
                        {
                        }
                        column(CarryAmount; CarryAmount)
                        {
                            AutoFormatExpression = "Purchase Line"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(IsBundle; IsBundle)
                        {
                        }
                        column(DocLine__Inv__Discount_Amount_; -PurchLine."Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Purchase Line"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(DocLine__Line_Amount_; PurchLine."Line Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalText; TotalText)
                        {
                        }
                        column(DocLine__Line_Amount__DocLine__Inv__Discount_Amount_; PurchLine."Line Amount" - PurchLine."Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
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
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(DocLine__Line_Amount__DocLine__Inv__Discount_Amount____VATAmount; PurchLine."Line Amount" - PurchLine."Inv. Discount Amount" + VATAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATDiscountAmount; -VATDiscountAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATBaseAmount; VATBaseAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmountInclVAT; TotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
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
                        column(InvoiceDiscountCaption; InvoiceDiscountCaptionLbl)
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
                        column(ExpRcptDateCaption1; ExpRcptDateCaption1Lbl)
                        {
                        }
                        column(ExpRcptDateCaption2; ExpRcptDateCaption2Lbl)
                        {
                        }
                        column(ExtNoCaption; ExtNoCaptionLbl)
                        {
                        }
                        column(ExpRcptDateCaption; ExpRcptDateCaption)
                        {
                        }
                        column(Doc_Line_RqDelDate; PurchLine."Requested Receipt Date")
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
                                if not "Purchase Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw020.tmi,kfw021.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Purchase Line".Indentation - 1);
                                // stop kfw020.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", "Purchase Line"."Line No.", 0));
                                // stop kfw021.tmi
                            end;
                        }
                        dataitem(Standard; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(DocLine_PosNo; "Purchase Line"."Position No.")
                            {
                            }
                            column(DocLine_Description; "Purchase Line".Description)
                            {
                            }
                            column(DocLine_Description2; "Purchase Line"."Description 2")
                            {
                            }
                            column(DocLine_NoCrossRefSlash; NoCrossRefSlash)
                            {
                            }
                            column(DocLine_Quantity; "Purchase Line".Quantity)
                            {
                            }
                            column(DocLine_UOM; "Purchase Line"."Unit of Measure")
                            {
                            }
                            column(DocLine_DirectUnitCost; "Purchase Line"."Direct Unit Cost")
                            {
                                AutoFormatExpression = "Purchase Header"."Currency Code";
                                AutoFormatType = 2;
                            }
                            column(DocLine_LineAmount; "Purchase Line"."Line Amount")
                            {
                                AutoFormatExpression = "Purchase Header"."Currency Code";
                                AutoFormatType = 1;
                            }
                            column(DocLine_LineDiscount; "Purchase Line"."Line Discount %")
                            {
                            }
                            column(DocLine_VAT; "Purchase Line"."VAT %")
                            {
                            }
                            column(DocLine_SubTotal; "Purchase Line".Subtotal)
                            {
                                AutoFormatExpression = "Purchase Header"."Currency Code";
                                AutoFormatType = 1;
                            }
                            column(DocLine_Number; Number)
                            {
                            }
                            column(DocLine_ExpRcptDate; Format("Purchase Line"."Expected Receipt Date"))
                            {
                            }
                            column(DocLine_No; "Purchase Line"."No.")
                            {
                            }
                            column(DocLine_CrossRefNo; "Purchase Line"."Cross-Reference No.")
                            {
                            }
                            column(DocLine_VendItemNo; "Purchase Line"."Vendor Item No.")
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // start kfw018.tmi
                                if ("Purchase Line".Type = "Purchase Line".Type::Bundle) or
                                   ("Purchase Line".Type = "Purchase Line".Type::Subtotal)
                                then begin
                                    "Purchase Line".Subtotal := 0;
                                end;
                                // stop kfw018.tmi
                                // HIS051.dako++
                                if bHidePrices then begin
                                    "Purchase Line"."Direct Unit Cost" := 0;
                                    "Purchase Line"."Line Amount" := 0;
                                    "Purchase Line"."Line Discount %" := 0;
                                    "Purchase Line"."VAT %" := 0;
                                    "Purchase Line".Subtotal := 0;
                                    NNC_TotalLCY := 0;
                                    NNC_TotalExclVAT := 0;
                                    NNC_VATAmt := 0;
                                    NNC_TotalInclVAT := 0;
                                    NNC_PmtDiscOnVAT := 0;
                                    NNC_TotalInclVAT2 := 0;
                                    NNC_VatAmt2 := 0;
                                    NNC_TotalExclVAT2 := 0;
                                    NNC_PurchLineLineAmt := 0;
                                    NNC_PurchLineInvDiscAmt := 0;
                                end;
                                // HIS051.dako--
                            end;

                            trigger OnPostDataItem()
                            begin
                                // start kfw020.tmi
                                if LineType = DocLineFormatRec."Line Type"::StandardLine then
                                    CarryAmount := CarryAmount + "Purchase Line"."Line Amount";

                                if ("Purchase Line".Type = "Purchase Line".Type::"End-Subtotal/Bundle")
                                then begin
                                    CarryAmount := CarryAmount + CarryAmountBundle;
                                    CarryAmountBundle := 0;
                                end;
                                // stop kfw020.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw020.tmi
                                if not "Purchase Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // start kfw021.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, "Purchase Line"."Font Style", "Purchase Line".Indentation - 1);
                                // stop kfw020.tmi,kfw021.tmi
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
                                if not "Purchase Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw020.tmi,kfw021.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Purchase Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", "Purchase Line"."Line No.", 1));
                                // stop kfw020.tmi,kfw021.tmi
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
                            column(LineDim_Number; Number)
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break;

                                // start kfw03.MS
                                if not "Purchase Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                DimSetEntry2.SetRange("Dimension Set ID", "Purchase Line"."Dimension Set ID");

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
                        var
                            Item: Record Item;
                        begin
                            if Number = 1 then
                                PurchLine.Find('-')
                            else
                                PurchLine.Next;
                            "Purchase Line" := PurchLine;

                            // start kfw020.tmi,kfw021.tmi
                            LineType := ReportUtils.GetPurchLineType("Purchase Line");
                            if "Purchase Line"."Print Page Break" then
                                ForceNewPage;
                            // stop kfw020.tmi,kfw021.tmi

                            if (PurchLine.Type = PurchLine.Type::"G/L Account") and (not ShowInternalInfo) then
                                "Purchase Line"."No." := '';

                            // start kfw02.ikr + KFW08.sm + kfw10.MS + KFW13.cmu
                            if "Purchase Line".Type = "Purchase Line".Type::Bundle then begin
                                IsBundle := true;
                                BundleLevel := "Purchase Line".Indentation;
                            end;

                            if "Purchase Line".Type = "Purchase Line".Type::"End-Subtotal/Bundle" then begin // KFW08.sm
                                "Purchase Line".CalcFields(Subtotal);
                            end;

                            if ("Purchase Line".Type = "Purchase Line".Type::"End-Subtotal/Bundle") and ("Purchase Line".Indentation = BundleLevel) then begin
                                IsBundle := false;
                            end;

                            if IsBundle and ("Purchase Line".Type <> "Purchase Line".Type::"End-Subtotal/Bundle") then begin
                                CarryAmountBundle := CarryAmountBundle + "Purchase Line"."Line Amount";
                                "Purchase Line"."Direct Unit Cost" := 0;
                                "Purchase Line"."Line Discount %" := 0;
                                "Purchase Line".Amount := 0;
                                "Purchase Line"."VAT %" := 0;
                                "Purchase Line"."Line Amount" := 0;
                            end;

                            // start kfw021.tmi
                            if "Purchase Line"."Vendor Item No." <> '' then begin
                                NoCrossRefSlash :=
                                  GenLib.CalcNoCrossRefSlash(
                                    '', "Purchase Line"."No.", "Purchase Line"."Vendor Item No.", MaxStrLen(NoCrossRefSlash));
                            end else begin
                                NoCrossRefSlash :=
                                  GenLib.CalcNoCrossRefSlash(
                                    '', "Purchase Line"."No.", "Purchase Line"."Cross-Reference No.", MaxStrLen(NoCrossRefSlash));
                            end;
                            // stop kfw02.ikr + KFW08.sm + kfw10.MS + KFW13.cmu,kfw021.tmi

                            // HIS049.dako++
                            if ("Purchase Line".Type = "Purchase Line".Type::Item) and
                               ("Purchase Line"."No." <> '')
                            then
                                if "Purchase Line"."Vendor Item No." = '' then begin
                                    Item.Get("Purchase Line"."No.");
                                    if Item."Vendor No." = "Purchase Header"."Buy-from Vendor No." then
                                        "Purchase Line"."Vendor Item No." := Item."Vendor Item No.";
                                end;
                            // HIS049.dako--

                            if not "Purchase Header"."Prices Including VAT" and
                               (PurchLine."VAT Calculation Type" = PurchLine."VAT Calculation Type"::"Full VAT")
                            then
                                PurchLine."Line Amount" := 0;
                            AllowInvDisctxt := Format("Purchase Line"."Allow Invoice Disc.");
                            TotalSubTotal += "Purchase Line"."Line Amount";
                            TotalInvoiceDiscountAmount -= "Purchase Line"."Inv. Discount Amount";
                            TotalAmount += "Purchase Line".Amount;

                            // Start KFW-11.GKU, kfw015.tmi
                            NNC_PurchLineLineAmt += PurchLine."Line Amount";
                            NNC_PurchLineInvDiscAmt += PurchLine."Inv. Discount Amount";

                            NNC_TotalLCY := NNC_PurchLineLineAmt - NNC_PurchLineInvDiscAmt;

                            NNC_TotalExclVAT := NNC_TotalLCY;
                            NNC_VATAmt := VATAmount;
                            NNC_TotalInclVAT := NNC_TotalLCY - NNC_VATAmt;

                            NNC_PmtDiscOnVAT := -VATDiscountAmount;

                            NNC_TotalInclVAT2 := TotalAmountInclVAT;

                            NNC_VatAmt2 := VATAmount;
                            NNC_TotalExclVAT2 := VATBaseAmount;
                            // Stop KFW-11.GKU, kfw015.tmi

                            // start kfw020.tmi,kfw021.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), 0, "Purchase Line".Indentation - 1);
                            // stop kfw020.tmi,kfw021.tmi
                        end;

                        trigger OnPostDataItem()
                        begin
                            PurchLine.DeleteAll;
                        end;

                        trigger OnPreDataItem()
                        begin
                            MoreLines := PurchLine.Find('+');
                            while MoreLines and (PurchLine.Description = '') and (PurchLine."Description 2" = '') and
                                  (PurchLine."No." = '') and (PurchLine.Quantity = 0) and
                                  (PurchLine.Amount = 0)
                            do
                                MoreLines := PurchLine.Next(-1) <> 0;
                            if not MoreLines then
                                CurrReport.Break;
                            PurchLine.SetRange("Line No.", 0, PurchLine."Line No.");
                            SetRange(Number, 1, PurchLine.Count);
                            CurrReport.CreateTotals(PurchLine."Line Amount", PurchLine."Inv. Discount Amount");
                        end;
                    }
                    dataitem(TextFooter; "Integer")
                    {
                        DataItemLinkReference = "Purchase Header";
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
                            // start kfw021.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", 0, 1));
                            // stop kfw021.tmi
                        end;
                    }
                    dataitem(Signature; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(Signature_FormatString; LineFormatString)
                        {
                        }
                        column(Signature_Number; Number)
                        {
                        }
                        column(Signature_Name; SalesPurchPerson.Name)
                        {
                        }
                        column(Signature_Additional; 'i.V.')
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            // start kvs008.nu
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            // stop kvs008.nu
                        end;
                    }
                    dataitem(PurchaseSpecification; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(PurchaseSpecification_FormatString; LineFormatString)
                        {
                        }
                        column(PurchaseSpecification_Number; Number)
                        {
                        }
                        column(PurchaseSpecification_Text; ReportUtils.GetBlockLine(Number))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            // start kvs008.nu
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            // stop kvs008.nu
                            // start kvs002.nu
                            SetRange(Number, 1, ReportUtils.FindExtTextBlocks(CurrReport.ObjectId(false), PurchSetup."Text Code for Purch. Spec.", WorkDate, "Purchase Header"."Language Code"));
                            // stop kvs002.nu
                        end;
                    }
                    dataitem(VATSpec; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATSpec_VATBase; VATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_VATAmount; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_LineAmount; VATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_InvDiscBaseAmount; VATAmountLine."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATSpec_InvDiscAmount; VATAmountLine."Invoice Discount Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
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
                            if VATAmountLine.Count <= 1 then begin
                                CurrReport.Break;
                            end;
                            // stop kfw02.sth

                            CurrReport.CreateTotals(
                              VATAmountLine."Line Amount", VATAmountLine."Inv. Disc. Base Amount",
                              VATAmountLine."Invoice Discount Amount", VATAmountLine."VAT Base", VATAmountLine."VAT Amount");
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

                            VALVATBaseLCY :=
                              Round(
                              CurrExchRate.ExchangeAmtFCYToLCY(
                                "Purchase Header"."Posting Date", "Purchase Header"."Currency Code",
                                VATAmountLine."VAT Base", "Purchase Header"."Currency Factor"));
                            VALVATAmountLCY :=
                              Round(
                              CurrExchRate.ExchangeAmtFCYToLCY(
                                "Purchase Header"."Posting Date", "Purchase Header"."Currency Code",
                                VATAmountLine."VAT Amount", "Purchase Header"."Currency Factor"));
                        end;

                        trigger OnPreDataItem()
                        begin
                            if (not GLSetup."Print VAT specification in LCY") or
                               ("Purchase Header"."Currency Code" = '') or
                               (VATAmountLine.GetTotalVATAmount = 0)
                            then
                                CurrReport.Break;

                            // start kfw02.sth
                            if VATAmountLine.Count <= 1 then begin
                                CurrReport.Break;
                            end;
                            // stop kfw02.sth

                            SetRange(Number, 1, VATAmountLine.Count);
                            CurrReport.CreateTotals(VALVATBaseLCY, VALVATAmountLCY);

                            if GLSetup."LCY Code" = '' then
                                VATSpecLCY_HeaderCaption := Text007 + Text008
                            else
                                VATSpecLCY_HeaderCaption := Text007 + Format(GLSetup."LCY Code");

                            CurrExchRate.FindCurrency("Purchase Header"."Posting Date", "Purchase Header"."Currency Code", 1);
                            VALExchRate := StrSubstNo(Text009, CurrExchRate."Relational Exch. Rate Amount", CurrExchRate."Exchange Rate Amount");
                        end;
                    }
                    dataitem(PrepmtLoop; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(PrepmtLineAmount; PrepmtLineAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtInvBuf__G_L_Account_No__; PrepmtInvBuf."G/L Account No.")
                        {
                        }
                        column(PrepmtInvBuf_Description; PrepmtInvBuf.Description)
                        {
                        }
                        column(Prepmt_TotalExclVATText; TotalExclVATText)
                        {
                        }
                        column(PrepmtInvBuf_Amount; PrepmtInvBuf.Amount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATAmountLine_VATAmountText; PrepmtVATAmountLine.VATAmountText)
                        {
                        }
                        column(PrepmtVATAmount; PrepmtVATAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(Prepmt_TotalInclVATText; TotalInclVATText)
                        {
                        }
                        column(PrepmtInvBuf_Amount___PrepmtVATAmount; PrepmtInvBuf.Amount + PrepmtVATAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(Prepmt_VATAmountText; VATAmountLine.VATAmountText)
                        {
                        }
                        column(PrepmtTotalAmountInclVAT; PrepmtTotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATBaseAmount; PrepmtVATBaseAmount)
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtLineAmountCaption; PrepmtLineAmountCaptionLbl)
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
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(PrepmtDimLoop_DimText; DimText)
                            {
                            }
                            column(PrepmtDimLoop_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    if not PrepmtDimSetEntry.FindSet then
                                        CurrReport.Break;
                                end else
                                    if not Continue then
                                        CurrReport.Break;

                                Clear(DimText);
                                Continue := false;
                                repeat
                                    OldDimText := DimText;
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 %2', PrepmtDimSetEntry."Dimension Code", PrepmtDimSetEntry."Dimension Value Code")
                                    else
                                        DimText :=
                                          StrSubstNo(
                                            '%1, %2 %3', DimText,
                                            PrepmtDimSetEntry."Dimension Code", PrepmtDimSetEntry."Dimension Value Code");
                                    if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                        DimText := OldDimText;
                                        Continue := true;
                                        exit;
                                    end;
                                until PrepmtDimSetEntry.Next = 0;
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
                                PrepmtDimSetEntry.SetRange("Dimension Set ID", PrepmtInvBuf."Dimension Set ID");

                            if "Purchase Header"."Prices Including VAT" then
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
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATSpec_VATBase; PrepmtVATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATSpec_LineAmount; PrepmtVATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrepmtVATSpec_VATPercent; PrepmtVATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(PrepmtVATSpec_VATIdentifier; PrepmtVATAmountLine."VAT Identifier")
                        {
                        }
                        column(Prepmt_VATSpecificationCaption; Prepmt_VATSpecificationCaptionLbl)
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
                        column(PrepmtTotal_Number; Number)
                        {
                        }
                        column(PrepmtPaymentTerms_DescriptionCaption; PrepmtPaymentTerms_DescriptionCaptionLbl)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            if not PrepmtInvBuf.Find('-') then
                                CurrReport.Break;
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    PrepmtPurchLine: Record "Purchase Line" temporary;
                    TempPurchLine: Record "Purchase Line" temporary;
                begin
                    // start kfw02.ikr
                    FirstPage := true;
                    // stop kfw02.ikr

                    Clear(PurchLine);
                    Clear(PurchPost);
                    PurchLine.DeleteAll;
                    VATAmountLine.DeleteAll;
                    PurchPost.GetPurchLines("Purchase Header", PurchLine, 0);
                    PurchLine.CalcVATAmountLines(0, "Purchase Header", PurchLine, VATAmountLine);
                    PurchLine.UpdateVATOnLines(0, "Purchase Header", PurchLine, VATAmountLine);
                    VATAmount := VATAmountLine.GetTotalVATAmount;
                    VATBaseAmount := VATAmountLine.GetTotalVATBase;
                    VATDiscountAmount :=
                      VATAmountLine.GetTotalVATDiscount("Purchase Header"."Currency Code", "Purchase Header"."Prices Including VAT");
                    TotalAmountInclVAT := VATAmountLine.GetTotalAmountInclVAT;

                    PrepmtInvBuf.DeleteAll;
                    PurchPostPrepmt.GetPurchLines("Purchase Header", 0, PrepmtPurchLine);
                    if not PrepmtPurchLine.IsEmpty then begin
                        PurchPostPrepmt.GetPurchLinesToDeduct("Purchase Header", TempPurchLine);
                        if not TempPurchLine.IsEmpty then
                            PurchPostPrepmt.CalcVATAmountLines("Purchase Header", TempPurchLine, PrePmtVATAmountLineDeduct, 1);
                    end;
                    PurchPostPrepmt.CalcVATAmountLines("Purchase Header", PrepmtPurchLine, PrepmtVATAmountLine, 0);
                    if PrepmtVATAmountLine.FindSet then
                        repeat
                            PrePmtVATAmountLineDeduct := PrepmtVATAmountLine;
                            if PrePmtVATAmountLineDeduct.Find then begin
                                PrepmtVATAmountLine."VAT Base" := PrepmtVATAmountLine."VAT Base" - PrePmtVATAmountLineDeduct."VAT Base";
                                PrepmtVATAmountLine."VAT Amount" := PrepmtVATAmountLine."VAT Amount" - PrePmtVATAmountLineDeduct."VAT Amount";
                                PrepmtVATAmountLine."Amount Including VAT" := PrepmtVATAmountLine."Amount Including VAT" -
                                  PrePmtVATAmountLineDeduct."Amount Including VAT";
                                PrepmtVATAmountLine."Line Amount" := PrepmtVATAmountLine."Line Amount" - PrePmtVATAmountLineDeduct."Line Amount";
                                PrepmtVATAmountLine."Inv. Disc. Base Amount" := PrepmtVATAmountLine."Inv. Disc. Base Amount" -
                                  PrePmtVATAmountLineDeduct."Inv. Disc. Base Amount";
                                PrepmtVATAmountLine."Invoice Discount Amount" := PrepmtVATAmountLine."Invoice Discount Amount" -
                                  PrePmtVATAmountLineDeduct."Invoice Discount Amount";
                                PrepmtVATAmountLine."Calculated VAT Amount" := PrepmtVATAmountLine."Calculated VAT Amount" -
                                  PrePmtVATAmountLineDeduct."Calculated VAT Amount";
                                PrepmtVATAmountLine.Modify;
                            end;
                        until PrepmtVATAmountLine.Next = 0;
                    PurchPostPrepmt.UpdateVATOnLines("Purchase Header", PrepmtPurchLine, PrepmtVATAmountLine, 0);
                    PurchPostPrepmt.BuildInvLineBuffer2("Purchase Header", PrepmtPurchLine, 0, PrepmtInvBuf);
                    PrepmtVATAmount := PrepmtVATAmountLine.GetTotalVATAmount;
                    PrepmtVATBaseAmount := PrepmtVATAmountLine.GetTotalVATBase;
                    PrepmtTotalAmountInclVAT := PrepmtVATAmountLine.GetTotalAmountInclVAT;

                    if Number > 1 then
                        CopyText := Text003;
                    CurrReport.PageNo := 1;

                    TotalSubTotal := 0;
                    TotalAmount := 0;

                    // start kfw04.MS, kfw08.ms
                    CarryAmount := 0;
                    CarryAmountBundle := 0;
                    // stop kfw04.MS, kfw08.MS

                    OutputNo := OutputNo + 1;

                    // Start KFW-11.GKU, kfw015.tmi
                    NNC_TotalLCY := 0;
                    NNC_TotalExclVAT := 0;
                    NNC_VATAmt := 0;
                    NNC_TotalInclVAT := 0;
                    NNC_PmtDiscOnVAT := 0;
                    NNC_TotalInclVAT2 := 0;
                    NNC_VatAmt2 := 0;
                    NNC_TotalExclVAT2 := 0;
                    NNC_PurchLineLineAmt := 0;
                    NNC_PurchLineInvDiscAmt := 0;
                    // Stop KFW-11.GKU, kfw015.tmi
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview then
                        PurchCountPrinted.Run("Purchase Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                    OutputNo := 0;
                end;
            }

            trigger OnAfterGetRecord()
            var
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
            begin
                // Start KVS004.LUDU
                if not CurrReport.Preview then begin
                    // Stop KVS004.LUDU
                    // Start KVS001.LUDU
                    TestField(Status, Status::Released);
                    // Stop KVS001.LUDU
                    // Start KVS004.LUDU
                end;
                // Stop KVS004.LUDU

                // Start TKFW033.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW033.MFS

                // start TKFW12.MS
                if PurchLib.RunCalcPosNoInPurchLines("Purchase Header", false) then begin
                    if Status = Status::Open then begin
                        PurchLib.RunCalcPosNoInPurchLines("Purchase Header", true);
                        Commit;
                    end;
                end;
                // stop TKFW12.MS

                // start kfw05.MS, kfw09.MS
                PurchLib.CheckTotalStructureInPurchLine(
                  "Purchase Header",
                  true);        // TRUE: Also check field Totaling in the lines

                if PurchSetup."Check Pos.-No. In Purch. Lines" <> PurchSetup."Check Pos.-No. In Purch. Lines"::" " then begin
                    PurchLib.CheckPosNoNotEmptyInPurchLine("Purchase Header");
                end;
                // stop kfw05.MS, kfw09.MS

                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW025.tmi
                // start kvs007.nu
                //DocTextTranslation.GetLanguage("Language Code");
                // stop kvs007.nu
                // stop KFW025.tmi

                // start kfw02.ikr + kfw015.tmi
                // CompanyInfo.Get;
                // IF RespCenter.GET("Responsibility Center") THEN BEGIN
                //   FormatAddr.RespCenter(CompanyAddr,RespCenter);
                //   CompanyInfo."Phone No." := RespCenter."Phone No.";
                //   CompanyInfo."Fax No." := RespCenter."Fax No.";
                // END ELSE
                //   FormatAddr.Company(CompanyAddr,CompanyInfo);

                if SenderWindow = '' then begin
                    if "Responsibility Center" <> '' then begin
                        ResponsibilityCenter.Get("Responsibility Center");
                        SenderWindow := ResponsibilityCenter."Letter Short Address";
                    end else begin
                        SenderWindow := CompanyInfo."Letter Short Address";
                    end;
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
                // stop kfw02.ikr + kfw015.tmi

                // start kfw017.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw017.tmi

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                // start kfw02.ikr + kfw16.dde
                //IF "Purchaser Code" = '' THEN BEGIN
                //  SalesPurchPerson.INIT;
                //  SalesPurchPersonNameCaption := '';
                //END ELSE BEGIN
                //  SalesPurchPerson.GET("Purchaser Code");
                //  SalesPurchPersonNameCaption := Text000
                //END;

                if "Your Reference" = '' then begin
                    YourReferenceCaption := '';
                end else begin
                    YourReferenceCaption := FieldCaption("Your Reference");
                end;

                if "Purchaser Code" = '' then begin
                    Clear(SalesPurchPerson);
                    SalesPurchPersonNameCaption := '';
                end else begin
                    SalesPurchPerson.Get("Purchaser Code");
                    SalesPurchPersonNameCaption := Text000;
                    // start kvs001.nu
                    SalesPurchPerson_PhoneNo := SalesPurchPerson."Phone No.";
                    SalesPurchPerson_FaxNo := SalesPurchPerson."Fax No.";
                    SalesPurchPerson_Email := SalesPurchPerson."E-Mail";
                    // stop kvs001.nu
                end;

                // Start kfw16.dde + PSA001.stw
                //IF "Purchase Header"."Assigned User ID" = '' THEN BEGIN
                if "Assigned User ID" = '' then begin
                    // Stop kfw16.dde + PSA001.stw
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin
                    // Start kfw16.dde + PSA001.stw
                    if AssignedUser.Get("Assigned User ID") then begin
                        // Stop kfw16.dde + PSA001.stw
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

                if "Purchase Header"."Vendor Order No." <> '' then begin
                    ExtDocNoCaption := C_KFW005;
                end else begin
                    ExtDocNoCaption := '';
                end;
                // stop kfw02.ikr + kfw16.dde

                if "VAT Registration No." = '' then
                    YourVATNoCaption := ''
                else
                    YourVATNoCaption := FieldCaption("VAT Registration No.");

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

                // Start kvs007.nu
                CheckCompanyLocationAddr;
                // Stop kvs007.nu
                // HIS109.DAKO++
                CheckCompanyLocationLanguage("Language Code");
                // HIS109.DAKO--
                // start kfw02.ikr
                // IF ("Purchase Header"."Buy-from Vendor No." <> "Purchase Header"."Pay-to Vendor No.") THEN
                FormatAddr.PurchHeaderPayTo(VendAddr, "Purchase Header");
                // stop kfw02.ikr

                FormatAddr.PurchHeaderShipTo(ShipToAddr, "Purchase Header");
                FormatAddr.PurchHeaderBuyFrom(BuyFromAddr, "Purchase Header");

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
                    PrepmtPaymentTerms.TranslateDescription(PrepmtPaymentTerms, "Language Code");
                end;

                if "Shipment Method Code" = '' then
                    ShipmentMethod.Init
                else begin
                    ShipmentMethod.Get("Shipment Method Code");
                    ShipmentMethod.TranslateDescription(ShipmentMethod, "Language Code");
                end;

                // start kfw02.ikr
                ShowShippingAddr := false;
                ShowBuyAddr := false;

                for i := 1 to ArrayLen(VendAddr) do
                    if BuyFromAddr[i] <> VendAddr[i] then
                        ShowBuyAddr := true;

                if (SalesSetup."Logo Position on Documents" = SalesSetup."Logo Position on Documents"::Right) or
                   (SalesSetup."Logo Position on Documents" = SalesSetup."Logo Position on Documents"::"No Logo")
                then begin
                    for i := 1 to ArrayLen(ShipToAddr) do
                        if ShipToAddr[i] <> CompanyAddrLeft[i] then
                            ShowShippingAddr := true;
                end else begin
                    for i := 1 to ArrayLen(ShipToAddr) do
                        if ShipToAddr[i] <> CompanyAddrRight[i] then
                            ShowShippingAddr := true;
                end;

                if ShowShippingAddr then begin
                    ShipmentAddressCaption := C_KFW002;
                end else begin
                    ShipmentAddressCaption := '';
                    Clear(ShipToAddr);
                end;

                if ShowBuyAddr then begin
                    InvoiceAddressCaption := C_KFW006;
                end else begin
                    InvoiceAddressCaption := '';
                    Clear(BuyFromAddr);
                end;
                // stop kfw02.ikr

                if not CurrReport.Preview then begin
                    if ArchiveDocument then
                        ArchiveManagement.StorePurchDocument("Purchase Header", LogInteraction);

                    if LogInteraction then begin
                        CalcFields("No. of Archived Versions");
                        SegManagement.LogDocument(
                          13, "No.", "Doc. No. Occurrence", "No. of Archived Versions", DATABASE::Vendor, "Buy-from Vendor No.",
                          "Purchaser Code", '', "Posting Description", '');
                    end;
                end;

                PricesInclVATtxt := Format("Prices Including VAT");

                // START ECM001.stw
                StartArchiveDocumentToECM("Purchase Header");
                // STOP ECM001.stw

                // start kvs007.nu
                if not Vendor.Get("Buy-from Vendor No.") then begin
                    Vendor.Init;
                end;
                // stop kvs007.nu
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
                    field(NoofCopies; NoOfCopies)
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
                    field("Hide Prices"; bHidePrices)
                    {
                        Caption = 'Hide Prices';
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
            // dach0001.begin
            // ArchiveDocument := PurchSetup."Archive Quotes and Orders";
            ArchiveDocument := PurchSetup."Arch. Orders and Ret. Orders";
            // dach0001.end
            LogInteraction := SegManagement.FindInteractTmplCode(13) <> '';

            LogInteractionEnable := LogInteraction;
            // HIS051.dako++
            bHidePrices := true;
            //HIS051.dako--
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        PurchSetup.Get;
    end;

    trigger OnPreReport()
    begin
        // start kfw02.sth + kfw05.MS + kfw015.tmi + kfw017.tmi + kfw023.tmi
        GLSetup.Get;
        CompanyInfo.Get;
        SalesSetup.Get;

        LogoPos := 0;

        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    LogoPos := 1;
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    LogoPos := 2;
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    LogoPos := 3;
                end;
        end;

        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // stop kfw02.sth + kfw05.MS + kfw015.tmi + kfw017.tmi + kfw023.tmi

        // start kvs002.nu
        CompanyInfo.CalcFields("Certificate Picture");
        // stop kvs002.nu

        // Start kvs008.nu
        CheckCompanyLocationAddr;
        // Stop kvs008.nu
    end;

    var
        Text000: Label 'Contact';
        Text001: Label 'Total %1';
        Text002: Label 'Total %1 Incl. VAT';
        Text003: Label 'COPY';
        Text006: Label 'Total %1 Excl. VAT';
        GLSetup: Record "General Ledger Setup";
        CompanyInfo: Record "Company Information";
        ShipmentMethod: Record "Shipment Method";
        PaymentTerms: Record "Payment Terms";
        PrepmtPaymentTerms: Record "Payment Terms";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        VATAmountLine: Record "VAT Amount Line" temporary;
        PrepmtVATAmountLine: Record "VAT Amount Line" temporary;
        PrePmtVATAmountLineDeduct: Record "VAT Amount Line" temporary;
        PurchLine: Record "Purchase Line" temporary;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        PrepmtDimSetEntry: Record "Dimension Set Entry";
        PrepmtInvBuf: Record "Prepayment Inv. Line Buffer" temporary;
        RespCenter: Record "Responsibility Center";
        Language: Record Language;
        CurrExchRate: Record "Currency Exchange Rate";
        PurchSetup: Record "Purchases & Payables Setup";
        PurchCountPrinted: Codeunit "Purch.Header-Printed";
        FormatAddr: Codeunit "Format Address";
        PurchPost: Codeunit "Purch.-Post";
        ArchiveManagement: Codeunit ArchiveManagement;
        SegManagement: Codeunit SegManagement;
        PurchPostPrepmt: Codeunit "Purchase-Post Prepayments";
        VendAddr: array[10] of Text[50];
        ShipToAddr: array[10] of Text[50];
        CompanyAddrLeft: array[10] of Text[50];
        BuyFromAddr: array[10] of Text[50];
        SalesPurchPersonNameCaption: Text[30];
        YourVATNoCaption: Text[80];
        YourReferenceCaption: Text[80];
        TotalText: Text[50];
        TotalInclVATText: Text[50];
        TotalExclVATText: Text[50];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        OutputNo: Integer;
        DimText: Text;
        OldDimText: Text[75];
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
        VALExchRate: Text[50];
        Text007: Label 'VAT Amount Specification in ';
        Text008: Label 'Local Currency';
        Text009: Label 'Exchange rate: %1/%2';
        PrepmtVATAmount: Decimal;
        PrepmtVATBaseAmount: Decimal;
        PrepmtTotalAmountInclVAT: Decimal;
        PrepmtLineAmount: Decimal;
        PricesInclVATtxt: Text[30];
        AllowInvDisctxt: Text[30];
        [InDataSet]
        ArchiveDocumentEnable: Boolean;
        [InDataSet]
        LogInteractionEnable: Boolean;
        TotalSubTotal: Decimal;
        TotalAmount: Decimal;
        TotalInvoiceDiscountAmount: Decimal;
        FaxNoCaptionLbl: Label 'Fax No.';
        PageCaptionLbl: Label 'Page';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        DiscountCaptionLbl: Label 'Disc. %';
        AmountCaptionLbl: Label 'Amount';
        ContinuedCaptionLbl: Label 'Continued';
        InvoiceDiscountCaptionLbl: Label 'Inv. Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';
        VATDiscountAmountCaptionLbl: Label 'Payment Discount on VAT';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        VATPercentCaptionLbl: Label 'VAT %';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VATAmountSpecificationCaptionLbl: Label 'VAT Amount Specification';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        InvDiscountBaseAmountCaptionLbl: Label 'Inv. Disc. Base Amount';
        LineAmountCaptionLbl: Label 'Line Amount';
        InvDiscountAmountCaptionLbl: Label 'Invoice Discount Amount';
        SalesSetup: Record "Sales & Receivables Setup";
        AssignedUser: Record "User Setup";
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        ResponsibilityCenter: Record "Responsibility Center";
        ClerkNameCaption: Text[50];
        Clerk_Name: Text[50];
        SalesPurchPerson_PhoneNo: Text[30];
        SalesPurchPerson_Email: Text[80];
        CompanyAddrRight: array[10] of Text[50];
        ExtDocNoCaption: Text[30];
        ShipmentAddressCaption: Text[30];
        InvoiceAddressCaption: Text[30];
        NoCrossRefSlash: Text[60];
        SenderWindow: Text[90];
        ShowBuyAddr: Boolean;
        PrintOnNotePaper: Boolean;
        FirstPage: Boolean;
        IsBundle: Boolean;
        ShowShippingAddr: Boolean;
        BundleLevel: Integer;
        i: Integer;
        C_KFW000: Label 'Clerk';
        C_KFW002: Label 'Our Shippingaddress';
        C_KFW005: Label 'Your Order';
        C_KFW006: Label 'Order Adress';
        CarryAmount: Decimal;
        CarryAmountBundle: Decimal;
        GenLib: Codeunit "General Lib";
        PurchLib: Codeunit "Purchase Lib";
        NNC_TotalLCY: Decimal;
        NNC_TotalExclVAT: Decimal;
        NNC_VATAmt: Decimal;
        NNC_TotalInclVAT: Decimal;
        NNC_PmtDiscOnVAT: Decimal;
        NNC_TotalInclVAT2: Decimal;
        NNC_VatAmt2: Decimal;
        NNC_TotalExclVAT2: Decimal;
        NNC_PurchLineLineAmt: Decimal;
        NNC_PurchLineInvDiscAmt: Decimal;
        DocDateCaptionLbl: Label 'Date';
        PhoneNoCaptionLbl: Label 'Phone No.';
        CustVendNoCaptionLbl: Label 'Vendor';
        EmailCaptionLbl: Label 'E-Mail';
        HomePageCaptionLbl: Label 'Home Page';
        DocCaptionLbl: Label 'PURCHASE ORDER';
        PositionCaptionLbl: Label 'Position';
        No_ExtNoCaptionLbl: Label 'Item No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        UOMCaptionLbl: Label 'Unit of Measur';
        UnitPriceCaptionLbl: Label 'Unit Price';
        TotalCaptionLbl: Label 'Total';
        PaymentTerms_DescriptionCaptionLbl: Label 'Payment Terms';
        ShipmentMethod_DescriptionCaptionLbl: Label 'Shipment Method';
        PrepmtLineAmountCaptionLbl: Label 'Amount';
        PrepmtInvBuf_DescriptionCaptionLbl: Label 'Description';
        PrepmtInvBuf__G_L_Account_No__CaptionLbl: Label 'G/L Account No.';
        Prepayment_SpecificationCaptionLbl: Label 'Prepayment Specification';
        Prepmt_VATSpecificationCaptionLbl: Label 'Prepayment VAT Amount Specification';
        PrepmtPaymentTerms_DescriptionCaptionLbl: Label 'Prepmt. Payment Terms';
        LogoPos: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Purch. Order No.';
        JobNoCaptionLbl: Label 'Job No.';
        Vendor: Record Vendor;
        CompanyLocation: Record "Company Location";
        SalesPurchPerson_FaxNo: Text[30];
        ExpRcptDateCaption1Lbl: Label 'Shipm.';
        ExpRcptDateCaption2Lbl: Label 'Date';
        ExpRcptDateCaption: Label 'Shipment Date';
        ExtNoCaptionLbl: Label 'External no.';
        OurAccountNoCaptionLbl: Label 'Customerno.';
        OurVATRegNoCaptionLbl: Label 'Our VAT Reg. No.';
        bHidePrices: Boolean;
        _ECMV_: Boolean;
        DocumentID: Text;
        DocumentDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML;

    [Scope('Internal')]
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewArchiveDocument: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        ArchiveDocument := NewArchiveDocument;
        LogInteraction := NewLogInteraction;
    end;

    local procedure _KFWF_()
    begin
    end;

    local procedure ForceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;

    local procedure _ECMF_()
    begin
    end;

    local procedure StartArchiveDocumentToECM(var PurchaseHeaderVar: Record "Purchase Header")
    var
        ECMBridgeSessionManagement: Codeunit "ECMBridge Session Management";
        Bridge: Codeunit ECMBridge;
        ECMManagement: Codeunit "ECM Management";
        ECMSingleInstanceLoc: Codeunit "ECM Single Instance";
    begin
        // START ECM001.stw
        ECMBridgeSessionManagement.SetPreview(CurrReport.Preview);
        if not CurrReport.Preview and
           ECMManagement.ECMIsLicensed
        then begin
            if GuiAllowed then begin   //Druck vom User?
                PurchaseHeaderVar."Unp. Document to archive ECM" := not ECMSingleInstanceLoc.GetSuppressECM;
                PurchaseHeaderVar.Modify;
            end else begin   //Druck aus JobQeue zur automatischen Archivierung der fluechtigen Belege
                DocumentID := Bridge.SetIndexFields(PurchaseHeaderVar.TableName, PurchaseHeaderVar.GetPosition(false), false, false, 0, '');
            end;
        end;
        // STOP ECM001.stw
    end;

    local procedure _KVSF_()
    begin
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
}

