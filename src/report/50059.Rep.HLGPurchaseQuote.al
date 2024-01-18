report 50059 "HISHLG Purchase - Quote"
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
    // MS   Matthias Schubert
    // CMU  Christoph Maute
    // TMI  Thomas Milz
    // stw  Stephan Weidmann
    // WME  Walter Melchior
    // ---------------------------------------------------------------
    // No. Date        DEV      ToDo     Description
    // ---------------------------------------------------------------
    // 01  2007-05-17  MKL      01-02    Extended "VendAddr", "CompanyAddr", "ShipToAddr"  dimensions from 8 to 11
    //                                   Added three new address fields in adress section
    // 02  2008-07-31  IKR/STH  01-12    Redesign Report, Extended "PrintOnNotePaper" in Option Requestfilter, Modified Header
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, Dimensionloop2: OnPredataitem
    //                                   - Used filter of the document text lines corrected
    // 04  2008-12-17  MS   01-06.01     checking the Subtotal-structure in the Purch. Lines integrated in "Purch. Header" OnAfterGetRecord
    //                                   checking the field "Position No." of the lines in "Purchase Header" OnAfterGetRecord
    // 05  2009-01-05  MS   01-12.KuQS04 Bugfixing in design:
    //                                   - correction of printing first header or following headers
    // 06  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 07  2009-08-21  MS   01-12.KuQS11 call the Check of Subtotal-structure with an additional parameter:
    //                                   - Purchase Header - OnAfterGetRecord
    // 08  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Roundloop - OnAfterGetrecord)
    // 09  2011-04-28  CMU  01-12.05     Transformation from CC layout to RDLC layout
    //                                   inserted some hidden fields (red framed) in section for rtc conformity
    // 10  2011-07-15  MS   01-06.08     run calculation of Position No. in Purchase Lines at first before starting to print
    //                                   Note: this call contains finish with a COMMIT !
    //                                   - "Purchase Header" - OnAfterGetrecord
    // 11  2011-11-14  CMU  01-12.05     added DateFormat for "Purchase Line.Expected Receipt"
    //                                   modified grouping in RDLC
    // 12  2012-03-27  NU   01-06.11     Print empty lines in HeaderText and FooterText
    // 13  2012-09-18  TMI  00-31.02     Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    // 14  2012-10-02  DDE  01-21        use KFW field 5048888 "Assigned UserID" instead Standard field 9000 "Assigned User ID"
    // 15  2013-06-24  TMI  KT131        Performance improved by new date item for static elements (Logo)
    // 16  2013-07-23  TMI  KT557        Redesign MainTable and Dataitems used
    //                                   - Using unique naming of fields in Dataset
    //                                   - Correct visibility on Description2 lines, when indent string is added
    //                                   - Corrected ouput order of Description 1 and 2
    //                                   - Corrected Visibility of empty lines
    //                                   - Ensure Description2 is shown for all linetypes, if filled
    // 17  2013-08-06  TMI  KT557        Sync Trade Code cleanup
    // 18  2013-09-27  TMI  305          Integrate dynamic line format feature
    //                                   Add possibility to force page break during printing MainTable
    //                                   Summarize sections required for MainTable
    // 19  2013-12-12  TMI  360          Change printing of document text
    // 20  2014-07-03  TMI  428          Report optimization
    //                                   - layout improved
    //                                   - unique field names in dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    // 21  2015-01-09  TMI  654          Fix visibility of ShipmentAdress
    // 22  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 023 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 024 2015-11-04  TMI  765          Cleanup 2015
    // 026 2016-02-10  wme  943          If sanction check is activated in setup, check that "Status" is "Released".
    //                                   Do not check "Status" on preview.
    // 027 2016-02-22  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 028 2016-04-04  MFS  1157         Check SingleInstance for PrintOnNotePaper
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
    RDLCLayout = './src/layout/HLGPurchaseQuote.rdlc';

    Caption = 'Purchase - Quote';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = SORTING("Document Type", "No.") WHERE("Document Type" = CONST(Quote));
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Purchase Quote';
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
                    column(MobileNoCaptionLbl; MobileNoCaptionLbl)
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
                    column(SalesPurchPerson_MobileNo; SalesPurchPerson."Mobile No.")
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
                    column(PricesInclVATtxt; PricesInclVATtxt)
                    {
                    }
                    column(DocHeader_VAT_Base_Discount_; "Purchase Header"."VAT Base Discount %")
                    {
                    }
                    column(PriceIncVat; "Purchase Header"."Prices Including VAT")
                    {
                    }
                    column(ShipmentAddressCaption; ShipmentAddressCaption)
                    {
                    }
                    column(JobNoCaption; JobNoCaptionLbl)
                    {
                    }
                    column(DocHeader_JobNo; "Purchase Header"."Job No.")
                    {
                        OptionCaption = 'Project No.';
                    }
                    column(DocHeader_BidDeadline; Format("Purchase Header"."Bid Deadline", 0, 4))
                    {
                    }
                    column(DocHeader_BidDeadline_Lbl; "Purchase Header".FieldCaption("Bid Deadline"))
                    {
                    }
                    column(HeaderText1; tHeader1)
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
                            // start kfw018.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocHeaderLine);
                            // stop kfw018.tmi
                            // start kfw023.tmi
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", 0, 0));
                            // stop kfw023.tmi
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

                            // start kfw024.tmi
                            if not DimSetEntry1.FindSet then
                                CurrReport.Break;
                            DimText := '';
                            repeat
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                            until DimSetEntry1.Next = 0;
                            // stop kfw024.tmi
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
                        column(NNC_PmtDiscOnVAT; NNC_PmtDiscOnVAT)
                        {
                        }
                        column(NNC_TotalInclVAT; NNC_TotalInclVAT)
                        {
                        }
                        column(NNC_TotalExclVAT; NNC_TotalExclVAT)
                        {
                        }
                        column(NNC_TotalLCY; NNC_TotalLCY)
                        {
                        }
                        column(NNC_PurchaseLineInvDiscAmt; NNC_PurchaseLineInvDiscAmt)
                        {
                        }
                        column(NNC_VatAmt2; NNC_VatAmt2)
                        {
                        }
                        column(NNC_PurhcaseLineLineAmt; NNC_PurchaseLineLineAmt)
                        {
                        }
                        column(NNC_VATAmt; NNC_VATAmt)
                        {
                        }
                        column(DocLine_LineNo; "Purchase Line"."Line No.")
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
                        column(ShipmentDateCaption; ShipmentDateCaptionLbl)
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

                                // start kfw018.tmi,kfw019.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Purchase Line".Indentation - 1);
                                // stop kfw018.tmi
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
                            column(DocLine_ExpectedReceiptDate; Format("Purchase Line"."Expected Receipt Date", 0, 1))
                            {
                            }
                            column(DocLine_Number; Number)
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
                            end;

                            trigger OnPreDataItem()
                            begin
                                // start kfw018.tmi
                                if not "Purchase Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // start kfw019.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, "Purchase Line"."Font Style", "Purchase Line".Indentation - 1);
                                // stop kfw018.tmi,kvs019.tmi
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

                                // start kfw018.tmi,kfw019.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Purchase Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Purchase Header"."No.", "Purchase Line"."Line No.", 1));
                                // stop kfw018.tmi,kfw019.tmi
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

                                // start kfw024.tmi
                                if not DimSetEntry2.FindSet then
                                    CurrReport.Break;
                                DimText := '';
                                repeat
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                until DimSetEntry2.Next = 0;
                                // stop kfw024.tmi
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                PurchLine.Find('-')
                            else
                                PurchLine.Next;
                            "Purchase Line" := PurchLine;

                            // start kfw018.tmi,kfw019.tmi
                            LineType := ReportUtils.GetPurchLineType("Purchase Line");
                            if "Purchase Line"."Print Page Break" then
                                ForceNewPage;
                            // stop kfw018.tmi,kfw019.tmi

                            // start kfw02.sth
                            if ("Purchase Line".Type = "Purchase Line".Type::"G/L Account") and (not ShowInternalInfo) then
                                "Purchase Line"."No." := '';

                            if "Purchase Line".Type = "Purchase Line".Type::Bundle then begin
                                IsBundle := true;
                                BundleLevel := "Purchase Line".Indentation;
                            end;

                            "Purchase Line".CalcFields(Subtotal);
                            if ("Purchase Line".Type = "Purchase Line".Type::"End-Subtotal/Bundle") and ("Purchase Line".Indentation = BundleLevel) then begin
                                IsBundle := false;
                            end;

                            if IsBundle and ("Purchase Line".Type <> "Purchase Line".Type::"End-Subtotal/Bundle") then begin
                                "Purchase Line"."Direct Unit Cost" := 0;
                                "Purchase Line"."Line Discount %" := 0;
                                "Purchase Line".Amount := 0;
                                "Purchase Line"."VAT %" := 0;
                                "Purchase Line"."Line Amount" := 0;
                            end;
                            // stop kfw02.sth
                            // HIS.DAKO-del++
                            /*
                            // start kfw02.ikr, kfw08.MS, start kfw019.tmi
                            IF ("Purchase Line"."Vendor Item No." <> '') THEN BEGIN
                              NoCrossRefSlash :=
                                GenLib.CalcNoCrossRefSlash(
                                  '', "Purchase Line"."No.", "Purchase Line"."Vendor Item No.", MAXSTRLEN(NoCrossRefSlash));
                            END ELSE BEGIN
                              NoCrossRefSlash :=
                                GenLib.CalcNoCrossRefSlash(
                                  '', "Purchase Line"."No.", "Purchase Line"."Cross-Reference No.", MAXSTRLEN(NoCrossRefSlash));
                            END;
                            // stop kfw02.ikr, kfw08.MS,kfw019.tmi
                            */
                            //HIS.DAKO-del--
                            // HIS.DAKO++
                            NoCrossRefSlash := "Purchase Line"."Vendor Item No.";
                            // HIS.DAKO--

                            DimSetEntry2.SetRange("Dimension Set ID", "Purchase Line"."Dimension Set ID");

                            // start kfw018.tmi,kfw019.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), 0, "Purchase Line".Indentation - 1);
                            // stop kfw018.tmi,kfw019.tmi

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
                            // start kfw018.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            // stop kfw018.tmi
                            // start kfw019.tmi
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
                    Clear(PurchLine);
                    Clear(PurchPost);
                    PurchLine.DeleteAll;
                    PurchPost.GetPurchLines("Purchase Header", PurchLine, 0);

                    if Number > 1 then begin
                        CopyText := Text001;
                        OutputNo += 1;
                    end;
                    CurrReport.PageNo := 1;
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
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                _KFWLoc_: Boolean;
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
            begin
                // Start KFW026.wme
                //IF PurchSetup."Sanction Check" AND (NOT CurrReport.PREVIEW) THEN BEGIN
                //  TESTFIELD(Status,Status::Released);
                //END;
                // Stop KFW026.wme

                // Start TKFW028.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW028.MFS

                // start TKFW10.MS
                if PurchLib.RunCalcPosNoInPurchLines("Purchase Header", false) then begin
                    if Status = Status::Open then begin
                        PurchLib.RunCalcPosNoInPurchLines("Purchase Header", true);
                        Commit;
                    end;
                end;
                // stop TKFW10.MS

                // start kfw04.MS, kfw07.MS
                PurchLib.CheckTotalStructureInPurchLine(
                  "Purchase Header",
                  true);        // TRUE: Also check field Totaling in the lines

                if PurchSetup."Check Pos.-No. In Purch. Lines" = PurchSetup."Check Pos.-No. In Purch. Lines"::check then begin
                    PurchLib.CheckPosNoNotEmptyInPurchLine("Purchase Header");
                end;
                // stop kfw04.MS, kfw07.MS

                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW022.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW022.tmi

                // start kfw02.sth + kfw013.tmi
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
                // stop kfw02.sth + kfw013.tmi
                // DAKO++
                tHeader1 := StrSubstNo(HeaderReferenceText1, "Purchase Header"."No.", "Purchase Header"."Job No.");
                // DAKO--
                // start kfw015.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw015.tmi

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                // start kfw02.sth + kfw14.dde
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
                    // HIS.DAKO++
                    SalesPurchPerson_PhoneNo := SalesPurchPerson."Phone No.";
                    SalesPurchPerson_Email := SalesPurchPerson."E-Mail";
                    // HIS.DAKO--
                end;

                // Start kfw14.dde + PSA001.stw
                //IF "Purchase Header"."Assigned User ID" = '' THEN BEGIN

                if "Assigned User ID" = '' then begin
                    // Stop kfw14.dde + PSA001.stw
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin
                    // Start kfw14.dde + PSA001.stw
                    //IF AssignedUser.GET("Purchase Header"."Assigned User ID") THEN BEGIN
                    if AssignedUser.Get("Assigned User ID") then begin
                        // Stop kfw14.dde + PSA001.stw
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
                // stop kfw02.ikr + kfw14.dde

                if "VAT Registration No." = '' then
                    YourVATNoCaption := ''
                else
                    YourVATNoCaption := FieldCaption("VAT Registration No.");

                // start kfw02.sth
                //FormatAddr.PurchHeaderPayTo(VendAddr,"Purchase Header");
                FormatAddr.PurchHeaderBuyFrom(VendAddr, "Purchase Header");
                // stop kfw02.sth

                if "Shipment Method Code" = '' then
                    ShipmentMethod.Init
                else begin
                    ShipmentMethod.Get("Shipment Method Code");
                    ShipmentMethod.TranslateDescription(ShipmentMethod, "Language Code");
                end;

                FormatAddr.PurchHeaderShipTo(ShipToAddr, "Purchase Header");

                // start kfw02.sth
                ShowShippingAddr := false;
                // stop kfw02.sth

                // start kfw02.ikr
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
                // HIS.DAKO++
                if ("Purchase Header"."Ship-to Address" = '') and ("Purchase Header"."Ship-to Name" = '') then
                    ShowShippingAddr := false;
                // HIS.DAKO--
                if ShowShippingAddr then begin
                    ShipmentAddressCaption := C_KFW002;
                end else begin
                    ShipmentAddressCaption := '';
                    Clear(ShipToAddr);
                end;
                // stop kfw02.ikr

                if not CurrReport.Preview then begin
                    if ArchiveDocument then
                        ArchiveManagement.StorePurchDocument("Purchase Header", LogInteraction);

                    if LogInteraction then begin
                        CalcFields("No. of Archived Versions");
                        SegManagement.LogDocument(
                          11, "No.", "Doc. No. Occurrence", "No. of Archived Versions", DATABASE::Vendor, "Pay-to Vendor No.",
                          "Purchaser Code", '', "Posting Description", '');
                    end;
                end;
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
            // ArchiveDocument := PurchSetup."Archive Quotes and Orders";
            case PurchSetup."Archiving Purchase Quote" of
                PurchSetup."Archiving Purchase Quote"::Never:
                    ArchiveDocument := false;
                PurchSetup."Archiving Purchase Quote"::Always:
                    ArchiveDocument := true;
            end;
            // dach0001.end
            LogInteraction := SegManagement.FindInteractTmplCode(11) <> '';

            LogInteractionEnable := LogInteraction;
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
        // start kfw02.sth + kfw013.tmi + kfw015.tmi + kfw020.tmi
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
        // stop kfw02.sth  + kfw013.tmi + kfw015.tmi + kfw020.tmi
    end;

    var
        Text000: Label 'Purchaser';
        Text001: Label 'COPY';
        Text002: Label 'Purchase - Quote %1';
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
        PurchSetup: Record "Purchases & Payables Setup";
        PurchCountPrinted: Codeunit "Purch.Header-Printed";
        PurchPost: Codeunit "Purch.-Post";
        SegManagement: Codeunit SegManagement;
        ArchiveManagement: Codeunit ArchiveManagement;
        VendAddr: array[10] of Text[50];
        ShipToAddr: array[10] of Text[50];
        CompanyAddrLeft: array[10] of Text[50];
        SalesPurchPersonNameCaption: Text[30];
        YourVATNoCaption: Text[80];
        YourReferenceCaption: Text[80];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        FormatAddr: Codeunit "Format Address";
        DimText: Text;
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        ArchiveDocument: Boolean;
        LogInteraction: Boolean;
        OutputNo: Integer;
        [InDataSet]
        ArchiveDocumentEnable: Boolean;
        [InDataSet]
        LogInteractionEnable: Boolean;
        _KFW_: Boolean;
        GLSetup: Record "General Ledger Setup";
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
        NoCrossRefSlash: Text[60];
        SenderWindow: Text[80];
        PrintOnNotePaper: Boolean;
        IsBundle: Boolean;
        PrintTotalBundle: Boolean;
        ShowShippingAddr: Boolean;
        BundleLevel: Integer;
        Text005: Label 'Page %1';
        C_KFW000: Label 'Clerk';
        C_KFW001: Label 'Your Order';
        C_KFW002: Label 'Shippingaddress';
        C_KFW004: Label '/';
        C_KFW005: Label 'Your Order';
        i: Integer;
        PurchProc: Codeunit "Purchase Subscribers KFW";
        GenLib: Codeunit "General Lib";
        PurchLib: Codeunit "Purchase Lib";
        PricesInclVATtxt: Text[30];
        NNC_TotalLCY: Decimal;
        NNC_TotalExclVAT: Decimal;
        NNC_VATAmt: Decimal;
        NNC_TotalInclVAT: Decimal;
        NNC_PmtDiscOnVAT: Decimal;
        NNC_TotalInclVAT2: Decimal;
        NNC_VatAmt2: Decimal;
        NNC_TotalExclVAT2: Decimal;
        NNC_PurchaseLineLineAmt: Decimal;
        NNC_PurchaseLineInvDiscAmt: Decimal;
        DocDateCaptionLbl: Label 'Date';
        PhoneNoCaptionLbl: Label 'Phone No.';
        FaxNoCaptionLbl: Label 'Fax No.';
        MobileNoCaptionLbl: Label 'Mobile No.';
        CustVendNoCaptionLbl: Label 'Customer';
        EmailCaptionLbl: Label 'E-Mail';
        HomePageCaptionLbl: Label 'Home Page';
        DocCaptionLbl: Label 'Quote';
        ContinuedCaptionLbl: Label 'Continued';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        PositionCaptionLbl: Label 'Position';
        No_ExtNoCaptionLbl: Label 'No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        UOMCaptionLbl: Label 'Unit of Measur';
        ShipmentDateCaptionLbl: Label 'Shipmentdate';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        ShipmentMethod_DescriptionCaptionLbl: Label 'Shipment Method';
        LogoPos: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Quote No.';
        DocTextTranslation: Record "Document Text Translation";
        _PSA_: Boolean;
        JobNoCaptionLbl: Label 'Job No.';
        HeaderReferenceText1: Label 'Quote No.: %1 / %2';
        tHeader1: Text[100];
        DocumentDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML;

    [Scope('Internal')]
    procedure IntializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewArchiveDocument: Boolean; NewLogInteraction: Boolean)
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
}

