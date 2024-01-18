report 50213 "HISBlanket Purchase Order HIS"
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
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-05-17  MKL  01-02        Extended "VendAddr", "CompanyAddr", "ShipToAddr"  dimensions from 8 to 11
    //                                   Added three new address fields in adress section
    // 02  2008-08-08  IKR/STH  01-12    Redesign Report, Extended "PrintOnNotePaper" in Option Requestfilter, Modified Header
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, Dimensionloop2: OnPredataitem
    //                                   The report has now the following sections:
    //                                   - a section Transfooter of RoundLoop (to print a continue-amount)
    //                                   - some sections Footer (to print total-amounts incl. / excl. VAT)
    //                                     The total amounts will be calculated (see code in "Purchase Header","Copy loop","Round Loop")
    // 04  2008-12-12  MS   01-12.KuQS05 calculate the CarryAmount and print it in section TransHeader and TransFooter
    // 05  2009-01-05  MS   01-12.KuQS04 Bugfixing in design:
    //                                   - correction of printing first header or following headers
    // 06  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 07  2009-08-18  SM   01-12.KuQS10 Fix calculation of CarryAmount:
    //                 MS                - CopyLoop - OnAfterGetRecord
    //                                   - RoundLoop - OnAfterGetRecord
    //                                   - GLAccitemRessFACharge - OnAfterGetRecord,OnPostDataItem
    //                                   - SubtotalEnd-Subtl/BundBund - OnAfterGetRecord,OnPostDataItem
    // 08  2009-08-21  MS   01-12.KuQS11 call the Check of Subtotal-structure with an additional parameter:
    //                                   - Purchase Header - OnAfterGetRecord
    //                                   - OnInitReport
    // 09  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Roundloop - OnAfterGetrecord)
    // 10  2011-03-31  GKU  01-12.05     Report Transformation Done for RTC(Code & Fields Added)
    // 11  2011-07-15  MS   01-06.08     run calculation of Position No. in Purchase Lines at first before starting to print
    //                                   Note: this call contains finish with a COMMIT !
    //                                   - "Purchase Header" - OnAfterGetrecord
    // 12  2011-12-20  CMU  01-18.01     deaktivated Transfooter/-header in RDLC
    // 13  2012-03-27  NU   01-06.11     Print empty lines in HeaderText and FooterText
    // 14  2012-09-18  TMI  00-31.02     Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    // 15  2012-10-02  DDE  01-21        use KFW field 5048888 "Assigned UserID" instead Standard field 9000 "Assigned User ID"
    // 16  2013-06-10  TMI  KT131        Performance improved by new date item for static elements (Logo)
    // 17  2013-07-23  TMI  KT557        Redesign MainTable and Dataitems used
    //                                   - Using unique naming of fields in Dataset
    //                                   - Correct visibility on Description2 lines, when indent string is added
    //                                   - Corrected ouput order of Description 1 and 2
    //                                   - Corrected Visibility of empty lines
    //                                   - Ensure Description2 is shown for all linetypes, if filled
    // 18  2013-08-06  TMI  KT557        Sync Trade Code cleanup
    // 19  2014-07-07  TMI  428          Integrate dynamic line format feature
    //                                   Add possibility to force page break during printing MainTable
    //                                   Summarize sections required for MainTable
    //                                   Change printing of document text
    //                                   Report optimization
    //                                   - layout improved
    //                                   - unique field names in dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    // 20  2015-01-09  TMI  654          Fix visibility of Shipment/Invoice-Adress
    // 21  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 023 2016-02-04  NU   1072         Correct print of NNC_TotalExclVAT to NNC_TotalExclVAT2
    // 024 2016-02-10  wme  943          If sanction check is activated in setup, check that "Status" is "Released".
    //                                   Do not check "Status" on preview.
    // 025 2016-02-22  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 026 2016-04-04  MFS  1157         Check SingleInstance for PrintOnNotePaper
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
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2020-06-09 stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/BlanketPurchaseOrderHIS.rdlc';

    Caption = 'Blanket Purchase Order';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = SORTING("Document Type", "No.") WHERE("Document Type" = CONST("Blanket Order"));
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Blanket Purchase Order';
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
                    column(DestAddrBlock; ReportUtils.GetAddrBlockFromArray(VendAddr))
                    {
                    }
                    column(ShipToAddrBlock; ReportUtils.GetAddrBlockFromArray(ShipToAddr))
                    {
                    }
                    column(InvoiceToAddrBlock; ReportUtils.GetAddrBlockFromArray(BuyFromAddr))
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
                    column(FooterText_Right5; DocTextTranslation."Footer Text Right 5")
                    {
                    }
                    column(FooterText_Right6; DocTextTranslation."Footer Text Right 6")
                    {
                    }
                    column(FooterText_Right7; DocTextTranslation."Footer Text Right 7")
                    {
                    }
                    column(PageCaption; StrSubstNo(Text003, ''))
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
                    column(SalesPurchPerson_FaxNo; CompanyInfo."Fax No.")
                    {
                    }
                    column(SalesPurchPerson_Email; SalesPurchPerson_Email)
                    {
                    }
                    column(CompanyInfo_HomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(PriceIncVat; "Purchase Header"."Prices Including VAT")
                    {
                    }
                    column(VATPercentCaption; VATPercentCaptionLbl)
                    {
                    }
                    column(ShipmentAddressCaption; ShipmentAddressCaption)
                    {
                    }
                    column(InvoiceAddressCaption; InvoiceAddressCaption)
                    {
                    }
                    column(JobNoCaption; JobNoCaptionLbl)
                    {
                    }
                    column(DocHeader_JobNo; "Purchase Header"."Job No.")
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
                            // start kfw05.MS
                            FirstPage := false;
                            // stop kfw05.MS
                            // start kfw019.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocHeaderLine);
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", 0, 0));
                            // stop kfw019.tmi
                        end;
                    }
                    dataitem(HeaderDimension; "Integer")
                    {
                        DataItemLinkReference = "Purchase Header";
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(HeaderDim_Text; DimText)
                        {
                        }
                        column(HeaderDim_Number; Number)
                        {
                        }
                        column(HeaderDim_Caption; HeaderDim_CaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not DimSetEntry1.FindSet then
                                    CurrReport.Break;
                            end else
                                if not Continue then
                                    CurrReport.Break;

                            Clear(DimText);
                            Continue := false;
                            repeat
                                OldDimText := DimText;
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText :=
                                      StrSubstNo(
                                        '%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                                if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                    DimText := OldDimText;
                                    Continue := true;
                                    exit;
                                end;
                            until DimSetEntry1.Next = 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break;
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
                        column(DocLine_LineNo; "Purchase Line"."Line No.")
                        {
                        }
                        column(NNC_TotalExclVAT2; NNC_TotalExclVAT2)
                        {
                        }
                        column(NNC_TotalInclVAT2; NNC_TotalInclVAT2)
                        {
                        }
                        column(NNC_PmtDiscOnVAT; NNC_PmtDiscOnVAT)
                        {
                        }
                        column(NNC_TotalLCY; NNC_TotalLCY)
                        {
                        }
                        column(NNC_TotalExclVAT; NNC_TotalExclVAT)
                        {
                        }
                        column(NNC_PurchLineInvDiscAmt; NNC_PurchLineInvDiscAmt)
                        {
                        }
                        column(NNC_VatAmt2; NNC_VatAmt2)
                        {
                        }
                        column(NNC_TotalInclVAT; NNC_TotalInclVAT)
                        {
                        }
                        column(NNC_PurchLineLineAmt; NNC_PurchLineLineAmt)
                        {
                        }
                        column(NNC_VATAmt; NNC_VATAmt)
                        {
                        }
                        column(DocHeader_VAT_Base_Discount_; "Purchase Header"."VAT Base Discount %")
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
                        column(DocLine_Inv__Discount_Amount_; -PurchLine."Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Purchase Line"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(DocLine_Line_Amount_; PurchLine."Line Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalText; TotalText)
                        {
                        }
                        column(DocLine_Line_Amount__DocLine_Inv__Discount_Amount_; PurchLine."Line Amount" - PurchLine."Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Purchase Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalExclVATText; TotalExclVATText)
                        {
                        }
                        column(VATAmountLine_VATAmountText; VATAmountLine.VATAmountText)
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
                        column(DocLine_Line_Amount__DocLine_Inv__Discount_Amount__VATAmount; PurchLine."Line Amount" - PurchLine."Inv. Discount Amount" + VATAmount)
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
                        column(ShipmentDateCaption; ShipmentDateCaptionLbl)
                        {
                        }
                        column(DiscountCaption; DiscountCaptionLbl)
                        {
                        }
                        column(AmountCaption; AmountCaptionLbl)
                        {
                        }
                        column(DirectUnitCostCaption; DirectUnitCostCaptionLbl)
                        {
                        }
                        column(InvDiscountAmountCaption; InvDiscountAmountCaptionLbl)
                        {
                        }
                        column(SubtotalCaption; SubtotalCaptionLbl)
                        {
                        }
                        column(VATDiscountAmountCaption; VATDiscountAmountCaptionLbl)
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
                                if not "Purchase Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw019.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Purchase Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", "Purchase Line"."Line No.", 0));
                                // stop kfw019.tmi
                            end;
                        }
                        dataitem(Standard; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(DocLine_PosNo; "Purchase Line"."Position No.")
                            {
                            }
                            column(DocLine_NoCrossRefSlash; NoCrossRefSlash)
                            {
                            }
                            column(DocLine_Description; "Purchase Line".Description)
                            {
                            }
                            column(DocLine_Description2; "Purchase Line"."Description 2")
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
                            column(DocLine_ExpectedReceiptDate; Format("Purchase Line"."Expected Receipt Date"))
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

                            trigger OnAfterGetRecord()
                            begin
                                // start kfw019.tmi
                                if ("Purchase Line".Type = "Purchase Line".Type::Bundle) or
                                  ("Purchase Line".Type = "Purchase Line".Type::Subtotal)
                                then begin
                                    "Purchase Line".Subtotal := 0;
                                end;
                                // stop kfw019.tmi
                            end;

                            trigger OnPostDataItem()
                            begin
                                // start kfw019.tmi
                                if LineType = DocLineFormatRec."Line Type"::StandardLine then
                                    CarryAmount := CarryAmount + "Purchase Line"."Line Amount";

                                if ("Purchase Line".Type = "Purchase Line".Type::"End-Subtotal/Bundle")
                                then begin
                                    CarryAmount := CarryAmount + CarryAmountBundle;
                                    CarryAmountBundle := 0;
                                end;
                                // stop kfw019.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw019.tmi
                                if not "Purchase Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, "Purchase Line"."Font Style", "Purchase Line".Indentation - 1);
                                // stop kfw019.tmi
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

                                // start kfw019.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Purchase Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", "Purchase Line"."Line No.", 1));
                                // stop kfw019.tmi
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
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText :=
                                          StrSubstNo(
                                            '%1; %2 - %3', DimText,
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

                                // stop kfw03.MS, kfw014.tmi
                                if not "Purchase Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;

                                DimSetEntry2.SetRange("Dimension Set ID", "Purchase Line"."Dimension Set ID");
                                // stop kfw03.MS, kfw014.tmi
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                PurchLine.Find('-')
                            else
                                PurchLine.Next;
                            "Purchase Line" := PurchLine;

                            // start kfw019.tmi
                            LineType := ReportUtils.GetPurchLineType("Purchase Line");
                            if "Purchase Line"."Print Page Break" then
                                ForceNewPage;
                            // stop kfw019.tmi

                            if ("Purchase Line".Type = "Purchase Line".Type::"G/L Account") and (not ShowInternalInfo) then
                                "Purchase Line"."No." := '';

                            // start kfw02.ikr, kfw09.MS + KFW07.sm
                            if "Purchase Line".Type = "Purchase Line".Type::Bundle then begin
                                IsBundle := true;
                                BundleLevel := "Purchase Line".Indentation;
                            end;

                            if ("Purchase Line".Type = "Purchase Line".Type::"End-Subtotal/Bundle") then begin   // KFW07.sm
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

                            // start kfw019.tmi
                            if ("Purchase Line"."Vendor Item No." <> '') then begin
                                NoCrossRefSlash :=
                                  GenLib.CalcNoCrossRefSlash(
                                    '', "Purchase Line"."No.", "Purchase Line"."Vendor Item No.", MaxStrLen(NoCrossRefSlash));
                            end else begin
                                NoCrossRefSlash :=
                                  GenLib.CalcNoCrossRefSlash(
                                    '', "Purchase Line"."No.", "Purchase Line"."Cross-Reference No.", MaxStrLen(NoCrossRefSlash));
                            end;
                            // stop kfw02.ikr, kfw09.MS + KFW07.sm,kfw019.tmi

                            // start kfw03.MS + kfw014.tmi
                            //DimSetEntry2.SETRANGE("Dimension Set ID","Purchase Line"."Dimension Set ID");
                            // stop kfw03.MS, kfw014.tmi

                            // Start KFW-10.GKU, kfw014.tmi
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
                            // Stop KFW-10.GKU, kfw014.tmi

                            // start kfw019.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), 0, "Purchase Line".Indentation - 1);
                            // stop kfw019.tmi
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

                            // start kfw03.MS
                            CurrReport.CreateTotals(PurchLine."Line Amount", PurchLine."Inv. Discount Amount");
                            // stop kfw03.MS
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
                            // start kfw019.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", 0, 1));
                            // stop kfw019.tmi
                        end;
                    }
                    dataitem(Total; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(ShipmentMethod_Description; ShipmentMethod.Description)
                        {
                        }
                        column(ShipmentMethod_DescriptionCaption; ShipmentMethod_DescriptionCaptionLbl)
                        {
                        }
                        column(Total_Number; Number)
                        {
                        }
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    // start kfw02.ikr
                    FirstPage := true;
                    // stop kfw02.ikr

                    Clear(PurchLine);
                    Clear(PurchPost);
                    PurchLine.DeleteAll;
                    PurchPost.GetPurchLines("Purchase Header", PurchLine, 0);

                    // start kfw03.MS
                    VATAmountLine.DeleteAll;
                    PurchLine.CalcVATAmountLines(0, "Purchase Header", PurchLine, VATAmountLine);
                    PurchLine.UpdateVATOnLines(0, "Purchase Header", PurchLine, VATAmountLine);
                    VATAmount := VATAmountLine.GetTotalVATAmount;
                    VATBaseAmount := VATAmountLine.GetTotalVATBase;
                    VATDiscountAmount :=
                      VATAmountLine.GetTotalVATDiscount("Purchase Header"."Currency Code", "Purchase Header"."Prices Including VAT");
                    TotalAmountInclVAT := VATAmountLine.GetTotalAmountInclVAT;
                    // stop kfw03.MS

                    if Number > 1 then begin
                        CopyText := Text001;
                        OutputNo += 1;
                    end;
                    CurrReport.PageNo := 1;

                    // start kfw04.MS, kfw07.MS
                    CarryAmount := 0;
                    CarryAmountBundle := 0;
                    // stop kfw04.MS, kfw07.MS

                    // Start KFW-10.GKU, kfw014.tmi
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
                    // Stop KFW-10.GKU, kfw014.tmi
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview then
                        PurchCountPrinted.Run("Purchase Header");
                end;

                trigger OnPreDataItem()
                begin
                    OutputNo := 1;

                    NoOfLoops := Abs(NoOfCopies) + 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            var
                _KFWLoc_: Boolean;
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
            begin
                // Start KFW024.wme
                //IF PurchSetup."Sanction Check" AND (NOT CurrReport.PREVIEW) THEN BEGIN
                //  TESTFIELD(Status,Status::Released);
                //END;
                // Stop KFW024.wme

                // Start TKFW026.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW026.MFS

                // start TKFW11.MS
                if PurchLib.RunCalcPosNoInPurchLines("Purchase Header", false) then begin
                    if Status = Status::Open then begin
                        PurchLib.RunCalcPosNoInPurchLines("Purchase Header", true);
                        Commit;
                    end;
                end;
                // stop TKFW11.MS

                // start kfw08.MS
                PurchLib.CheckTotalStructureInPurchLine(
                  "Purchase Header",
                  true);        // TRUE: Also check field Totaling in the lines

                if PurchSetup."Check Pos.-No. In Purch. Lines" <> PurchSetup."Check Pos.-No. In Purch. Lines"::" " then begin
                    PurchLib.CheckPosNoNotEmptyInPurchLine("Purchase Header");
                end;
                // stop kfw08.MS

                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW021.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW021.tmi

                // start kfw02.ikr + kfw014.tmi
                // CompanyInfo.Get;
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
                    if SalesSetup."Print Resp.-Center Addr." then begin  // DAKO++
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
                    end;  // DAKO++
                end;
                // stop kfw02.ikr + kfw014.tmi

                // start kfw016.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw016.tmi

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                // start kfw02.ikr + kfw15.dde
                //IF "Purchaser Code" = '' THEN BEGIN
                //  SalesPurchPerson.INIT;
                //  SalesPurchPersonNameCaption := '';
                //END ELSE BEGIN
                //  SalesPurchPerson.GET("Purchaser Code");
                //  SalesPurchPersonNameCaption := Text000
                //END;

                if "Purchaser Code" = '' then begin
                    Clear(SalesPurchPerson);
                    SalesPurchPersonNameCaption := '';
                end else begin
                    SalesPurchPerson.Get("Purchaser Code");
                    SalesPurchPersonNameCaption := Text000;
                end;

                // Start kfw15.dde + PSA001.stw
                //IF "Purchase Header"."Assigned User ID" = '' THEN BEGIN
                if "Assigned User ID" = '' then begin
                    // Stop kfw15.dde + PSA001.stw
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin
                    // Start kfw15.dde + PSA001.stw
                    //IF AssignedUser.GET("Purchase Header"."Assigned User ID") THEN BEGIN
                    if AssignedUser.Get("Assigned User ID") then begin
                        // Stop kfw15.dde + PSA001.stw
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
                // stop kfw02.ikr + kfw15.dde

                if "Your Reference" = '' then
                    YourReferenceCaption := ''
                else
                    YourReferenceCaption := FieldCaption("Your Reference");
                if "VAT Registration No." = '' then
                    YourVATNoCaption := ''
                else
                    YourVATNoCaption := FieldCaption("VAT Registration No.");

                // start kfw03.MS
                if "Currency Code" = '' then begin
                    GLSetup.TestField("LCY Code");
                    TotalText := StrSubstNo(C_KFW011, GLSetup."LCY Code");
                    TotalInclVATText := StrSubstNo(C_KFW012, GLSetup."LCY Code");
                    TotalExclVATText := StrSubstNo(C_KFW016, GLSetup."LCY Code");
                end else begin
                    TotalText := StrSubstNo(C_KFW011, "Currency Code");
                    TotalInclVATText := StrSubstNo(C_KFW012, "Currency Code");
                    TotalExclVATText := StrSubstNo(C_KFW016, "Currency Code");
                end;
                // stop kfw03.MS

                if "Shipment Method Code" = '' then
                    ShipmentMethod.Init
                else begin
                    ShipmentMethod.Get("Shipment Method Code");
                    ShipmentMethod.TranslateDescription(ShipmentMethod, "Language Code");
                end;

                FormatAddr.PurchHeaderPayTo(VendAddr, "Purchase Header");
                FormatAddr.PurchHeaderShipTo(ShipToAddr, "Purchase Header");
                FormatAddr.PurchHeaderBuyFrom(BuyFromAddr, "Purchase Header");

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

                // dach0002.begin
                // IF LogInteraction THEN
                //   IF NOT CurrReport.PREVIEW THEN
                //     SegManagement.LogDocument(
                //       12,"No.",0,0,DATABASE::Vendor,"Pay-to Vendor No.","Purchaser Code",'',"Posting Description",'');
                if not CurrReport.Preview then begin
                    if ArchiveDocument then
                        ArchiveManagement.StorePurchDocument("Purchase Header", LogInteraction);
                    if LogInteraction then
                        SegManagement.LogDocument(
                          12, "No.", 0, 0, DATABASE::Vendor, "Pay-to Vendor No.", "Purchaser Code", '', "Posting Description", '');
                end;
                // dach0002.end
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
                            // dach0001.begin
                            if not ArchiveDocument then
                                LogInteraction := false;
                            // dach0001.end
                        end;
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

            // dach0002.begin
            // // dach0001.begin
            // ArchiveDocument := ArchiveManagement.PurchaseDocArchiveGranule;
            // // dach0001.end
            ArchiveDocument := PurchSetup."Archiving Blanket Purch. Order";
            // dach0002.end
            LogInteraction := SegManagement.FindInteractTmplCode(12) <> '';
            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        // start kfw02.ikr + kfw014.tmi + kfw016.tmi + kfw019.tmi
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
        // stop kfw02.ikr + kfw014.tmi + kfw016.tmi + kfw019.tmi

        // dach0001.begin
        PurchSetup.Get
        // dach0001.end
    end;

    var
        Text000: Label 'Purchaser';
        Text001: Label 'COPY';
        Text002: Label 'Blanket Purchase Order %1';
        Text003: Label 'Page %1';
        Item: Record Item;
        FA: Record "Fixed Asset";
        ShipmentMethod: Record "Shipment Method";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        PurchLine: Record "Purchase Line" temporary;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        RespCenter: Record "Responsibility Center";
        Language: Record Language;
        PurchCountPrinted: Codeunit "Purch.Header-Printed";
        PurchPost: Codeunit "Purch.-Post";
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        VendAddr: array[10] of Text[100];
        ShipToAddr: array[10] of Text[100];
        CompanyAddrLeft: array[10] of Text[100];
        SalesPurchPersonNameCaption: Text[30];
        YourVATNoCaption: Text[80];
        YourReferenceCaption: Text[80];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        DimText: Text[120];
        OldDimText: Text[75];
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        LogInteraction: Boolean;
        OutputNo: Integer;
        PurchSetup: Record "Purchases & Payables Setup";
        ArchiveManagement: Codeunit ArchiveManagement;
        ArchiveDocument: Boolean;
        [InDataSet]
        LogInteractionEnable: Boolean;
        PhoneNoCaptionLbl: Label 'Phone No.';
        FaxNoCaptionLbl: Label 'Fax No.';
        CompanyInfo__VAT_Registration_No__CaptionLbl: Label 'VAT Reg. No.';
        CompanyInfo__Giro_No__CaptionLbl: Label 'Giro No.';
        CompanyInfo__Bank_Name_CaptionLbl: Label 'Bank';
        CompanyInfo__Bank_Account_No__CaptionLbl: Label 'Account No.';
        Expected_DateCaptionLbl: Label 'Expected Date';
        PageCaptionLbl: Label 'Page';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        ShipmentMethod_DescriptionCaptionLbl: Label 'Shipment Method';
        _KFW_: Integer;
        GLSetup: Record "General Ledger Setup";
        SalesSetup: Record "Sales & Receivables Setup";
        AssignedUser: Record "User Setup";
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        ResponsibilityCenter: Record "Responsibility Center";
        VATAmountLine: Record "VAT Amount Line" temporary;
        ClerkNameCaption: Text[50];
        Clerk_Name: Text[50];
        SalesPurchPerson_PhoneNo: Text[30];
        SalesPurchPerson_Email: Text[80];
        CompanyAddrRight: array[10] of Text[50];
        ExtDocNoCaption: Text[30];
        ShipmentAddressCaption: Text[30];
        InvoiceAddressCaption: Text[30];
        NoCrossRefSlash: Text[60];
        SenderWindow: Text[80];
        BuyFromAddr: array[10] of Text[50];
        TotalText: Text[50];
        TotalInclVATText: Text[50];
        TotalExclVATText: Text[50];
        ShowBuyAddr: Boolean;
        PrintOnNotePaper: Boolean;
        FirstPage: Boolean;
        IsBundle: Boolean;
        PrintTotalBundle: Boolean;
        ShowShippingAddr: Boolean;
        BundleLevel: Integer;
        i: Integer;
        C_KFW000: Label 'Clerk';
        C_KFW001: Label 'Your Order';
        C_KFW002: Label 'Our Shippingaddress';
        C_KFW004: Label '/';
        C_KFW005: Label 'Your Order';
        C_KFW006: Label 'Order Adress';
        C_KFW011: Label 'Total %1';
        C_KFW012: Label 'Total %1 Incl. VAT';
        C_KFW016: Label 'Total %1 Excl. VAT';
        VATAmount: Decimal;
        VATBaseAmount: Decimal;
        VATDiscountAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        CarryAmount: Decimal;
        CarryAmountBundle: Decimal;
        PurchProc: Codeunit "Purchase Subscribers KFW";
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
        CustVendNoCaptionLbl: Label 'Vendor';
        EmailCaptionLbl: Label 'E-Mail';
        HomePageCaptionLbl: Label 'Home Page';
        DocCaptionLbl: Label 'Blanket Purchase Order';
        PositionCaptionLbl: Label 'Position';
        No_ExtNoCaptionLbl: Label 'No./External No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        UOMCaptionLbl: Label 'Unit of Measure';
        ShipmentDateCaptionLbl: Label 'Ship. Date';
        DiscountCaptionLbl: Label 'Disc. %';
        VATPercentCaptionLbl: Label 'VAT %';
        AmountCaptionLbl: Label 'Amount';
        DirectUnitCostCaptionLbl: Label 'Unit Price';
        ContinuedCaptionLbl: Label 'Continued';
        InvDiscountAmountCaptionLbl: Label 'Inv. Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';
        VATDiscountAmountCaptionLbl: Label 'Payment Discount on VAT';
        LogoPos: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Purch. Order No.';
        JobNoCaptionLbl: Label 'Job No.';
        DocTextTranslation: Record "Document Text Translation";

    [Scope('Internal')]
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
    end;

    local procedure _KFWF_()
    begin
    end;

    [Scope('Internal')]
    procedure ForceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;
}

