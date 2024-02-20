report 50084 "HIS Unposted Job - Shipment"

{
    ApplicationArea = All;
    Caption = 'HIS Unposted Job - Shipment';
    // ToDo : Check if Object still needed
    /*
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Job - Shipment
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // dde  Daniel Detzel
    // mr   Michael Romano
    // rd
    // stw  Stephan Weidmann
    // tmi  Thomas Milz
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 00  2002-10-02  mr                created
    // 01  2006-05-02  mr   ST7-0236     MultiLanguage for Codeunit
    // 02  2008-11-18  mr                ReqFilterHeading changed in DataItem Internal JobOrderHeader
    // 03  2008-10-14  rd   3144         removed unused variables.
    // 03  2009-04-21  mr                New Type 3 (Comment Line),
    //                                   Print Address Fields 9 + 10
    // 04  2009-09-14  rd   3234         Positioning added in the report
    // 05  2009-09-29  rd   3244         Printing Texts  Header + Fooetr
    // 06  2010-11-15  mr                Adaption to KFW
    // 07  2011-03-17  mr   3350         Item Tracking Information
    // 08  2012-06-22  dde  44           RDLC created
    // 009 2012-07-10  stw  49           Dimensionsmanagement of NAV2013 with DimensionSet
    // 010 2012-09-18  TMI  PA0038758    Merged Nav7 Changes
    //                                   - using new dimension handling
    //                                   - removed duplicated and unused fields and captions
    //                                   - synchronized overall Document Layout (Size and Margins)
    //                                   - normalized HeaderInfo-Values to be able to use a general Header/Footer Section
    //                                   - defined and integrated general Header/Footer Section
    //                                   - changed/syncronized variable/label naming to improve traceability and reusability
    // 011 2013-06-23  tmi  131          Performance improved by new date item for static elements (Logo)
    // 012 2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 013 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 014 2016-06-16  stw  1122         Delete Obsolete IS-Service Tier Code
    //
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-09-13  nu      174          Layoutadaption
    // 002 2020-06-09  stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HISUnpostedJobShipment.rdlc';

    Caption = 'Unposted Job - Shipment';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Job Document Header"; "KVSPSAJob Document Header")
        {
            DataItemTableView = SORTING("Document Type", "No.");
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Job Shipment';
            column(DocType; "Document Type")
            {
            }
            column(DocHeader_No; "No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(DocHeader_Sell_to_Customer_No__; "Job Document Header"."Sell-to Customer No.")
                    {
                    }
                    column(PageNo; StrSubstNo(Text003, Format(CurrReport.PageNo)))
                    {
                    }
                    column(DocDate; Format("Job Document Header"."Document Date", 0, 4))
                    {
                    }
                    column(CompanyInfo__Home_Page_; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfo__E_Mail_; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfo__Fax_No__; CompanyInfo."Fax No.")
                    {
                    }
                    column(CompanyInfo__Phone_No__; CompanyInfo."Phone No.")
                    {
                    }
                    column(DocHeader_NoPL; "Job Document Header"."No.")
                    {
                    }
                    column(CompanyAddrLeft6; CompanyAddrLeft[6])
                    {
                    }
                    column(CompanyAddrLeft5; CompanyAddrLeft[5])
                    {
                    }
                    column(CopyText; CopyText)
                    {
                    }
                    column(CompanyAddrLeft4; CompanyAddrLeft[4])
                    {
                    }
                    column(ShipToAddr7; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr8; ShipToAddr[8])
                    {
                    }
                    column(ShipToAddr6; ShipToAddr[6])
                    {
                    }
                    column(ShipToAddr5; ShipToAddr[5])
                    {
                    }
                    column(ShipToAddr4; ShipToAddr[4])
                    {
                    }
                    column(ShipToAddr3; ShipToAddr[3])
                    {
                    }
                    column(ShipToAddr2; ShipToAddr[2])
                    {
                    }
                    column(CompanyAddrLeft3; CompanyAddrLeft[3])
                    {
                    }
                    column(ShipToAddr1; ShipToAddr[1])
                    {
                    }
                    column(CompanyAddrLeft2; CompanyAddrLeft[2])
                    {
                    }
                    column(SenderWindow; SenderWindow)
                    {
                    }
                    column(CompanyAddrLeft1; CompanyAddrLeft[1])
                    {
                    }
                    column(CompanyAddrRight1; CompanyAddrRight[1])
                    {
                    }
                    column(CompanyAddrRight2; CompanyAddrRight[2])
                    {
                    }
                    column(CompanyAddrRight3; CompanyAddrRight[3])
                    {
                    }
                    column(CompanyAddrRight4; CompanyAddrRight[4])
                    {
                    }
                    column(CompanyAddrRight5; CompanyAddrRight[5])
                    {
                    }
                    column(CompanyAddrRight6; CompanyAddrRight[6])
                    {
                    }
                    column(CompanyInfoLeft_Picture; CompanyInfoLeft.Picture)
                    {
                    }
                    column(CompanyInfoCenter_Picture; CompanyInfoCenter.Picture)
                    {
                    }
                    column(CompanyInfoRight_Picture; CompanyInfoRight.Picture)
                    {
                    }
                    column(DocHeader_Job_No__; "Job Document Header"."Job No.")
                    {
                    }
                    column(ShipToAddr10; ShipToAddr[10])
                    {
                    }
                    column(ShipToAddr9; ShipToAddr[9])
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(PrintOnNotePaper; Format(PrintOnNotePaper))
                    {
                    }
                    column(PrintOnNote; Format(PrintOnNotePaper))
                    {
                    }
                    column(NoOfCopies; NoOfCopies)
                    {
                    }
                    column(SalesPersonText; SalesPersonText)
                    {
                    }
                    column(ManagementText2; ManagementText[2])
                    {
                    }
                    column(ManagementText1; ManagementText[1])
                    {
                    }
                    column(CompanyInfo__VAT_Registration_No__; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfo__Bank_Name_; CompanyInfo."Bank Name")
                    {
                    }
                    column(CompanyInfo__Bank_Branch_No__; CompanyInfo."Bank Branch No.")
                    {
                    }
                    column(CompanyInfo__Bank_Account_No__; CompanyInfo."Bank Account No.")
                    {
                    }
                    column(CustomerCaption; CustomerCaptionLbl)
                    {
                    }
                    column(DocDateCaption; DocDateCaptionLbl)
                    {
                    }
                    column(CompanyInfo__Home_Page_Caption; CompanyInfo__Home_Page_CaptionLbl)
                    {
                    }
                    column(CompanyInfo__E_Mail_Caption; CompanyInfo__E_Mail_CaptionLbl)
                    {
                    }
                    column(CompanyInfo__Fax_No__Caption; CompanyInfo__Fax_No__CaptionLbl)
                    {
                    }
                    column(CompanyInfo__Phone_No__Caption; CompanyInfo__Phone_No__CaptionLbl)
                    {
                    }
                    column(DocCaption; DocCaption)
                    {
                    }
                    column(DocHeader_Job_No__Caption; "Job Document Header".FieldCaption("Job No."))
                    {
                    }
                    column(PageCaption; PageCaptionLbl)
                    {
                    }
                    column(CommercialRegisterCaption; CommercialRegisterCaptionLbl)
                    {
                    }
                    column(ManagementCaption; ManagementCaptionLbl)
                    {
                    }
                    column(BankDetailCaptionCaption; BankDetailCaptionCaptionLbl)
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
                    column(FooterText_Left5; DocTextTranslation."HISFooter Text Left 5")
                    {
                    }
                    column(FooterText_Left6; DocTextTranslation."HISFooter Text Left 6")
                    {
                    }
                    column(FooterText_Left7; DocTextTranslation."HISFooter Text Left 7")
                    {
                    }
                    column(FooterText_Center1; DocTextTranslation."HISFooter Text Center 1")
                    {
                    }
                    column(FooterText_Center2; DocTextTranslation."HISFooter Text Center 2")
                    {
                    }
                    column(FooterText_Center3; DocTextTranslation."HISFooter Text Center 3")
                    {
                    }
                    column(FooterText_Center4; DocTextTranslation."HISFooter Text Center 4")
                    {
                    }
                    column(FooterText_Center5; DocTextTranslation."HISFooter Text Center 5")
                    {
                    }
                    column(FooterText_Center6; DocTextTranslation."HISFooter Text Center 6")
                    {
                    }
                    column(FooterText_Center7; DocTextTranslation."HISFooter Text Center 7")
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
                    column(FooterText_Right5; DocTextTranslation."HISFooter Text Right 5")
                    {
                    }
                    column(FooterText_Right6; DocTextTranslation."HISFooter Text Right 6")
                    {
                    }
                    column(FooterText_Right7; DocTextTranslation."HISFooter Text Right 7")
                    {
                    }
                    column(PageLoop_Number; Number)
                    {
                    }
                    column(ContinuedCaption; ContinuedCaptionLbl)
                    {
                    }
                    column(IndividualFieldCaption1_Job; Job."HISIndividual Field Caption 1")
                    {
                    }
                    column(IndividualFieldValue1_Job; Job."HISIndividual Field Value 1")
                    {
                    }
                    column(IndividualFieldCaption2_Job; Job."HISIndividual Field Caption 2")
                    {
                    }
                    column(IndividualFieldValue2_Job; Job."HISIndividual Field Value 2")
                    {
                    }
                    column(IndividualFieldCaption3_Job; Job."HISIndividual Field Caption 3")
                    {
                    }
                    column(IndividualFieldValue3_Job; Job."HISIndividual Field Value 3")
                    {
                    }
                    column(IndividualFieldCaption4_Job; Job."HISIndividual Field Caption 4")
                    {
                    }
                    column(IndividualFieldValue4_Job; Job."HISIndividual Field Value 4")
                    {
                    }
                    column(IndividualFieldCaption5_Job; Job."HISIndividual Field Caption 5")
                    {
                    }
                    column(IndividualFieldValue5_Job; Job."HISIndividual Field Value 5")
                    {
                    }
                    column(IndividualFieldCaption6_Job; Job."HISIndividual Field Caption 6")
                    {
                    }
                    column(IndividualFieldValue6_Job; Job."HISIndividual Field Value 6")
                    {
                    }
                    column(C_KVS_OrderNo_Caption; C_KVS_OrderNo_CaptionLbl)
                    {
                    }
                    column(C_KVS_Performance_Caption; C_KVS_Performance_CaptionLbl)
                    {
                    }
                    column(C_KVS_Vendor_Caption; C_KVS_Vendor_CaptionLbl)
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(C_KVS_PlaceOfPerformance_Caption; C_KVS_PlaceOfPerformance_CaptionLbl)
                    {
                    }
                    column(PlaceOfPerformance; PlaceOfPerformance)
                    {
                    }
                    column(TypeOfPrint; TypeOfPrint)
                    {
                    }
                    dataitem(Headertext; "KVSPSAJob Document Text")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("No.");
                        DataItemLinkReference = "Job Document Header";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", Position, "Line No.") WHERE(Position = CONST("Beginning Text"), "Job Document" = CONST(true), "Document Line No." = CONST(0));
                        column(Headertext_Text; Text)
                        {
                        }
                        column(Headertext_Document_Type; "Document Type")
                        {
                        }
                        column(Headertext_No_; "No.")
                        {
                        }
                        column(Headertext_Document_Line_No_; "Document Line No.")
                        {
                        }
                        column(Headertext_Type; Position)
                        {
                        }
                        column(Headertext_Line_No_; "Line No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            //start psa05.rd
                            if not Headertext."Job Document" then
                                CurrReport.Skip;
                            //stop psa05.rd
                        end;
                    }
                    dataitem(DimensionLoop1; "Integer")
                    {
                        DataItemLinkReference = "Job Document Header";
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(DimText; DimText)
                        {
                        }
                        column(DimensionLoop1_Number; DimensionLoop1.Number)
                        {
                        }
                        column(HeaderDimCaption; HeaderDimCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                // START PSA009.stw
                                if not DimensionSetEntry.Find('-') then
                                    // STOP PSA009.stw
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
                                      // START PSA009.stw
                                      '%1 - %2', DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code")
                                // STOP PSA009.stw
                                else
                                    DimText :=
                                      StrSubstNo(
                                        '%1; %2 - %3', DimText,
                                        // START PSA009.stw
                                        DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code");
                                // STOP PSA009.stw
                                if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                    DimText := OldDimText;
                                    Continue := true;
                                    exit;
                                end;
                            // START PSA009.stw
                            until DimensionSetEntry.Next = 0;
                            // STOP PSA009.stw
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break;

                            // START PSA009.stw
                            if "Job Document Header"."Dimension Set ID" = 0 then begin
                                CurrReport.Break;
                            end;
                            DimensionSetEntry.Reset;
                            DimensionSetEntry.SetRange("Dimension Set ID", "Job Document Header"."Dimension Set ID");
                            // STOP PSA009.stw
                        end;
                    }
                    dataitem("Job Document Line"; "KVSPSAJob Document Line")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                        DataItemLinkReference = "Job Document Header";
                        DataItemTableView = SORTING("Document Type", "Document No.", "Line No.");
                        column(EinheitCaption; EinheitCaptionLbl)
                        {
                        }
                        column(BeschreibungCaption; BeschreibungCaptionLbl)
                        {
                        }
                        column(Nr_Caption; Nr_CaptionLbl)
                        {
                        }
                        column(OrderQtyCaption; OrderQtyCaptionLbl)
                        {
                        }
                        column(ShippingQtyCaption; ShippingQtyCaptionLbl)
                        {
                        }
                        column(WorkPackageCaption; WorkPackageCaptionLbl)
                        {
                        }
                        column(PositionCaption; PositionCaptionLbl)
                        {
                        }
                        column(Job_Document_Line_Document_Type; "Document Type")
                        {
                        }
                        column(Job_Document_Line_Document_No_; "Document No.")
                        {
                        }
                        column(Job_Document_Line_Line_No_; "Line No.")
                        {
                        }
                        dataitem(Header2Text; "KVSPSAJob Document Text")
                        {
                            DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("Document No."), "Document Line No." = FIELD("Line No.");
                            DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", Position, "Line No.") WHERE(Position = CONST("Beginning Text"), "Job Document" = CONST(true));
                            column(Header2Text_Text; Text)
                            {
                            }
                            column(Header2Text_Document_Type; "Document Type")
                            {
                            }
                            column(Header2Text_No_; "No.")
                            {
                            }
                            column(Header2Text_Document_Line_No_; "Document Line No.")
                            {
                            }
                            column(Header2Text_Type; Position)
                            {
                            }
                            column(Header2Text_Line_No_; "Line No.")
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                //start psa05.rd
                                if not Header2Text."Job Document" then
                                    CurrReport.Skip;
                                //stop psa05.rd
                            end;
                        }
                        dataitem(OutputHeading; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputHeading_Description; "Job Document Line".Description)
                            {
                            }
                            column(PrintOutputHeading; PrintOutputHeading)
                            {
                            }
                            column(OutputHeading_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa04.rd
                                if "Job Document Line".Type <> "Job Document Line".Type::Heading then
                                    CurrReport.Break;
                                //stop psa04.rd

                                // Start psa08.dde, psa010.tmi
                                PrintOutputHeading := true;
                                // Stop psa08.dde, psa010.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa08.dde, psa010.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa08.dde, psa010.tmi
                            end;
                        }
                        dataitem(OutputBeginTotal; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputBeginTotal_Description; "Job Document Line".Description)
                            {
                            }
                            column(OutputBeginTotal_PosNo; "Job Document Line"."Position No.")
                            {
                            }
                            column(PrintOutputBeginTotal; PrintOutputBeginTotal)
                            {
                            }
                            column(OutputBeginTotal_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa04.rd
                                if "Job Document Line".Type <> "Job Document Line".Type::"Begin-Total" then
                                    CurrReport.Break;
                                //stop psa04.rd

                                // Start psa08.dde, psa010.tmi
                                PrintOutputBeginTotal := true;
                                // Stop psa08.dde, psa010.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa08.dde, psa010.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa08.dde, psa010.tmi
                            end;
                        }
                        dataitem(OutputGLAccount; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputGLAccount_UnitOfMeasure; "Job Document Line"."Unit of Measure")
                            {
                            }
                            column(OutputGLAccount_Description; "Job Document Line".Description)
                            {
                            }
                            column(OutputGLAccount_No; "Job Document Line"."No.")
                            {
                            }
                            column(OutputGLAccount_Quantity; "Job Document Line".Quantity)
                            {
                            }
                            column(OutputGLAccount_QtyToPerform; "Job Document Line"."Quantity to perform")
                            {
                            }
                            column(OutputGLAccount_WPCode; "Job Document Line"."Work Package Code")
                            {
                            }
                            column(OutputGLAccount_InvType; Format("Job Document Line"."KVSPSAInvoicing Type"))
                            {
                            }
                            column(OutputGLAccount_PosNo; "Job Document Line"."Position No.")
                            {
                            }
                            column(PrintOutputGLAccount; PrintOutputGLAccount)
                            {
                            }
                            column(OutputGLAccount_Number; Number)
                            {
                            }
                            column(OutputGLAccount_Description2; "Job Document Line"."Description 2")
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start kpl00.mb
                                if ("Job Document Line".Type <> "Job Document Line".Type::"G/L Account") then
                                    CurrReport.Break;
                                //stop kpl00.mb

                                // Start psa08.dde, psa010.tmi
                                PrintOutputGLAccount := true;
                                // Stop psa08.dde, psa010.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa08.dde, psa010.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa08.dde, psa010.tmi
                            end;
                        }
                        dataitem(OutputItem; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputItem_Description; "Job Document Line".Description)
                            {
                            }
                            column(OutputItem_No; "Job Document Line"."No.")
                            {
                            }
                            column(OutputItem_UnitOfMeasure; "Job Document Line"."Unit of Measure")
                            {
                            }
                            column(OutputItem_Quantity; "Job Document Line".Quantity)
                            {
                            }
                            column(OutputItem_QtyToPerform; "Job Document Line"."Quantity to perform")
                            {
                            }
                            column(OutputItem_WPCode; "Job Document Line"."Work Package Code")
                            {
                            }
                            column(OutputItem_InvType; Format("Job Document Line"."KVSPSAInvoicing Type"))
                            {
                            }
                            column(OutputItem_PosNo; "Job Document Line"."Position No.")
                            {
                            }
                            column(PrintOutputItem; PrintOutputItem)
                            {
                            }
                            column(OutputItem_Number; Number)
                            {
                            }
                            column(OutputItem_Description2; "Job Document Line"."Description 2")
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start kpl00.mb
                                if ("Job Document Line".Type <> "Job Document Line".Type::Item) then
                                    CurrReport.Break;
                                //stop kpl00.mb

                                // Start psa08.dde, psa010.tmi
                                PrintOutputItem := true;
                                // Stop psa08.dde, psa010.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa08.dde, psa010.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa08.dde, psa010.tmi
                            end;
                        }
                        dataitem(OutputRess; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputRess_Description; "Job Document Line".Description)
                            {
                            }
                            column(OutputRess_No; "Job Document Line"."No.")
                            {
                            }
                            column(OutputRess_UnitOfMeasure; "Job Document Line"."Unit of Measure")
                            {
                            }
                            column(OutputRess_Quantity; "Job Document Line".Quantity)
                            {
                            }
                            column(OutputRess_QtyToPerform; "Job Document Line"."Quantity to perform")
                            {
                            }
                            column(OutputRess_WPCode; "Job Document Line"."Work Package Code")
                            {
                            }
                            column(OutputRess_InvType; Format("Job Document Line"."KVSPSAInvoicing Type"))
                            {
                            }
                            column(OutputRess_PosNo; "Job Document Line"."Position No.")
                            {
                            }
                            column(PrintOutputRess; PrintOutputRess)
                            {
                            }
                            column(OutputRess_Number; Number)
                            {
                            }
                            column(OutputRess_Description2; "Job Document Line"."Description 2")
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if ("Job Document Line".Type <> "Job Document Line".Type::Resource) then
                                    CurrReport.Break;

                                // Start psa08.dde, psa010.tmi
                                PrintOutputRess := true;
                                // Stop psa08.dde, psa010.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa08.dde, psa010.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa08.dde, psa010.tmi
                            end;
                        }
                        dataitem(DimensionLoop2; "Integer")
                        {
                            DataItemLinkReference = "Job Document Header";
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(LineDim_DimText; DimText)
                            {
                            }
                            column(LineDim_Number; DimensionLoop2.Number)
                            {
                            }
                            column(LineDimCaption; HeaderDimCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    // START PSA009.stw
                                    if not DimensionSetEntry.Find('-') then
                                        // STOP PSA009.stw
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
                                          // START PSA009.stw
                                          '%1 - %2', DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code")
                                    // STOP PSA009.stw
                                    else
                                        DimText :=
                                          StrSubstNo(
                                            '%1; %2 - %3', DimText,
                                            // START PSA009.stw
                                            DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code");
                                    // STOP PSA009.stw
                                    if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                        DimText := OldDimText;
                                        Continue := true;
                                        exit;
                                    end;
                                // START PSA009.stw
                                until DimensionSetEntry.Next = 0;
                                // STOP PSA009.stw
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break;

                                // START PSA009.stw
                                if "Job Document Line"."Dimension Set ID" = 0 then begin
                                    CurrReport.Break;
                                end;
                                DimensionSetEntry.Reset;
                                DimensionSetEntry.SetRange("Dimension Set ID", "Job Document Line"."Dimension Set ID");
                                // STOP PSA009.stw
                            end;
                        }
                        dataitem(OutputComment; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputComment_Description; IndentStr + "Job Document Line".Description)
                            {
                            }
                            column(PrintOutputComment; PrintOutputComment)
                            {
                            }
                            column(OutputComment_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if ("Job Document Line".Type <> 3) then  //Comment
                                    CurrReport.Break;

                                // Start psa08.dde, psa010.tmi
                                PrintOutputComment := true;
                                // Stop psa08.dde, psa010.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa08.dde, psa010.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa08.dde, psa010.tmi
                            end;
                        }
                        dataitem(OutputEndTotal; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                            column(OutputEndTotal_Description; IndentStr + "Job Document Line".Description)
                            {
                            }
                            column(OutputEndTotal_PosNo; "Job Document Line"."Position No.")
                            {
                            }
                            column(PrintOutputEndTotal; PrintOutputEndTotal)
                            {
                            }
                            column(OutputEndTotal_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa04.rd
                                if "Job Document Line".Type <> "Job Document Line".Type::"End-Total" then
                                    CurrReport.Break;
                                //stop psa04.rd

                                // Start psa08.dde, psa010.tmi
                                PrintOutputEndTotal := true;
                                // Stop psa08.dde, psa010.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa08.dde, psa010.tmi
                                PrintOutputHeading := false;
                                PrintOutputBeginTotal := false;
                                PrintOutputGLAccount := false;
                                PrintOutputItem := false;
                                PrintOutputRess := false;
                                PrintOutputComment := false;
                                PrintOutputEndTotal := false;
                                // Stop psa08.dde, psa010.tmi
                            end;
                        }
                        dataitem(FooterText; "KVSPSAJob Document Text")
                        {
                            DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("Document No."), "Document Line No." = FIELD("Line No.");
                            DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", Position, "Line No.") WHERE(Position = CONST("Ending Text"), "Job Document" = CONST(true));
                            column(FootText_Text; IndentStr + Text)
                            {
                            }
                            column(FooterText_Document_Type; "Document Type")
                            {
                            }
                            column(FooterText_No_; "No.")
                            {
                            }
                            column(FooterText_Document_Line_No_; "Document Line No.")
                            {
                            }
                            column(FooterText_Type; Position)
                            {
                            }
                            column(FooterText_Line_No_; "Line No.")
                            {
                            }

                            trigger OnPreDataItem()
                            begin
                                //start psa05.rd
                                if not FooterText."Job Document" then
                                    CurrReport.Skip;
                                //stop psa05.rd
                            end;
                        }
                        dataitem("Reservation Entry"; "Reservation Entry")
                        {
                            DataItemLink = "Source Subtype" = FIELD("Document Type"), "Source ID" = FIELD("Document No."), "Source Ref. No." = FIELD("Line No.");
                            DataItemLinkReference = "Job Document Line";
                            DataItemTableView = SORTING("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.", "Reservation Status", "Expected Receipt Date") WHERE("Source Type" = CONST(5025921), "Item Tracking" = FILTER(> None));
                            column(PrintReservationEntryHeader; PrintReservationEntryHeader)
                            {
                            }
                            column(Reservation_Entry__Serial_No__; "Serial No.")
                            {
                            }
                            column(Reservation_Entry__Lot_No__; "Lot No.")
                            {
                            }
                            column(Qty_in_UnitOfMeasure; ("Qty. to Handle (Base)" / "Qty. per Unit of Measure") * -1)
                            {
                            }
                            column(Reservation_Entry__Serial_No__Caption; FieldCaption("Serial No."))
                            {
                            }
                            column(Reservation_Entry__Lot_No__Caption; FieldCaption("Lot No."))
                            {
                            }
                            column(ShipmentQtyCaption; ShipmentQtyCaptionLbl)
                            {
                            }
                            column(Reservation_Entry_Entry_No_; "Entry No.")
                            {
                            }
                            column(Reservation_Entry_Positive; Positive)
                            {
                            }
                            column(Reservation_Entry_Source_Subtype; "Source Subtype")
                            {
                            }
                            column(Reservation_Entry_Source_ID; "Source ID")
                            {
                            }
                            column(Reservation_Entry_Source_Ref__No_; "Source Ref. No.")
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // Start psa08.dde, psa010.tmi
                                ReservationEntryCounter := ReservationEntryCounter + 1;
                                if ReservationEntryCounter = 1 then begin
                                    PrintReservationEntryHeader := true;
                                end else begin
                                    PrintReservationEntryHeader := false;
                                end;
                                // Stop psa08.dde, psa010.tmi
                            end;

                            trigger OnPostDataItem()
                            begin
                                // Start psa08.dde, psa010.tmi
                                PrintReservationEntryHeader := false;
                                // Stop psa08.dde, psa010.tmi
                            end;

                            trigger OnPreDataItem()
                            begin
                                // Start psa08.dde, psa010.tmi
                                ReservationEntryCounter := 0;
                                PrintReservationEntryHeader := false;
                                // Stop psa08.dde, psa010.tmi
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            //PostedDocDim2.SETRANGE("Table ID",DATABASE::"Sales Shipment Line");
                            //PostedDocDim2.SETRANGE("Document No.","Sales Shipment Line"."Document No.");
                            //PostedDocDim2.SETRANGE("Line No.","Sales Shipment Line"."Line No.");

                            //start kpl00.mb
                            //IF Indention = 0 THEN
                            //  IndentStr := ''
                            //ELSE
                            //  IndentStr := PADSTR(IndentStr, (Indention - 1) * 2);

                            //IF "Cross-Reference No." <> '' THEN
                            //  RefText := 'Ref: '+ "Cross-Reference No."
                            //ELSE
                            //  RefText := '';

                            FirstPage := false;
                            //stop kpl00.mb

                            //start psa04.rd
                            if Indention = 0 then
                                IndentStr := ''
                            else
                                IndentStr := PadStr(IndentStr, (Indention - 1) * 2);
                            //stop psa04.rd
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
                    dataitem(Total; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    }
                    dataitem(LineText; "KVSPSAJob Document Text")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "No." = FIELD("No.");
                        DataItemLinkReference = "Job Document Header";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", Position, "Line No.") WHERE(Position = CONST("Ending Text"), "Job Document" = CONST(true), "Document Line No." = CONST(0));
                        column(LineText_Text; Text)
                        {
                        }
                        column(LineText_Document_Type; "Document Type")
                        {
                        }
                        column(LineText_No_; "No.")
                        {
                        }
                        column(LineText_Document_Line_No_; "Document Line No.")
                        {
                        }
                        column(LineText_Type; Position)
                        {
                        }
                        column(LineText_Line_No_; "Line No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            //start psa05.rd
                            if not LineText."Job Document" then
                                CurrReport.Skip;
                            //stop psa05.rd
                        end;
                    }
                    dataitem(Total2; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(PrintShipToAddr; PrintShipToAddr)
                        {
                        }
                        column(ShipToAddressCaption; ShipToAddressCaptionLbl)
                        {
                        }
                        column(Total2_Number; Number)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // Start psa08.dde, psa010.tmi
                            PrintShipToAddr := true;
                            // Stop psa08.dde, psa010.tmi
                        end;

                        trigger OnPreDataItem()
                        begin
                            // Start psa08.dde, psa010.tmi
                            PrintShipToAddr := false;
                            // Stop psa08.dde, psa010.tmi

                            if not ShowCustAddr then
                                CurrReport.Break;
                        end;
                    }
                    dataitem(Underline; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(CompanyInfo_Name; CompanyInfo.Name)
                        {
                        }
                        column(SalesPurchPerson_Name; SalesPurchPerson.Name)
                        {
                        }
                        column(PrintUnderLine; PrintUnderLine)
                        {
                        }
                        column(RegardsText; RegardsTextLbl)
                        {
                        }
                        column(Underline_Number; Number)
                        {
                        }
                        column(C_KVS_General_Caption; C_KVS_General_CaptionLbl)
                        {
                        }
                        column(C_KVS_Deficit_Caption; C_KVS_Deficit_CaptionLbl)
                        {
                        }
                        column(C_KVS_ResidualPower_Caption; C_KVS_ResidualPower_CaptionLbl)
                        {
                        }
                        column(C_KVS_PresenterAcceptance_Caption; C_KVS_PresenterAcceptance_CaptionLbl)
                        {
                        }
                        column(C_KVS_Acceptance_Caption; C_KVS_Acceptance_CaptionLbl)
                        {
                        }
                        column(C_KVS_DateSignature_Caption; C_KVS_DateSignature_CaptionLbl)
                        {
                        }
                        column(C_KVS_Name_Caption; C_KVS_Name_CaptionLbl)
                        {
                        }
                        column(C_KVS_BlockLetters_Caption; C_KVS_BlockLetters_CaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // Start psa08.dde, psa010.tmi
                            PrintUnderLine := true;
                            // Stop psa08.dde, psa010.tmi
                        end;

                        trigger OnPreDataItem()
                        begin
                            // Start psa08.dde, psa010.tmi
                            PrintUnderLine := false;
                            // Stop psa08.dde, psa010.tmi
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := Text001;
                    CurrReport.PageNo := 1;

                    //start kpl00.mb
                    FirstPage := true;
                    //stop kpl00.mb
                    // Start psa08.dde, psa010.tmi
                    if Number > 1 then begin
                        OutputNo += 1;
                    end;
                    // Stop psa08.dde, psa010.tmi
                end;

                trigger OnPostDataItem()
                begin
                    //IF NOT CurrReport.PREVIEW THEN
                    //  ShptCountPrinted.RUN("Sales Shipment Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := 1 + Abs(NoOfCopies);
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);

                    // Start psa08.dde, psa010.tmi
                    OutputNo := 1;
                    // Stop psa08.dde, psa010.tmi
                end;
            }

            trigger OnAfterGetRecord()
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");

                // start PSA012.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop PSA012.tmi

                // start psa010.tmi
                //FormatAddr.Company(CompanyAddr,CompanyInfo);

                if not PrintOnNotePaper then begin
                    if SalesSetup."HISPrint Resp.-Center Addr." then begin  // DAKO++
                        case SalesSetup."Logo Position on Documents" of
                            SalesSetup."Logo Position on Documents"::Left,
                            SalesSetup."Logo Position on Documents"::Center:
                                begin
                                    FormatAddr.Company(CompanyAddrRight, CompanyInfo);
                                end;
                            SalesSetup."Logo Position on Documents"::Right,
                            SalesSetup."Logo Position on Documents"::"No Logo":
                                begin
                                    FormatAddr.Company(CompanyAddrLeft, CompanyInfo);
                                end;
                        end;
                    end;  // DAKO++
                end else begin
                    Clear(CompanyInfoLeft.Picture);
                    Clear(CompanyInfoCenter.Picture);
                    Clear(CompanyInfoRight.Picture);
                end;
                // start psa011.tmi
                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop psa010.tmi, psa011.tmi

                if "Salesperson Code" = '' then begin
                    SalesPurchPerson.Init;
                    SalesPersonText := '';
                end else begin
                    SalesPurchPerson.Get("Salesperson Code");
                    SalesPersonText := Text000;
                end;
                if "Your Reference" = '' then
                    ReferenceText := ''
                else
                    ReferenceText := FieldCaption("Your Reference");
                FormatAddr.JobShptShipTo(ShipToAddr, "Job Document Header");

                // start kvs001.nu
                if not Job.Get("Job No.") then begin
                    Job.Init;
                end;

                PlaceOfPerformance := "Ship-to Name";
                if "Ship-to Address" <> '' then begin
                    PlaceOfPerformance := StrSubstNo('%1, %2', PlaceOfPerformance, "Ship-to Address");
                end;
                if "Ship-to Address 2" <> '' then begin
                    PlaceOfPerformance := StrSubstNo('%1, %2', PlaceOfPerformance, "Ship-to Address 2");
                end;
                if "Ship-to City" <> '' then begin
                    PlaceOfPerformance := StrSubstNo('%1, %2 %3', PlaceOfPerformance, "Ship-to Post Code", "Ship-to City");
                end;
                // stop kvs001.nu
            end;

            trigger OnPreDataItem()
            begin
                // start psa010.tmi
                //CompanyInfo.GET;
                // stop psa010.tmi
                Info;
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
                    field(PrintOnNotePaper; PrintOnNotePaper)
                    {
                        Caption = 'Print on Notepaper';
                    }
                    field(PrintAs; TypeOfPrint)
                    {
                        Caption = 'Print as';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        // start psa010.tmi, psa011.tmi
        CompanyInfo.Get;
        SalesSetup.Get;

        LogoPos := 0;
        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    CompanyInfoLeft.Get;
                    //CompanyInfoLeft.CALCFIELDS(Picture);
                    LogoPos := 1;
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    CompanyInfoCenter.Get;
                    //CompanyInfoCenter.CALCFIELDS(Picture);
                    LogoPos := 2;
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    CompanyInfoRight.Get;
                    //CompanyInfoRight.CALCFIELDS(Picture);
                    LogoPos := 3;
                end;
        end;

        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // psa010.tmi, stop psa011.tmi

        // start kvs001.nu
        CompanyAddr[1] := CompanyInfo.Name;
        CompanyAddr[2] := CompanyInfo."Name 2";
        CompanyAddr[3] := StrSubstNo('%1, %2 %3', CompanyInfo.Address, CompanyInfo."Post Code", CompanyInfo.City);
        // stop kvs001.nu
    end;

    trigger OnPreReport()
    begin
        // start kvs001.nu
        case TypeOfPrint of
            TypeOfPrint::Lieferschein:
                begin
                    DocCaption := DocCaptionLbl;
                end;
            TypeOfPrint::Fertigmeldung:
                begin
                    DocCaption := C_KVS_FinishingMessageCaptionLbl;
                end;
            TypeOfPrint::"Auftragsbestätigung":
                begin
                    DocCaption := C_KVS_OrderConfirmationCaptionLbl;
                end;
        end;   // CASE
        // stop kvs001.nu
    end;

    var
        Text000: Label 'Salesperson';
        Text001: Label 'COPY';
        Text003: Label 'Page %1';
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        CompanyInfoLeft: Record "Company Information";
        CompanyInfoCenter: Record "Company Information";
        CompanyInfoRight: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        Language: Record Language;
        DimensionSetEntry: Record "Dimension Set Entry";
        FormatAddr: Codeunit "Format Address";
        ShipToAddr: array[10] of Text[100];
        CompanyAddrLeft: array[10] of Text[50];
        CompanyAddrRight: array[10] of Text[50];
        SalesPersonText: Text[20];
        ReferenceText: Text[30];
        CopyText: Text[30];
        DimText: Text[120];
        OldDimText: Text[75];
        SenderWindow: Text[200];
        ManagementText: array[3] of Text[30];
        IndentStr: Text[30];
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        MoreLines: Boolean;
        ShowCustAddr: Boolean;
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        FirstPage: Boolean;
        PrintOnNotePaper: Boolean;
        OutputNo: Integer;
        PrintUnderLine: Boolean;
        PrintShipToAddr: Boolean;
        PrintOutputHeading: Boolean;
        PrintOutputBeginTotal: Boolean;
        PrintOutputGLAccount: Boolean;
        PrintOutputItem: Boolean;
        PrintOutputRess: Boolean;
        PrintOutputComment: Boolean;
        PrintOutputEndTotal: Boolean;
        ReservationEntryCounter: Integer;
        PrintReservationEntryHeader: Boolean;
        CustomerCaptionLbl: Label 'Customer';
        DocDateCaptionLbl: Label 'Date';
        CompanyInfo__Home_Page_CaptionLbl: Label 'Home Page';
        CompanyInfo__E_Mail_CaptionLbl: Label 'E-Mail';
        CompanyInfo__Fax_No__CaptionLbl: Label 'Fax';
        CompanyInfo__Phone_No__CaptionLbl: Label 'Phone';
        DocCaptionLbl: Label 'Shipment';
        PageCaptionLbl: Label 'Page';
        CommercialRegisterCaptionLbl: Label 'Commercial Register';
        ManagementCaptionLbl: Label 'Management';
        BankDetailCaptionCaptionLbl: Label 'Bank Detail';
        HeaderDimCaptionLbl: Label 'Header Dimensions';
        EinheitCaptionLbl: Label 'Unit of Measur';
        BeschreibungCaptionLbl: Label 'Description';
        Nr_CaptionLbl: Label 'No.';
        OrderQtyCaptionLbl: Label 'Quantity (Order)';
        ShippingQtyCaptionLbl: Label 'Shipping Qty.';
        WorkPackageCaptionLbl: Label 'Work Package';
        PositionCaptionLbl: Label 'Position';
        ShipmentQtyCaptionLbl: Label 'Qty. to Ship';
        ShipToAddressCaptionLbl: Label 'Ship-to Address';
        RegardsTextLbl: Label 'With best Regards';
        ContinuedCaptionLbl: Label 'Continued';
        LogoPos: Integer;
        DocTextTranslation: Record KVSKBADocumentTextTranslation;
        _KVSV_: Boolean;
        Job: Record Job;
        C_KVS_OrderNo_CaptionLbl: Label 'Our Orderno.:';
        C_KVS_Performance_CaptionLbl: Label 'Performances:';
        C_KVS_General_CaptionLbl: Label 'General:';
        C_KVS_Deficit_CaptionLbl: Label 'Deficit:';
        C_KVS_ResidualPower_CaptionLbl: Label 'Residual Power:';
        C_KVS_PresenterAcceptance_CaptionLbl: Label 'Presenter for acceptance:';
        C_KVS_Acceptance_CaptionLbl: Label 'Acceptance:';
        C_KVS_DateSignature_CaptionLbl: Label 'Date/Signature:';
        C_KVS_Name_CaptionLbl: Label 'Name:';
        C_KVS_BlockLetters_CaptionLbl: Label '(block letters)';
        C_KVS_Vendor_CaptionLbl: Label 'Vendor';
        CompanyAddr: array[3] of Text[150];
        PlaceOfPerformance: Text[250];
        C_KVS_PlaceOfPerformance_CaptionLbl: Label 'Place of Performance:';
        TypeOfPrint: Option Lieferschein,Fertigmeldung,"Auftragsbestätigung";
        DocCaption: Text[20];
        C_KVS_FinishingMessageCaptionLbl: Label 'Finishing Message';
        C_KVS_OrderConfirmationCaptionLbl: Label 'Order Confirmation';

    local procedure Info()
    begin
        if not PrintOnNotePaper then begin
            // start kvs001.nu
            if CompanyInfo.KVSKBALetterShortAddress <> '' then begin
                SenderWindow := CompanyInfo.KVSKBALetterShortAddress;
            end else begin
                // stop kvs001.nu
                SenderWindow :=
                  CompanyInfo.Name + '   ' +
                  CompanyInfo.Address + '   ' +
                  CompanyInfo."Post Code" + ' ' +
                  CompanyInfo.City + ' ' +
                  CompanyInfo.County;
            end;
        end;
    end;

    local procedure _KVSF_()
    begin
    end;

    internal procedure SetTypeOfPrint(TypeOfPrintPar: Option Lieferschein,Fertigmeldung,"Auftragsbestätigung")
    begin
        // start kvs001.nu
        TypeOfPrint := TypeOfPrintPar;
        // stop kvs001.nu
    end;
*/
}
