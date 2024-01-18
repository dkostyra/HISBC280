report 50216 "HISSales - Return Receipt HIS"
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
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-05-17  MKL  01-02        Extended "CustAddr", "ShipToAddr", "CompanyAddr" dimensions from 8 to 11
    //                                   Added three new address fields in adress section
    // 02  2008-08-06  IKR  01-12        Redesign Report,
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, Dimensionloop2: OnPredataitem
    //                                   - Used filter of the document text lines corrected
    // 04  2009-01-05  MS   01-12.KuQS05 Bugfixings in design
    //                                   - correction of printing first header or following headers
    // 05  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 06  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Return Receipt Line - OnAfterGetrecord)
    // 07  2011-11-11  CMU  01-12.05     Transformation from CC layout to RDLC layout
    //                                   inserted textboxes in section for RDLC conformity
    // 08  2012-03-27  NU   01-06.11     Print empty lines in HeaderText and FooterText
    // 09  2012-09-18  TMI  00-31.02     Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    //                                   - Completed PrintOnNote functionality
    // 10  2012-10-02  DDE  01-21        use KFW field 5048888 "Assigned UserID" instead Standard field 9000 "Assigned User ID"
    // 11  2013-06-04  TMI  KT131        Performance improved by new date item for static elements (Logo)
    // 12  2014-01-14  TMI  KT349        Fix issues with 2013R2 Report Upgrade
    // 13  2014-11-25  TMI  KT557        Report optimization
    //                                   - Redesign MainTable and Dataitems used
    //                                   - Using unique naming of fields in Dataset
    //                                   - Integrate dynamic line format feature
    //                                   - Add possibility to force page break during printing MainTable
    //                                   - Summarize sections required for MainTable
    //                                   - layout improved
    //                                   - unique field names in header part of the dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to pass header fields only once per doc. copy
    // 14  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 015 2015-08-14  stw  867          Delete Name-4 Fields (ADdr Arrays from 11 to 10)
    // 016 2016-03-10  TMI  1107         Remove no longer required auxiliary fields/code in layout
    //                                   Sync Trd/PSA
    // 017 2016-04-05  MFS  1157         Check SingleInstance for PrintOnNotePaper
    // 018 2016-05-13  dde  1179         ECM-Bridge
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2020-06-09 stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/SalesReturnReceiptHIS.rdlc';

    Caption = 'Sales - Return Receipt';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Return Receipt Header"; "Return Receipt Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Return Receipt';
            column(DocType; 1)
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
                    column(InvoiceAddressCaption; InvoiceAddressCaption)
                    {
                    }
                    column(ShipmentAddressCaption; ShipmentAddressCaption)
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
                    column(DocDate; Format("Return Receipt Header"."Document Date", 0, 4))
                    {
                    }
                    column(DocHeader_CustVendNo; "Return Receipt Header"."Bill-to Customer No.")
                    {
                    }
                    column(DocHeader_ExtDocNo; "Return Receipt Header"."External Document No.")
                    {
                    }
                    column(DocHeader_YourReference; "Return Receipt Header"."Your Reference")
                    {
                    }
                    column(DocHeader_VATRegistrationNo; "Return Receipt Header"."VAT Registration No.")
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
                }
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(PageLoop_Number; Number)
                    {
                    }
                    dataitem(TextHeader; "Integer")
                    {
                        DataItemLinkReference = "Return Receipt Header";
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
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Return Receipt Header"."No.", 0, 0));
                            // stop kfw013.tmi
                        end;
                    }
                    dataitem(HeaderDimension; "Integer")
                    {
                        DataItemLinkReference = "Return Receipt Header";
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
                                    DimText := StrSubstNo(
                                      '%1 %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText :=
                                      StrSubstNo(
                                        '%1, %2 %3', DimText,
                                        DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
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
                    dataitem("Return Receipt Line"; "Return Receipt Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Return Receipt Header";
                        DataItemTableView = SORTING("Document No.", "Line No.");
                        column(DocLine_LineNo; "Line No.")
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
                        column(LineType; LineType)
                        {
                        }
                        column(LineFormatString; LineFormatString)
                        {
                        }
                        column(NewPageTrigger; NewPageTrigger)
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
                                if not "Return Receipt Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw013.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Return Receipt Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Return Receipt Header"."No.", "Return Receipt Line"."Line No.", 0));
                                // stop kfw013.tmi
                            end;
                        }
                        dataitem(Standard; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(DocLine_PosNo; "Return Receipt Line"."Position No.")
                            {
                            }
                            column(DocLine_Description; "Return Receipt Line".Description)
                            {
                            }
                            column(DocLine_Description2; "Return Receipt Line"."Description 2")
                            {
                            }
                            column(DocLine_NoCrossRefSlash; NoCrossRefSlash)
                            {
                            }
                            column(DocLine_Quantity; "Return Receipt Line".Quantity)
                            {
                                DecimalPlaces = 0 : 2;
                            }
                            column(DocLine_UOM; "Return Receipt Line"."Unit of Measure")
                            {
                            }
                            column(DocLine_Number; Number)
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                // start kfw013.tmi
                                if not "Return Receipt Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, 0, "Return Receipt Line".Indentation - 1);
                                // stop kfw013.tmi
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
                                if not "Return Receipt Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw013.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Return Receipt Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Return Receipt Header"."No.", "Return Receipt Line"."Line No.", 1));
                                // stop kfw013.tmi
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
                                        DimText := StrSubstNo(
                                          '%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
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

                                // start kfw03.MS + kfw009.tmi
                                if not "Return Receipt Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;

                                DimSetEntry2.SetRange("Dimension Set ID", "Return Receipt Line"."Dimension Set ID");
                                // stop kfw03.MS, kfw009.tmi
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if (not ShowCorrectionLines) and Correction then
                                CurrReport.Skip;

                            // start kfw013.tmi
                            LineType := getLineType("Return Receipt Line");
                            // PageBreak not yet supported
                            //IF "Return Receipt Line"."Print Page Break" THEN
                            //  ForceNewPage;
                            // stop kfw013.tmi


                            if (Type = Type::"G/L Account") and (not ShowInternalInfo) then
                                "No." := '';

                            // start kfw02.ikr, kfw06.MS, kfw013.tmi
                            NoCrossRefSlash :=
                              GenLib.CalcNoCrossRefSlash(
                                '', "No.", "Cross-Reference No.", MaxStrLen(NoCrossRefSlash));
                            // stop kfw02.ikr, kfw06.MS, kfw013.tmi
                            // start kfw013.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), 0, "Return Receipt Line".Indentation - 1);
                            // stop kfw013.tmi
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
                        DataItemLinkReference = "Return Receipt Header";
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
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Return Receipt Header"."No.", 0, 1));
                            // stop kfw013.tmi
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin

                    if Number > 1 then begin
                        CopyText := Text001;
                        OutputNo += 1;
                    end;
                    CurrReport.PageNo := 1;
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview then
                        RcptCountPrinted.Run("Return Receipt Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := 1 + Abs(NoOfCopies);
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                Language: Record Language;
                _KFWLoc_: Boolean;
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
                ECMManagement: Codeunit "ECM Management";
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW014.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW014.tmi

                // Start TKFW017.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW017.MFS

                // start kfw02.ikr + kfw009.tmi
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
                // stop kfw02.ikr + kfw009.tmi

                // start kfw011.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw011.tmi

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                // start kfw02.ikr + kfw10.dde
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

                if "Return Receipt Header"."Assigned UserID" = '' then begin
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin
                    if AssignedUser.Get("Return Receipt Header"."Assigned UserID") then begin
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

                if "Return Receipt Header"."External Document No." <> '' then begin
                    ExtDocNoCaption := C_KFW004;
                end else begin
                    ExtDocNoCaption := '';
                end;
                // stop kfw02.ikr + kfw10.dde

                if "Your Reference" = '' then
                    YourReferenceCaption := ''
                else
                    YourReferenceCaption := FieldCaption("Your Reference");

                if "VAT Registration No." = '' then
                    YourVATNoCaption := ''
                else
                    YourVATNoCaption := FieldCaption("VAT Registration No.");

                FormatAddr.SalesRcptShipTo(ShipToAddr, "Return Receipt Header");

                // start kfw02.ikr
                // FormatAddr.SalesRcptBillTo(CustAddr,"Return Receipt Header");
                FormatAddr.SalesRcptSellTo(CustAddr, "Return Receipt Header");
                FormatAddr.SalesRcptBillTo(InvoiceToAddr, ShipToAddr, "Return Receipt Header");
                // stop kfw02.ikr

                // start kfw02.ikr
                // ShowCustAddr := "Bill-to Customer No." <> "Sell-to Customer No.";
                // FOR i := 1 TO ARRAYLEN(CustAddr) DO
                //  IF CustAddr[i] <> ShipToAddr[i] THEN
                //    ShowCustAddr := TRUE;
                for i := 1 to ArrayLen(CustAddr) do begin
                    if CustAddr[i] <> ShipToAddr[i] then begin
                        ShowShipAddr := true;
                    end;
                end;
                if ShowShipAddr then begin
                    ShipmentAddressCaption := C_KFW005;
                end else begin
                    ShipmentAddressCaption := '';
                    Clear(ShipToAddr);
                end;

                for i := 1 to ArrayLen(CustAddr) do begin
                    if CustAddr[i] <> InvoiceToAddr[i] then begin
                        ShowInvoiceAddr := true;
                    end;
                end;
                if ShowInvoiceAddr then begin
                    InvoiceAddressCaption := C_KFW002;
                end else begin
                    InvoiceAddressCaption := '';
                    Clear(InvoiceToAddr);
                end;
                // stop kfw02.ikr

                if LogInteraction then
                    if not CurrReport.Preview then
                        SegManagement.LogDocument(
                          20, "No.", 0, 0, DATABASE::Customer, "Bill-to Customer No.", "Salesperson Code",
                          "Campaign No.", "Posting Description", '');

                // Start kfw018.dde
                if (not CurrReport.Preview) and (ECMManagement.ECMIsLicensed) and (not GuiAllowed) then begin
                    DocumentID := Bridge.SetIndexFields(TableName, GetPosition(false), false, false, 0, '');
                end;
                // Stop kfw018.dde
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
                    field(ShowCorrectionLines; ShowCorrectionLines)
                    {
                        Caption = 'Show Correction Lines';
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
            InitLogInteraction;
            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        SalesSetup.Get;

        // start kfw011.tmi,kfw013.tmi
        CompanyInfo.Get;
        LogoPos := 0;
        // stop kfw011.tmi

        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    // start kfw009.tmi + kfw011.tmi
                    LogoPos := 1;
                    // stop kfw009.tmi, kfw011.tmi
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    // start kfw009.tmi + kfw011.tmi
                    LogoPos := 2;
                    // stop kfw009.tmi, kfw011.tmi
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    // start kfw009.tmi + kfw011.tmi
                    LogoPos := 3;
                    // stop kfw009.tmi, kfw011.tmi,kfw013.tmi
                end;
        end;

        // start kfw011.tmi
        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // stop kfw011.tmi
    end;

    trigger OnPreReport()
    begin
        if not CurrReport.UseRequestPage then
            InitLogInteraction;
    end;

    var
        Text000: Label 'Salesperson';
        Text001: Label 'COPY';
        Text002: Label 'Sales - Return Receipt %1';
        Text003: Label 'Page %1';
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        RespCenter: Record "Responsibility Center";
        SalesSetup: Record "Sales & Receivables Setup";
        RcptCountPrinted: Codeunit "Return Receipt - Printed";
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        CustAddr: array[10] of Text[100];
        ShipToAddr: array[10] of Text[100];
        CompanyAddrLeft: array[10] of Text[100];
        SalesPurchPersonNameCaption: Text[20];
        YourReferenceCaption: Text[80];
        CopyText: Text[30];
        DimText: Text[120];
        OldDimText: Text[75];
        MoreLines: Boolean;
        ShowCustAddr: Boolean;
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        i: Integer;
        ShowCorrectionLines: Boolean;
        LogInteraction: Boolean;
        OutputNo: Integer;
        TypeInt: Integer;
        [InDataSet]
        LogInteractionEnable: Boolean;
        _KFW_: Integer;
        AssignedUser: Record "User Setup";
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        ResponsibilityCenter: Record "Responsibility Center";
        ReturnShipmentLine: Record "Return Shipment Line" temporary;
        ClerkNameCaption: Text[50];
        Clerk_Name: Text[50];
        SalesPurchPerson_PhoneNo: Text[30];
        SalesPurchPerson_Email: Text[80];
        CompanyAddrRight: array[10] of Text[50];
        ExtDocNoCaption: Text[30];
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
        C_KFW002: Label 'Invoiceaddress';
        C_KFW003: Label '/';
        C_KFW004: Label 'Your Order';
        ShipmentAddressCaption: Text[30];
        ShowShipAddr: Boolean;
        C_KFW005: Label 'Shipment Address';
        GenLib: Codeunit "General Lib";
        DocDateCaptionLbl: Label 'Date';
        PhoneNoCaptionLbl: Label 'Phone No.';
        FaxNoCaptionLbl: Label 'Fax No.';
        CustVendNoCaptionLbl: Label 'Customer';
        EmailCaptionLbl: Label 'E-Mail';
        HomePageCaptionLbl: Label 'Home Page';
        DocCaptionLbl: Label 'Reshipment';
        ContinuedCaptionLbl: Label 'Continued';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        PositionCaptionLbl: Label 'Position';
        No_ExtNoCaptionLbl: Label 'No./External No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        UOMCaptionLbl: Label 'Unit of Measur';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        LogoPos: Integer;
        LineFormatString: Text[250];
        DocLineFormatRec: Record "Document Line Format";
        NewPageTrigger: Integer;
        LineType: Option;
        ReportUtils: Codeunit "Report Utilities";
        DocNoCaptionLbl: Label 'Return Receipt No.';
        DocTextTranslation: Record "Document Text Translation";
        DocumentID: Text;
        Bridge: Codeunit ECMBridge;
        GeneralLib: Codeunit "General Lib";

    [Scope('Internal')]
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractTmplCode(20) <> '';
    end;

    [Scope('Internal')]
    procedure ForceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;

    local procedure getLineType(LineRecPar: Record "Return Receipt Line") LineTypeRet: Integer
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
            end;
        end;
    end;
}

