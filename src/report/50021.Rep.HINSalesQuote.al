report 50021 "HISHIN - Sales Quote"
{
    // ---------------------------------------------------------------
    // KUMAvision AG
    // Modul : KUMAvision Framework (KFW)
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
    // 03  2008-11-03  SM   01-02.KuQS01 Fix printing of Alternative lines
    // 04  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, Dimensionloop2: OnPredataitem
    // 05  2008-12-12  MS   01-12.KuQS05 calculate the CarryAmount and print it in section TransHeader and TransFooter
    // 06  2008-12-17  MS   01-06.01     checking the Subtotal-structure in the Sales Lines integrated in "Sales Header" OnAfterGetRecord
    //                                   checking the field "Position No." of the lines in "Sales Header" OnAfterGetRecord
    // 07  2009-01-05  MS   01-12.KuQS04 Bugfixing in design:
    //                                   - correction of printing first header or following headers
    // 08  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 09  2009-08-18  SM   01-12.KuQS10 Fix calculation of CarryAmount:
    //                 MS                - CopyLoop - OnAfterGetRecord
    //                                   - RoundLoop - OnAfterGetRecord
    //                                   - GLAccitemRessFACharge - OnAfterGetRecord,OnPostDataItem
    //                                   - SubtotalEnd-Subtl/BundBund - OnAfterGetRecord,OnPostDataItem
    // 10  2009-08-21  MS   01-12.KuQS11 call the Check of Subtotal-structure with an additional parameter:
    //                                   - Sales Header - OnAfterGetRecord
    // 11  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Roundloop - OnAfterGetrecord)
    // 12  2011-04-29  CMU  01-12.05     Transformation from CC layout to RDLC layout
    //                                   inserted some hidden fields (red framed) in section for rtc conformity
    // 12  2011-07-15  MS   01-06.08     run calculation of Position No. in Sales Lines at first before starting to print
    //                                   Note: this call contains finish with a COMMIT !
    //                                   - "Sale Header" - OnAfterGetrecord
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
    // 18  2013-07-05  TMI               Correct visibility on Description2 lines, when indent string is added
    // 19  2013-07-18  TMI               Redesign MainTable and Dataitems used
    //                                   - Corrected ouput order
    //                                   - Corrected Visibility of empty lines
    //                                   - Ensure Description2 is shown for all linetypes, if filled
    // 20  2013-08-05  TMI               Sync Trade Code cleanup
    //                                   - Summarize Standard/Alternative Description1/2
    // 21  2013-09-13  TMI  305          Integrate dynamic line format feature
    //                                   Add possibility to force page break during printing MainTable
    //                                   Summarize sections required for MainTable
    // 22  2013-09-20  TMI               Fix issue with visibility of DocHeader/Footer lines, if first line is empty
    // 23  2013-12-10  TMI  360          Change printing of document text
    // 24  2014-02-25  TMI  413          Fix issues with sum lines in MainTable
    // 25  2014-05-06  TMI               Fix AltUnitPrice calculation
    // 26  2014-07-01  TMI  428          Report optimization
    //                                   - layout improved
    //                                   - unique field names in dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    // 27  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 28  2015-03-02  MR   682          ECM-Bridge
    // 29  2015-07-03  DDE  808          ECM-Bridge Layout Customizations
    // 030 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 031 2015-11-02  TMI  765          Cleanup 2015
    // 032 2016-02-04  NU   1072         Correct print of NNC_TotalExclVAT to NNC_TotalExclVAT2
    // 035 2016-02-10  wme  943          If sanction check is activated in setup and document is printed,
    //                                   check that "Status" is "Released".
    // 036 2016-02-22  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 038 2016-04-05  MFS  1157         Check SingleInstance for PrintOnNotePaper
    // 037 2016-04-20  TMI               Fax integration removed
    // 038 2016-08-01  TMI  1226         Show VAT totals fixed (PriceIncVAT)
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Modul : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // CSE  Carsten Severin
    // MR   Michael Romano
    // stw  STephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2013-09-05  CSE               Changing Desing + print JobNo
    // 02  2014-08-08  mr   437          ELO FactBoxes deleted
    // 003 2015-08-25  stw  872          Deactivate remaining usage of "Assigned User ID" (Shifting to Assigned UserID)
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-10-23  TMI     170          Copy from R204
    //                                      - layout changes acc. to R50001
    // 002 2019-01-29  nu      251          Layoutadaption
    // 003 2020-06-09  stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HINSalesQuote.rdlc';

    Caption = 'Sales - Quote';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            DataItemTableView = SORTING("Document Type", "No.") WHERE("Document Type" = CONST(Quote));
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Sales Quote';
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
                    column(PageCaption; StrSubstNo(Text005, ''))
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
                    column(PricesInclVATtxt; PricesInclVATtxt)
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
                    column(QuoteValidUntilCaption; QuoteValidUntilCaptionLbl)
                    {
                    }
                    column(DocHeader_QuoteValidUntil; Format("Sales Header"."Quote Valid Until Date", 0, 4))
                    {
                    }
                    column(JobNoCaption; JobNoCaptionLbl)
                    {
                    }
                    column(DocHeader_JobNo; "Sales Header"."Job No.")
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
                            // start kfw021.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocHeaderLine);
                            // stop kfw021.tmi
                            // start kfw023.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Header"."No.", 0, 0));
                            // stop kfw023.tmi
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

                            // start kfw031.tmi
                            if not DimSetEntry1.FindSet then
                                CurrReport.Break;
                            DimText := '';
                            repeat
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                            until DimSetEntry1.Next = 0;
                            // stop kfw031.tmi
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
                        column(DocLine__Line_Amount__DocLine__Inv__Discount_Amount_; SalesLine."Line Amount" - SalesLine."Inv. Discount Amount")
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
                                // start kfw04.MS
                                if not "Sales Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw04.MS

                                // start kfw021.tmi,kfw023.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Sales Line".Indentation - 1);
                                // stop kfw021.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Header"."No.", "Sales Line"."Line No.", 0));
                                // stop kfw023.tmi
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
                            column(DocLine_SubTotal; "Sales Line".Subtotal)
                            {
                                AutoFormatExpression = "Sales Header"."Currency Code";
                                AutoFormatType = 1;
                            }
                            column(DocLine_NullPosType; Format("Sales Line"."Null Position"))
                            {
                            }
                            column(DocLine_AlternativeType; Format("Sales Line".Alternative))
                            {
                            }
                            column(DocLine_AlternativeLineAmount; AltLineAmount)
                            {
                                AutoFormatType = 1;
                            }
                            column(DocLine_AlternativeUnitPrice; AltUnitPrice)
                            {
                                AutoFormatType = 2;
                            }
                            column(DocLine_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // start kfw021.tmi
                                if ("Sales Line".Type = "Sales Line".Type::Bundle) or
                                  ("Sales Line".Type = "Sales Line".Type::Subtotal)
                                then begin
                                    "Sales Line".Subtotal := 0;
                                end;
                                // stop kfw021.tmi
                            end;

                            trigger OnPostDataItem()
                            begin
                                // start kfw021.tmi
                                if LineType = DocLineFormatRec."Line Type"::StandardLine then
                                    CarryAmount := CarryAmount + "Sales Line"."Line Amount";

                                if ("Sales Line".Type = "Sales Line".Type::"End-Subtotal/Bundle") and
                                   ("Sales Line".Alternative = "Sales Line".Alternative::" ")
                                then begin
                                    CarryAmount := CarryAmount + CarryAmountBundle;
                                    CarryAmountBundle := 0;
                                end;
                                // stop kfw021.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw021.tmi
                                if not "Sales Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // start kfw023.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, "Sales Line"."Font Style", "Sales Line".Indentation - 1);
                                // stop kfw021.tmi,kfw023.tmi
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
                                // start kfw04.MS
                                if not "Sales Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw04.MS

                                // start kfw021.tmi,kfw023.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Sales Line".Indentation - 1);
                                // stop kfw021.tmi
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Header"."No.", "Sales Line"."Line No.", 1));
                                // stop kfw023.tmi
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

                                // start kfw04.MS
                                if not "Sales Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw04.MS

                                DimSetEntry2.SetRange("Dimension Set ID", "Sales Line"."Dimension Set ID");

                                // start kfw031.tmi
                                if not DimSetEntry2.FindSet then
                                    CurrReport.Break;
                                DimText := '';
                                repeat
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                until DimSetEntry2.Next = 0;
                                // stop kfw031.tmi
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                SalesLine.Find('-')
                            else
                                SalesLine.Next;
                            "Sales Line" := SalesLine;

                            // start kfw021.tmi,kfw023.tmi
                            LineType := ReportUtils.GetSalesLineType("Sales Line");
                            if "Sales Line"."Print Page Break" then
                                ForceNewPage;
                            // stop kfw021.tmi,kfw023.tmi

                            // start kfw02.ikr + KFW09.sm
                            if "Sales Line".Alternative <> "Sales Line".Alternative::" " then begin
                                SalesLine2.Reset;
                                SalesLine2.Get("Sales Header"."Document Type", "Sales Header"."No.", "Sales Line"."Line No.");
                                "Sales Line".TransferFields(SalesLine2);
                            end;


                            if "Sales Line".Type = "Sales Line".Type::Bundle then begin
                                IsBundle := true;
                                BundleLevel := "Sales Line".Indentation;
                            end;

                            if ("Sales Line".Type = "Sales Line".Type::"End-Subtotal/Bundle") then begin
                                "Sales Line".CalcFields(Subtotal);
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
                            // stop kfw02.ikr + KFW09.sm

                            if not "Sales Header"."Prices Including VAT" and
                               (SalesLine."VAT Calculation Type" = SalesLine."VAT Calculation Type"::"Full VAT")
                            then
                                SalesLine."Line Amount" := 0;

                            if (SalesLine.Type = SalesLine.Type::"G/L Account") and (not ShowInternalInfo) then
                                "Sales Line"."No." := '';

                            // start kfw02.ikr + KFW11.MS + kfw014.tmi,kfw023.tmi
                            NoCrossRefSlash :=
                              GenLib.CalcNoCrossRefSlash(
                                '', "Sales Line"."No.", "Sales Line"."Cross-Reference No.", MaxStrLen(NoCrossRefSlash));
                            // stop kfw023.tmi
                            if "Sales Line"."Unit Price" <> 0 then begin
                                // start kfw025.tmi
                                AltUnitPrice :=
                                '(' + Format("Sales Line"."Unit Price", 0, AutoformatManagement.AutoFormatTranslate(1, "Sales Header"."Currency Code")) + ')';
                                AltLineAmount :=
                                '(' + Format("Sales Line"."Line Amount", 0, AutoformatManagement.AutoFormatTranslate(1, "Sales Header"."Currency Code")) + ')';
                                // stop kfw025.tmi
                            end else begin
                                AltUnitPrice := '';
                                AltLineAmount := '';
                            end;
                            // stop kfw02.ikr, kfw11.MS + kfw014.tmi

                            // Start kvs001.cmu, kfw015.tmi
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

                            // Start kvs001.cmu, kfw015.tmi

                            // start kfw021.tmi,kfw023.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), 0, "Sales Line".Indentation - 1);
                            // stop kfw021.tmi,kfw023.tmi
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
                            // start kfw021.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            // stop kfw021.tmi
                            // start kfw023.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Sales Header"."No.", 0, 1));
                            // stop kfw023.tmi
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

                            VALVATBaseLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                                               "Sales Header"."Order Date", "Sales Header"."Currency Code",
                                               VATAmountLine."VAT Base", "Sales Header"."Currency Factor"));
                            VALVATAmountLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                                                 "Sales Header"."Order Date", "Sales Header"."Currency Code",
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
                                VATSpecLCY_HeaderCaption := Text008 + Text009
                            else
                                VATSpecLCY_HeaderCaption := Text008 + Format(GLSetup."LCY Code");

                            CurrExchRate.FindCurrency("Sales Header"."Order Date", "Sales Header"."Currency Code", 1);
                            VALExchRate := StrSubstNo(Text010, CurrExchRate."Relational Exch. Rate Amount", CurrExchRate."Exchange Rate Amount");
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    SalesPost: Codeunit "Sales-Post";
                begin
                    Clear(SalesLine);
                    Clear(SalesPost);
                    SalesLine.DeleteAll;
                    VATAmountLine.DeleteAll;
                    SalesPost.GetSalesLines("Sales Header", SalesLine, 0);
                    SalesLine.CalcVATAmountLines(0, "Sales Header", SalesLine, VATAmountLine);
                    SalesLine.UpdateVATOnLines(0, "Sales Header", SalesLine, VATAmountLine);

                    // start kfw02.sth
                    SalesLine2.SetRange("Document Type", "Sales Header"."Document Type");
                    SalesLine2.SetRange("Document No.", "Sales Header"."No.");
                    if SalesLine2.Find('-') then begin
                        repeat
                            if SalesLine2.Alternative <> SalesLine2.Alternative::" " then begin
                                SalesLine.TransferFields(SalesLine2);
                                SalesLine.Amount := 0;
                                SalesLine."Amount Including VAT" := 0;
                                SalesLine."Unit Price" := 0;
                                SalesLine."Line Amount" := 0;
                                SalesLine.Insert;
                            end;
                        until SalesLine2.Next = 0;
                    end;
                    // stop kfw02.sth

                    VATAmount := VATAmountLine.GetTotalVATAmount;
                    VATBaseAmount := VATAmountLine.GetTotalVATBase;
                    VATDiscountAmount :=
                      VATAmountLine.GetTotalVATDiscount("Sales Header"."Currency Code", "Sales Header"."Prices Including VAT");
                    TotalAmountInclVAT := VATAmountLine.GetTotalAmountInclVAT;
                    SalesLine.SetRange(Alternative);
                    if Number > 1 then begin
                        CopyText := Text003;
                        OutputNo += 1;
                    end;
                    CurrReport.PageNo := 1;

                    // start kfw05.MS, kfw09.MS
                    CarryAmount := 0;
                    CarryAmountBundle := 0;
                    // stop kfw05.MS, kfw09.MS

                    // Start KFW12.cmu, kfw015.tmi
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
                    // Stop KFW12.cmu, kfw015.tmi
                end;

                trigger OnPostDataItem()
                begin
                    if Print then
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
                "Sell-to Country": Text[50];
                _KFWLoc_: Boolean;
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
            begin
                // Start TKFW038.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW038.MFS

                // start TKFW12.MS
                if SalesLib.RunCalcPosNoInSalesLines("Sales Header", false) then begin
                    if Status = Status::Open then begin
                        SalesLib.RunCalcPosNoInSalesLines("Sales Header", true);
                        Commit;
                    end;
                end;
                // stop TKFW12.MS

                // start kfw06.MS, kfw10.MS
                SalesLib.CheckTotalStructureInSalesLine(
                  "Sales Header",
                  true);        // TRUE: Also check field Totaling in the lines

                if SalesSetup."Check Pos.-No. In Sales Lines" <> SalesSetup."Check Pos.-No. In Sales Lines"::" " then begin
                    SalesLib.CheckPosNoNotEmptyInSalesLine("Sales Header");
                end;
                // stop kfw06.MS, kfw10.MS

                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW027.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW027.tmi

                // start kfw02.ikr + kfw015.tmi
                // CompanyInfo.GET;
                // IF RespCenter.GET("Responsibility Center") THEN BEGIN
                //   FormatAddr.RespCenter(CompanyAddr,RespCenter);
                //   CompanyInfo."Phone No." := RespCenter."Phone No.";
                //   CompanyInfo."Fax No." := RespCenter."Fax No.";
                // END ELSE
                //   FormatAddr.Company(CompanyAddr,CompanyInfo);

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
                // stop kfw02.ikr + kfw015.tmi

                // start kfw017.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw017.tmi

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                // start kfw02.ikr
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
                if "Assigned User ID" = '' then begin
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin
                    if AssignedUser.Get("Assigned User ID") then begin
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

                // start kfw02.ikr
                // FormatAddr.SalesHeaderBillTo(CustAddr,"Sales Header");
                FormatAddr.SalesHeaderSellTo(CustAddr, "Sales Header");
                // stop kfw02.ikr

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


                if Country.Get("Sell-to Country/Region Code") then
                    "Sell-to Country" := Country.Name;

                ShowShippingAddr := FormatAddr.SalesHeaderShipTo(ShipToAddr, CustAddr, "Sales Header");

                // start kfw02.ikr
                // ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                ShowInvoiceAddr := false;
                // stop kfw02.ikr

                // start kfw02.ikr
                FormatAddr.SalesHeaderBillTo(InvoiceToAddr, "Sales Header");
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
                // stop kfw02.ikr

                // START ECM001.stw
                StartArchiveDocumentToECM("Sales Header");
                // STOP ECM001.stw

                if Print then begin
                    if ArchiveDocument then
                        ArchiveManagement.StoreSalesDocument("Sales Header", LogInteraction);

                    if LogInteraction then begin
                        CalcFields("No. of Archived Versions");
                        if "Bill-to Contact No." <> '' then
                            SegManagement.LogDocument(
                              1, "No.", "Doc. No. Occurrence",
                              "No. of Archived Versions", DATABASE::Contact, "Bill-to Contact No.",
                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.")
                        else
                            SegManagement.LogDocument(
                              1, "No.", "Doc. No. Occurrence",
                              "No. of Archived Versions", DATABASE::Customer, "Bill-to Customer No.",
                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                    end;
                end;
                Mark(true);
            end;

            trigger OnPostDataItem()
            var
                ToDo: Record "To-do";
            begin
                MarkedOnly := true;
                Commit;
                CurrReport.Language := GlobalLanguage;
                if Find('-') and ToDo.WritePermission then
                    if Print and (NoOfRecords = 1) then
                        if Confirm(Text007) then
                            CreateTask;
            end;

            trigger OnPreDataItem()
            begin
                NoOfRecords := Count;
                Print := Print or not CurrReport.Preview;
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
            // dach0001.begin
            // ArchiveDocument := SalesSetup."Archive Quotes and Orders";
            case SalesSetup."Archiving Sales Quote" of
                SalesSetup."Archiving Sales Quote"::Never:
                    ArchiveDocument := false;
                SalesSetup."Archiving Sales Quote"::Always:
                    ArchiveDocument := true;
            end;
            // dach0001.end
            LogInteraction := SegManagement.FindInteractTmplCode(1) <> '';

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
                    // start kfw015.tmi + kfw017.tmi
                    LogoPos := 1;
                    // stop kfw015.tmi + kfw017.tmi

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
        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // stop kfw017.tmi
    end;

    var
        Text000: Label 'Salesperson';
        Text001: Label 'Total %1';
        Text002: Label 'Total %1 Incl. VAT';
        Text003: Label 'COPY';
        Text004: Label 'Sales - Quote %1';
        Text005: Label 'Page %1';
        Text006: Label 'Total %1 Excl. VAT';
        GLSetup: Record "General Ledger Setup";
        ShipmentMethod: Record "Shipment Method";
        PaymentTerms: Record "Payment Terms";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        VATAmountLine: Record "VAT Amount Line" temporary;
        SalesLine: Record "Sales Line" temporary;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        RespCenter: Record "Responsibility Center";
        Language: Record Language;
        Country: Record "Country/Region";
        CurrExchRate: Record "Currency Exchange Rate";
        SalesCountPrinted: Codeunit "Sales-Printed";
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        ArchiveManagement: Codeunit ArchiveManagement;
        CustAddr: array[10] of Text[50];
        ShipToAddr: array[10] of Text[50];
        CompanyAddrLeft: array[10] of Text[50];
        SalesPurchPersonNameCaption: Text[30];
        YourVATNoCaption: Text[80];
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
        Text007: Label 'Do you want to create a follow-up to-do?';
        NoOfRecords: Integer;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        VATSpecLCY_HeaderCaption: Text[80];
        VALExchRate: Text[50];
        Text008: Label 'VAT Amount Specification in ';
        Text009: Label 'Local Currency';
        Text010: Label 'Exchange rate: %1/%2';
        OutputNo: Integer;
        Print: Boolean;
        [InDataSet]
        ArchiveDocumentEnable: Boolean;
        [InDataSet]
        LogInteractionEnable: Boolean;
        PhoneNoCaptionLbl: Label 'Phone No.';
        FaxNoCaptionLbl: Label 'Fax No.';
        CompanyInfo__Giro_No__CaptionLbl: Label 'Giro No.';
        CompanyInfo__Bank_Name_CaptionLbl: Label 'Bank';
        CompanyInfo__Bank_Account_No__CaptionLbl: Label 'Account No.';
        Sales_Header___Shipment_Date_CaptionLbl: Label 'Shipment Date';
        DocCaptionLbl: Label 'Sales - Quote';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        UnitPriceCaptionLbl: Label 'Unit Price';
        DiscountCaptionLbl: Label 'Disc. %';
        AmountCaptionLbl: Label 'Amount';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        ContinuedCaptionLbl: Label 'Continued';
        InvDiscountAmountCaptionLbl: Label 'Inv. Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';
        VATDiscountAmountCaptionLbl: Label 'Payment Discount on VAT';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        VATPercentCaptionLbl: Label 'VAT %';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VATAmountSpecificationCaptionLbl: Label 'VAT Amount Specification';
        LineAmountCaptionLbl: Label 'Line Amount';
        InvDiscountBaseAmountCaptionLbl: Label 'Inv. Disc. Base Amount';
        TotalCaptionLbl: Label 'Total';
        PaymentTerms_DescriptionCaptionLbl: Label 'Payment Terms';
        ShipmentMethod_DescriptionCaptionLbl: Label 'Shipment Method';
        _KFW_: Integer;
        ClerkNameCaption: Text[30];
        AssignedUser: Record "User Setup";
        Clerk_Name: Text[30];
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        SalesPurchPerson_PhoneNo: Text[30];
        SalesPurchPerson_Email: Text[80];
        CompanyAddrRight: array[10] of Text[50];
        ExtDocNoCaption: Text[30];
        SenderWindow: Text[80];
        PrintOnNotePaper: Boolean;
        ShipmentAddressCaption: Text[30];
        InvoiceToAddr: array[10] of Text[50];
        IsBundle: Boolean;
        BundleLevel: Integer;
        PrintTotalBundle: Boolean;
        ShowInvoiceAddr: Boolean;
        ResponsibilityCenter: Record "Responsibility Center";
        NoCrossRefSlash: Text[60];
        InvoiceAddressCaption: Text[30];
        C_KFW000: Label 'Clerk';
        C_KFW001: Label 'Your Order';
        C_KFW002: Label 'Shippingaddress';
        C_KFW003: Label 'Invoiceaddress';
        C_KFW004: Label '/';
        C_KFW005: Label 'Your Order';
        AltUnitPrice: Text[30];
        AltLineAmount: Text[30];
        SalesLine2: Record "Sales Line";
        C_KFW006: Label '(%1)';
        AutoformatManagement: Codeunit AutoFormatManagement;
        CarryAmount: Decimal;
        CarryAmountBundle: Decimal;
        GenLib: Codeunit "General Lib";
        SalesLib: Codeunit "Sales Lib";
        PricesInclVATtxt: Text[30];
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
        SalesHeaderRef: RecordRef;
        DocDateCaptionLbl: Label 'Date';
        CustVendNoCaptionLbl: Label 'Customer';
        EmailCaptionLbl: Label 'E-Mail';
        HomePageCaptionLbl: Label 'Home Page';
        QuoteValidUntilCaptionLbl: Label 'Quote Valid until';
        PositionCaptionLbl: Label 'Position';
        No_ExtNoCaptionLbl: Label 'No./External No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        UOMCaptionLbl: Label 'Unit of Measure';
        LogoPos: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Quote No.';
        JobNoCaptionLbl: Label 'Job No.';
        DocTextTranslation: Record "Document Text Translation";
        _ECMV_: Boolean;
        DocumentID: Text;
        _KVS_: Integer;
        SalesPurchPerson_FaxNo: Text[30];
        DocumentDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML;

    [Scope('Internal')]
    procedure InitializeRequest(NoOfCopiesFrom: Integer; ShowInternalInfoFrom: Boolean; ArchiveDocumentFrom: Boolean; LogInteractionFrom: Boolean; PrintFrom: Boolean)
    begin
        NoOfCopies := NoOfCopiesFrom;
        ShowInternalInfo := ShowInternalInfoFrom;
        ArchiveDocument := ArchiveDocumentFrom;
        LogInteraction := LogInteractionFrom;
        Print := PrintFrom;
    end;

    local procedure ForceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;

    local procedure _ECMF_()
    begin
    end;

    local procedure StartArchiveDocumentToECM(var SalesHeaderVar: Record "Sales Header")
    var
        Bridge: Codeunit ECMBridge;
        ECMManagement: Codeunit "ECM Management";
    begin
        // START ECM001.stw
        if not CurrReport.Preview and
           ECMManagement.ECMIsLicensed
        then begin
            if GuiAllowed then begin   //druck vom User?
                SalesHeaderVar."Unp. Document to archive ECM" := true;
                SalesHeaderVar.Modify;
            end else begin  //Druck aus JobQeue zur automatischen Archivierung der fluechtigen Belege
                DocumentID := Bridge.SetIndexFields(SalesHeaderVar.TableName, SalesHeaderVar.GetPosition(false), false, false, 0, '');
            end;
        end;
        // STOP ECM001.stw
    end;
}

