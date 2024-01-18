report 50214 "Purchase - Return Shipment HIS"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Modul : KUMAVISION Framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // MKL  Michael Kahlert
    // IKR  Ilona Kruck
    // STH  Sebastian Thies
    // MS   Matthias Schubert
    // TMI  Thomas Milz
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-05-17  MKL  01-02        Extended "VendAddr", "ShipToAddr", "CompanyAddr" dimensions from 8 to 11
    //                                   Added three new address fields in adress section
    // 02  2008-08-08  IKR  01-12        Redesign Report, Extended "PrintOnNotePaper" in Option Requestfilter, Modified Header
    //                 STH
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    //                                   - HeadlineText, FootLineText, Dimensionloop2: OnPredataitem
    //                                   - Used filter of the document text lines corrected
    // 04  2009-01-05  MS   01-12.KuQS05 Bugfixings in design
    //                                   - correction of printing first header or following headers
    // 05  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 06  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Return Shipment Line - OnAfterGetrecord)
    // 07  2011-03-28  GKU  01-12.05     Report Transformation Done for RTC(Code & Fields Added)
    // 08  2011-12-20  CMU  01-18.01     deaktivated Transfooter/-header in RDLC
    // 09  2012-03-27  NU   01-06.11     Print empty lines in HeaderText and FooterText
    // 10  2012-09-18  TMI  00-31.02     Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    // 11  2012-10-02  DDE  01-21        use KFW field 5048888 "Assigned UserID" instead Standard field 9000 "Assigned User ID"
    // 12  2013-06-10  TMI  KT131        Performance improved by new date item for static elements (Logo)
    // 13  2014-01-14  TMI  KT349        Fix issues with 2013R2 Report Upgrade
    // 14  2014-11-21  TMI  KT557        Report optimization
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
    // 15  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 016 2015-08-14  stw  867          Delete Name-4 Fields (ADdr Arrays from 11 to 10)
    // 017 2016-03-14  TMI  1107         Remove no longer required auxiliary fields/code in layout
    //                                   Sync PSA/Trd
    // 018 2016-05-13  dde  1179         ECM-Bridge
    // 019 2016-04-05  MFS  1157         Check SingleInstance for PrintOnNotePaper
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2020-06-09 stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/PurchaseReturnShipmentHIS.rdlc';

    Caption = 'Purchase - Return Shipment';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Return Shipment Header"; "Return Shipment Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Posted Return Shipment';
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
                    column(DestAddrBlock; ReportUtils.GetAddrBlockFromArray(ShipToAddr))
                    {
                    }
                    column(ShipToAddrBlock; ReportUtils.GetAddrBlockFromArray(BuyFromAddr))
                    {
                    }
                    column(InvoiceToAddrBlock; ReportUtils.GetAddrBlockFromArray(VendAddr))
                    {
                    }
                    column(ShipmentAddressCaption; BuyfromAddressText)
                    {
                    }
                    column(InvoiceAddressCaption; VendAddrText)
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
                    column(DocDate; Format("Return Shipment Header"."Document Date", 0, 4))
                    {
                    }
                    column(DocHeader_CustVendNo; "Return Shipment Header"."Pay-to Vendor No.")
                    {
                    }
                    column(DocHeader_ReturnOrderNo; "Return Shipment Header"."Return Order No.")
                    {
                    }
                    column(DocHeader_YourReference; "Return Shipment Header"."Your Reference")
                    {
                    }
                    column(DocHeader_VATRegistrationNo; "Return Shipment Header"."VAT Registration No.")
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
                        DataItemLinkReference = "Return Shipment Header";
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
                            // start kfw014.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocHeaderLine);
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Return Shipment Header"."No.", 0, 0));
                            // stop kfw014.tmi
                        end;
                    }
                    dataitem(HeaderDimension; "Integer")
                    {
                        DataItemLinkReference = "Return Shipment Header";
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
                            // start KFW022.tmi
                            if not DimSetEntry1.FindSet then
                                CurrReport.Break;
                            DimText := '';
                            repeat
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                else
                                    DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                            until DimSetEntry1.Next = 0;
                            // stop KFW022.tmi
                        end;
                    }
                    dataitem("Return Shipment Line"; "Return Shipment Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Return Shipment Header";
                        DataItemTableView = SORTING("Document No.", "Line No.");
                        column(DocLine_LineNo; "Return Shipment Line"."Line No.")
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
                                if not "Return Shipment Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw014.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, "Return Shipment Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Return Shipment Header"."No.", "Return Shipment Line"."Line No.", 0));
                                // stop kfw014.tmi
                            end;
                        }
                        dataitem(Standard; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(DocLine_PosNo; "Return Shipment Line"."Position No.")
                            {
                            }
                            column(DocLine_Description; "Return Shipment Line".Description)
                            {
                            }
                            column(DocLine_Description2; "Return Shipment Line"."Description 2")
                            {
                            }
                            column(DocLine_NoCrossRefSlash; NoCrossRefSlash)
                            {
                            }
                            column(DocLine_Quantity; "Return Shipment Line".Quantity)
                            {
                                DecimalPlaces = 0 : 2;
                            }
                            column(DocLine_UOM; "Return Shipment Line"."Unit of Measure")
                            {
                            }
                            column(DocLine_Number; Number)
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                // start kfw014.tmi
                                if not "Return Shipment Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                LineFormatString := DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), LineType, 0, "Return Shipment Line".Indentation - 1);
                                // stop kfw014.tmi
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
                                if not "Return Shipment Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;
                                // stop kfw03.MS

                                // start kfw014.tmi
                                LineFormatString := DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, "Return Shipment Line".Indentation - 1);
                                SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Return Shipment Header"."No.", "Return Shipment Line"."Line No.", 1));
                                // stop kfw014.tmi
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
                                if not "Return Shipment Line"."Print Line" then begin
                                    CurrReport.Break;
                                end;

                                // start kfw010.tmi
                                DimSetEntry2.SetRange("Dimension Set ID", "Return Shipment Line"."Dimension Set ID");
                                // stop kfw03.MS, kfw010.tmi
                                // start kfw022.tmi
                                if not DimSetEntry2.FindSet then
                                    CurrReport.Break;
                                DimText := '';
                                repeat
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                until DimSetEntry2.Next = 0;
                                // stop kfw022.tmi
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if (not ShowCorrectionLines) and Correction then
                                CurrReport.Skip;

                            // start kfw014.tmi
                            LineType := GetLineType("Return Shipment Line");
                            // not yet supported
                            //IF "Return Shipment Line"."Print Page Break" THEN
                            //  ForceNewPage;
                            // stop kfw014.tmi

                            // start KFW03.MS + kfw010.tmi
                            //DimSetEntry2.SETRANGE("Dimension Set ID","Dimension Set ID");
                            // stop kfw03.MS, kfw010.tmi

                            TypeInt := Type;

                            // start kfw02.ikr, kfw06.MS
                            if (Type = Type::"G/L Account") and (not ShowInternalInfo) then
                                "No." := '';

                            if Type = Type::Bundle then begin
                                IsBundle := true;
                                BundleLevel := Indentation;
                            end;

                            if ("Vendor Item No." <> '') then begin
                                NoCrossRefSlash :=
                                  GenLib.CalcNoCrossRefSlash(
                                    '', "No.", "Vendor Item No.", MaxStrLen(NoCrossRefSlash));
                            end else begin
                                NoCrossRefSlash :=
                                  GenLib.CalcNoCrossRefSlash(
                                    '', "No.", "Cross-Reference No.", MaxStrLen(NoCrossRefSlash));
                            end;
                            // stop kfw02.ikr, kfw06.MS

                            // start kfw014.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), 0);
                            // stop kfw014.tmi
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
                        DataItemLinkReference = "Return Shipment Header";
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
                            // start kfw014.tmi
                            LineFormatString := DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine);
                            SetRange(Number, 1, ReportUtils.FindTextBlocks(CurrReport.ObjectId(false), "Return Shipment Header"."No.", 0, 1));
                            // stop kfw014.tmi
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
                        ShptCountPrinted.Run("Return Shipment Header");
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
                Language: Record Language;
                _KFWLoc_: Boolean;
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
                ECMManagement: Codeunit "ECM Management";
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start KFW015.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW015.tmi

                // Start TKFW019.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW019.MFS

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
                    end; // DAKO++
                end;
                // stop kfw02.ikr + kfw010.tmi

                // start kfw012.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw012.tmi

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                // stop kfw02.ikr + kfw11.dde
                if "Purchaser Code" = '' then begin
                    Clear(SalesPurchPerson);
                    SalesPurchPersonNameCaption := '';
                end else begin
                    SalesPurchPerson.Get("Purchaser Code");
                    SalesPurchPersonNameCaption := Text000;
                end;

                if "Return Shipment Header"."Assigned UserID" = '' then begin
                    Clear(AssignedUser);
                    ClerkNameCaption := '';
                    Clerk_Name := '';
                end else begin
                    if AssignedUser.Get("Return Shipment Header"."Assigned UserID") then begin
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

                if "Return Shipment Header"."Return Order No." <> '' then begin
                    ExtDocNoCaption := C_KFW005;
                end else begin
                    ExtDocNoCaption := '';
                end;

                if "Your Reference" = '' then begin
                    YourReferenceCaption := '';
                end else begin
                    YourReferenceCaption := FieldCaption("Your Reference");
                end;

                if "VAT Registration No." = '' then
                    YourVATNoCaption := ''
                else
                    YourVATNoCaption := FieldCaption("VAT Registration No.");
                // stop kfw02.ikr + kfw11.dde

                // start kfw02.ikr
                // FormatAddr.PurchShptBuyFrom(ShipToAddr,"Return Shipment Header");
                FormatAddr.PurchShptBuyFrom(BuyFromAddr, "Return Shipment Header");
                FormatAddr.PurchShptShipTo(ShipToAddr, "Return Shipment Header");
                FormatAddr.PurchShptPayTo(VendAddr, "Return Shipment Header");
                FormatAddr.PurchShptShipTo(ShipToAddr2, "Return Shipment Header");

                ShowShippingAddr := false;
                ShowPayAddr := false;
                ShowBuyAddr := false;

                for i := 1 to ArrayLen(VendAddr) do
                    if BuyFromAddr[i] <> VendAddr[i] then
                        ShowPayAddr := true;

                for i := 1 to ArrayLen(ShipToAddr) do
                    if BuyFromAddr[i] <> ShipToAddr2[i] then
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

                if ShowBuyAddr then begin
                    BuyfromAddressText := C_KFW002;
                end else begin
                    BuyfromAddressText := '';
                    Clear(BuyFromAddr);
                end;

                if ShowPayAddr then begin
                    VendAddrText := C_KFW006;
                end else begin
                    VendAddrText := '';
                    Clear(VendAddr);
                end;
                // stop kfw02.ikr

                if LogInteraction then
                    if not CurrReport.Preview then
                        SegManagement.LogDocument(
                          21, "No.", 0, 0, DATABASE::Vendor, "Buy-from Vendor No.", "Purchaser Code", '', "Posting Description", '');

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
            LogInteraction := SegManagement.FindInteractTmplCode(21) <> '';
            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        // start kfw02.sth + kfw010.tmi + kfw012.tmi + kfw014.tmi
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
        // start kfw02.sth + kfw010.tmi + kfw012.tmi + kfw014.tmi
    end;

    var
        Text000: Label 'Purchaser';
        Text001: Label 'COPY';
        Text002: Label 'Purchase - Return Shipment %1';
        Text003: Label 'Page %1';
        CompanyInfo: Record "Company Information";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        RespCenter: Record "Responsibility Center";
        ShptCountPrinted: Codeunit "Return Shipment - Printed";
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        VendAddr: array[10] of Text[100];
        ShipToAddr: array[10] of Text[100];
        CompanyAddrLeft: array[10] of Text[100];
        SalesPurchPersonNameCaption: Text[30];
        YourReferenceCaption: Text[80];
        CopyText: Text[30];
        DimText: Text;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        MoreLines: Boolean;
        ShowCorrectionLines: Boolean;
        LogInteraction: Boolean;
        OutputNo: Integer;
        TypeInt: Integer;
        PayToVendorNo: Code[20];
        BuyFromVendorNo: Code[20];
        PayToCaption: Text[30];
        [InDataSet]
        LogInteractionEnable: Boolean;
        PhoneNoCaptionLbl: Label 'Phone No.';
        FaxNoCaptionLbl: Label 'Fax No.';
        CompanyInfoVATRegNoCaptionLbl: Label 'VAT Reg. No.';
        CompanyInfoGiroNoCaptionLbl: Label 'Giro No.';
        CompanyInfoBankNameCaptionLbl: Label 'Bank';
        CompanyInfoBankAccountNoCaptionLbl: Label 'Account No.';
        ReturnShipmentHeaderNoCaptionLbl: Label 'Shipment No.';
        HomePageCaptionLbl: Label 'Home Page';
        EmailCaptionLbl: Label 'E-Mail';
        DocDateCaptionLbl: Label 'Date';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        LineDim_CaptionLbl: Label 'Line Dimensions';
        _KFW_: Integer;
        GLSetup: Record "General Ledger Setup";
        SalesSetup: Record "Sales & Receivables Setup";
        CompanyInfoLeft: Record "Company Information";
        CompanyInfoCenter: Record "Company Information";
        CompanyInfoRight: Record "Company Information";
        AssignedUser: Record "User Setup";
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        ResponsibilityCenter: Record "Responsibility Center";
        YourVATNoCaption: Text[30];
        ClerkNameCaption: Text[50];
        Clerk_Name: Text[50];
        SalesPurchPerson_PhoneNo: Text[30];
        SalesPurchPerson_Email: Text[80];
        CompanyAddrRight: array[10] of Text[50];
        ExtDocNoCaption: Text[30];
        ShipmentAddressText: Text[30];
        ShipToAddr2: array[10] of Text[50];
        BuyfromAddressText: Text[30];
        VendAddrText: Text[30];
        NoCrossRefSlash: Text[60];
        SenderWindow: Text[80];
        BuyFromAddr: array[10] of Text[50];
        ShowPayAddr: Boolean;
        ShowBuyAddr: Boolean;
        PrintOnNotePaper: Boolean;
        IsBundle: Boolean;
        PrintTotalBundle: Boolean;
        ShowShippingAddr: Boolean;
        BundleLevel: Integer;
        i: Integer;
        C_KFW000: Label 'Clerk';
        C_KFW001: Label 'Your Order';
        C_KFW002: Label 'Order Address';
        C_KFW004: Label '/';
        C_KFW005: Label 'Return Order No.';
        C_KFW006: Label 'Billing Adress';
        GenLib: Codeunit "General Lib";
        CustVendNoCaptionLbl: Label 'Vendor';
        DocCaptionLbl: Label 'Return Shipment';
        ContinuedCaptionLbl: Label 'Continued';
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
        DocNoCaptionLbl: Label 'Shipment No.';
        DocTextTranslation: Record "Document Text Translation";
        DocumentID: Text;
        Bridge: Codeunit ECMBridge;
        GeneralLib: Codeunit "General Lib";

    [Scope('Internal')]
    procedure InitializeRequest(NewNoOfCopies: Decimal; NewShowInternalInfo: Boolean; NewShowCorrectionLines: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        ShowCorrectionLines := NewShowCorrectionLines;
        LogInteraction := NewLogInteraction;
    end;

    local procedure forceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;

    [Scope('Internal')]
    procedure GetLineType(LineRecPar: Record "Return Shipment Line") LineTypeRet: Integer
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

