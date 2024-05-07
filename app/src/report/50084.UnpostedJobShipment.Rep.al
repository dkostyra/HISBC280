report 50084 "HIS Unposted Job - Shipment"

{
    ApplicationArea = All;
    Caption = 'Unposted Job - Shipment';
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './src/layout/HISUnpostedJobShipment.rdlc';
    // TODO: Neuer Job Posted Bericht basiert auch auf dem Master Layout.
    // ggfs. angleichen oder zurück zum Standard.
    dataset
    {
        dataitem("Job Document Header"; "KVSPSAJob Document Header")
        {
            DataItemTableView = sorting("Document Type", "No.");
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Job Shipment';
            column(DocHeader_No; "No.") { }
            column(DocType; "Document Type") { }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(BankDetailCaptionCaption; BankDetailCaptionCaptionLbl) { }
                    column(C_KVS_OrderNo_Caption; C_KVS_OrderNo_CaptionLbl) { }
                    column(C_KVS_Performance_Caption; C_KVS_Performance_CaptionLbl) { }
                    column(C_KVS_PlaceOfPerformance_Caption; C_KVS_PlaceOfPerformance_CaptionLbl) { }
                    column(C_KVS_Vendor_Caption; C_KVS_Vendor_CaptionLbl) { }
                    column(CommercialRegisterCaption; CommercialRegisterCaptionLbl) { }
                    column(CompanyAddr1; CompanyAddr[1]) { }
                    column(CompanyAddr2; CompanyAddr[2]) { }
                    column(CompanyAddr3; CompanyAddr[3]) { }
                    column(CompanyAddrLeft1; CompanyAddrLeft[1]) { }
                    column(CompanyAddrLeft2; CompanyAddrLeft[2]) { }
                    column(CompanyAddrLeft3; CompanyAddrLeft[3]) { }
                    column(CompanyAddrLeft4; CompanyAddrLeft[4]) { }
                    column(CompanyAddrLeft5; CompanyAddrLeft[5]) { }
                    column(CompanyAddrLeft6; CompanyAddrLeft[6]) { }
                    column(CompanyAddrRight1; CompanyAddrRight[1]) { }
                    column(CompanyAddrRight2; CompanyAddrRight[2]) { }
                    column(CompanyAddrRight3; CompanyAddrRight[3]) { }
                    column(CompanyAddrRight4; CompanyAddrRight[4]) { }
                    column(CompanyAddrRight5; CompanyAddrRight[5]) { }
                    column(CompanyAddrRight6; CompanyAddrRight[6]) { }
                    column(CompanyInfo__Bank_Account_No__; CompanyInfo."Bank Account No.") { }
                    column(CompanyInfo__Bank_Branch_No__; CompanyInfo."Bank Branch No.") { }
                    column(CompanyInfo__Bank_Name_; CompanyInfo."Bank Name") { }
                    column(CompanyInfo__E_Mail_; CompanyInfo."E-Mail") { }
                    column(CompanyInfo__E_Mail_Caption; CompanyInfo__E_Mail_CaptionLbl) { }
                    column(CompanyInfo__Fax_No__; CompanyInfo."Fax No.") { }
                    column(CompanyInfo__Fax_No__Caption; CompanyInfo__Fax_No__CaptionLbl) { }
                    column(CompanyInfo__Home_Page_; CompanyInfo."Home Page") { }
                    column(CompanyInfo__Home_Page_Caption; CompanyInfo__Home_Page_CaptionLbl) { }
                    column(CompanyInfo__Phone_No__; CompanyInfo."Phone No.") { }
                    column(CompanyInfo__Phone_No__Caption; CompanyInfo__Phone_No__CaptionLbl) { }
                    column(CompanyInfo__VAT_Registration_No__; CompanyInfo."VAT Registration No.") { }
                    column(CompanyInfoCenter_Picture; CompanyInfoCenter.Picture) { }
                    column(CompanyInfoLeft_Picture; CompanyInfoLeft.Picture) { }
                    column(CompanyInfoRight_Picture; CompanyInfoRight.Picture) { }
                    column(ContinuedCaption; ContinuedCaptionLbl) { }
                    column(CopyText; CopyText) { }
                    column(CustomerCaption; CustomerCaptionLbl) { }
                    column(DocCaption; DocCaption) { }
                    column(DocDate; Format("Job Document Header"."Document Date", 0, 4)) { }
                    column(DocDateCaption; DocDateCaptionLbl) { }
                    column(DocHeader_Job_No__; "Job Document Header"."Job No.") { }
                    column(DocHeader_Job_No__Caption; "Job Document Header".FieldCaption("Job No.")) { }
                    column(DocHeader_NoPL; "Job Document Header"."No.") { }
                    column(DocHeader_Sell_to_Customer_No__; "Job Document Header"."Sell-to Customer No.") { }
                    column(FooterText_Center1; DocTextTranslation."HISFooter Text Center 1") { }
                    column(FooterText_Center2; DocTextTranslation."HISFooter Text Center 2") { }
                    column(FooterText_Center3; DocTextTranslation."HISFooter Text Center 3") { }
                    column(FooterText_Center4; DocTextTranslation."HISFooter Text Center 4") { }
                    column(FooterText_Center5; DocTextTranslation."HISFooter Text Center 5") { }
                    column(FooterText_Center6; DocTextTranslation."HISFooter Text Center 6") { }
                    column(FooterText_Center7; DocTextTranslation."HISFooter Text Center 7") { }
                    column(FooterText_Left1; DocTextTranslation."Footer Text Left 1") { }
                    column(FooterText_Left2; DocTextTranslation."Footer Text Left 2") { }
                    column(FooterText_Left3; DocTextTranslation."Footer Text Left 3") { }
                    column(FooterText_Left4; DocTextTranslation."Footer Text Left 4") { }
                    column(FooterText_Left5; DocTextTranslation."HISFooter Text Left 5") { }
                    column(FooterText_Left6; DocTextTranslation."HISFooter Text Left 6") { }
                    column(FooterText_Left7; DocTextTranslation."HISFooter Text Left 7") { }
                    column(FooterText_Right1; DocTextTranslation."Footer Text Right 1") { }
                    column(FooterText_Right2; DocTextTranslation."Footer Text Right 2") { }
                    column(FooterText_Right3; DocTextTranslation."Footer Text Right 3") { }
                    column(FooterText_Right4; DocTextTranslation."Footer Text Right 4") { }
                    column(FooterText_Right5; DocTextTranslation."HISFooter Text Right 5") { }
                    column(FooterText_Right6; DocTextTranslation."HISFooter Text Right 6") { }
                    column(FooterText_Right7; DocTextTranslation."HISFooter Text Right 7") { }
                    column(IndividualFieldCaption1_Job; Job."HISIndividual Field Caption 1") { }
                    column(IndividualFieldCaption2_Job; Job."HISIndividual Field Caption 2") { }
                    column(IndividualFieldCaption3_Job; Job."HISIndividual Field Caption 3") { }
                    column(IndividualFieldCaption4_Job; Job."HISIndividual Field Caption 4") { }
                    column(IndividualFieldCaption5_Job; Job."HISIndividual Field Caption 5") { }
                    column(IndividualFieldCaption6_Job; Job."HISIndividual Field Caption 6") { }
                    column(IndividualFieldValue1_Job; Job."HISIndividual Field Value 1") { }
                    column(IndividualFieldValue2_Job; Job."HISIndividual Field Value 2") { }
                    column(IndividualFieldValue3_Job; Job."HISIndividual Field Value 3") { }
                    column(IndividualFieldValue4_Job; Job."HISIndividual Field Value 4") { }
                    column(IndividualFieldValue5_Job; Job."HISIndividual Field Value 5") { }
                    column(IndividualFieldValue6_Job; Job."HISIndividual Field Value 6") { }
                    column(ManagementCaption; ManagementCaptionLbl) { }
                    column(ManagementText1; ManagementText[1]) { }
                    column(ManagementText2; ManagementText[2]) { }
                    column(NoOfCopies; NoOfCopies) { }
                    column(OutputNo; OutputNo) { }
                    column(PageCaption; PageCaptionLbl) { }
                    column(PageLoop_Number; Number) { }
                    column(PageNo; StrSubstNo(Text003, Format(CurrReport.PageNo()))) { }
                    column(PlaceOfPerformance; PlaceOfPerformance) { }
                    column(PrintOnNote; Format(PrintOnNotePaper)) { }
                    column(PrintOnNotePaper; Format(PrintOnNotePaper)) { }
                    column(SalesPersonText; SalesPersonText) { }
                    column(SenderWindow; SenderWindow) { }
                    column(ShipToAddr1; ShipToAddr[1]) { }
                    column(ShipToAddr2; ShipToAddr[2]) { }
                    column(ShipToAddr3; ShipToAddr[3]) { }
                    column(ShipToAddr4; ShipToAddr[4]) { }
                    column(ShipToAddr5; ShipToAddr[5]) { }
                    column(ShipToAddr6; ShipToAddr[6]) { }
                    column(ShipToAddr7; ShipToAddr[7]) { }
                    column(ShipToAddr8; ShipToAddr[8]) { }
                    column(ShipToAddr9; ShipToAddr[9]) { }
                    column(ShipToAddr10; ShipToAddr[10]) { }
                    column(TypeOfPrint; TypeOfPrint) { }
                    dataitem(Headertext; "KVSPSAJob Document Text")
                    {
                        DataItemLink = "Document Type" = field("Document Type"), "No." = field("No.");
                        DataItemLinkReference = "Job Document Header";
                        DataItemTableView = sorting("Document Type", "No.", "Document Line No.", Position, "Line No.") where(Position = const("Previous Text"), "Job Document" = const(true), "Document Line No." = const(0));
                        column(Headertext_Document_Line_No_; "Document Line No.") { }
                        column(Headertext_Document_Type; "Document Type") { }
                        column(Headertext_Line_No_; "Line No.") { }
                        column(Headertext_No_; "No.") { }
                        column(Headertext_Text; Text) { }
                        column(Headertext_Type; Position) { }

                        trigger OnAfterGetRecord()
                        begin
                            //start psa05.rd
                            if not Headertext."Job Document" then
                                CurrReport.Skip();
                            //stop psa05.rd
                        end;
                    }
                    dataitem(DimensionLoop1; "Integer")
                    {
                        DataItemLinkReference = "Job Document Header";
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(DimensionLoop1_Number; DimensionLoop1.Number) { }
                        column(DimText; DimText) { }
                        column(HeaderDimCaption; HeaderDimCaptionLbl) { }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                // START PSA009.stw
                                if not DimensionSetEntry.Find('-') then
                                    // STOP PSA009.stw
                                    CurrReport.Break();
                            end else
                                if not Continue then
                                    CurrReport.Break();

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
                            until DimensionSetEntry.Next() = 0;
                            // STOP PSA009.stw
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break();

                            // START PSA009.stw
                            if "Job Document Header"."Dimension Set ID" = 0 then
                                CurrReport.Break();
                            DimensionSetEntry.Reset();
                            DimensionSetEntry.SetRange("Dimension Set ID", "Job Document Header"."Dimension Set ID");
                            // STOP PSA009.stw
                        end;
                    }
                    dataitem("Job Document Line"; "KVSPSAJob Document Line")
                    {
                        DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                        DataItemLinkReference = "Job Document Header";
                        DataItemTableView = sorting("Document Type", "Document No.", "Line No.");
                        column(BeschreibungCaption; BeschreibungCaptionLbl) { }
                        column(EinheitCaption; EinheitCaptionLbl) { }
                        column(Job_Document_Line_Document_No_; "Document No.") { }
                        column(Job_Document_Line_Document_Type; "Document Type") { }
                        column(Job_Document_Line_Line_No_; "Line No.") { }
                        column(Nr_Caption; Nr_CaptionLbl) { }
                        column(OrderQtyCaption; OrderQtyCaptionLbl) { }
                        column(PositionCaption; PositionCaptionLbl) { }
                        column(ShippingQtyCaption; ShippingQtyCaptionLbl) { }
                        column(WorkPackageCaption; WorkPackageCaptionLbl) { }
                        dataitem(Header2Text; "KVSPSAJob Document Text")
                        {
                            DataItemLink = "Document Type" = field("Document Type"), "No." = field("Document No."), "Document Line No." = field("Line No.");
                            DataItemTableView = sorting("Document Type", "No.", "Document Line No.", Position, "Line No.") where(Position = const("Previous Text"), "Job Document" = const(true));
                            column(Header2Text_Document_Line_No_; "Document Line No.") { }
                            column(Header2Text_Document_Type; "Document Type") { }
                            column(Header2Text_Line_No_; "Line No.") { }
                            column(Header2Text_No_; "No.") { }
                            column(Header2Text_Text; Text) { }
                            column(Header2Text_Type; Position) { }

                            trigger OnPreDataItem()
                            begin
                                //start psa05.rd
                                if not Header2Text."Job Document" then
                                    CurrReport.Skip();
                                //stop psa05.rd
                            end;
                        }
                        dataitem(OutputHeading; "Integer")
                        {
                            DataItemTableView = sorting(Number) where(Number = const(1));
                            column(OutputHeading_Description; "Job Document Line".Description) { }
                            column(OutputHeading_Number; Number) { }
                            column(PrintOutputHeading; PrintOutputHeading) { }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa04.rd
                                if "Job Document Line".Type <> "Job Document Line".Type::Heading then
                                    CurrReport.Break();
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
                            DataItemTableView = sorting(Number) where(Number = const(1));
                            column(OutputBeginTotal_Description; "Job Document Line".Description) { }
                            column(OutputBeginTotal_Number; Number) { }
                            column(OutputBeginTotal_PosNo; "Job Document Line"."Position No.") { }
                            column(PrintOutputBeginTotal; PrintOutputBeginTotal) { }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa04.rd
                                if "Job Document Line".Type <> "Job Document Line".Type::"Begin-Total" then
                                    CurrReport.Break();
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
                            DataItemTableView = sorting(Number) where(Number = const(1));
                            column(OutputGLAccount_Description; "Job Document Line".Description) { }
                            column(OutputGLAccount_Description2; "Job Document Line"."Description 2") { }
                            column(OutputGLAccount_InvType; Format("Job Document Line"."KVSPSAInvoicing Type")) { }
                            column(OutputGLAccount_No; "Job Document Line"."No.") { }
                            column(OutputGLAccount_Number; Number) { }
                            column(OutputGLAccount_PosNo; "Job Document Line"."Position No.") { }
                            column(OutputGLAccount_QtyToPerform; "Job Document Line"."Quantity to perform") { }
                            column(OutputGLAccount_Quantity; "Job Document Line".Quantity) { }
                            column(OutputGLAccount_UnitOfMeasure; "Job Document Line"."Unit of Measure") { }
                            column(OutputGLAccount_WPCode; "Job Document Line"."Work Package Code") { }
                            column(PrintOutputGLAccount; PrintOutputGLAccount) { }

                            trigger OnAfterGetRecord()
                            begin
                                //start kpl00.mb
                                if ("Job Document Line".Type <> "Job Document Line".Type::"G/L Account") then
                                    CurrReport.Break();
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
                            DataItemTableView = sorting(Number) where(Number = const(1));
                            column(OutputItem_Description; "Job Document Line".Description) { }
                            column(OutputItem_Description2; "Job Document Line"."Description 2") { }
                            column(OutputItem_InvType; Format("Job Document Line"."KVSPSAInvoicing Type")) { }
                            column(OutputItem_No; "Job Document Line"."No.") { }
                            column(OutputItem_Number; Number) { }
                            column(OutputItem_PosNo; "Job Document Line"."Position No.") { }
                            column(OutputItem_QtyToPerform; "Job Document Line"."Quantity to perform") { }
                            column(OutputItem_Quantity; "Job Document Line".Quantity) { }
                            column(OutputItem_UnitOfMeasure; "Job Document Line"."Unit of Measure") { }
                            column(OutputItem_WPCode; "Job Document Line"."Work Package Code") { }
                            column(PrintOutputItem; PrintOutputItem) { }

                            trigger OnAfterGetRecord()
                            begin
                                //start kpl00.mb
                                if ("Job Document Line".Type <> "Job Document Line".Type::Item) then
                                    CurrReport.Break();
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
                            DataItemTableView = sorting(Number) where(Number = const(1));
                            column(OutputRess_Description; "Job Document Line".Description) { }
                            column(OutputRess_Description2; "Job Document Line"."Description 2") { }
                            column(OutputRess_InvType; Format("Job Document Line"."KVSPSAInvoicing Type")) { }
                            column(OutputRess_No; "Job Document Line"."No.") { }
                            column(OutputRess_Number; Number) { }
                            column(OutputRess_PosNo; "Job Document Line"."Position No.") { }
                            column(OutputRess_QtyToPerform; "Job Document Line"."Quantity to perform") { }
                            column(OutputRess_Quantity; "Job Document Line".Quantity) { }
                            column(OutputRess_UnitOfMeasure; "Job Document Line"."Unit of Measure") { }
                            column(OutputRess_WPCode; "Job Document Line"."Work Package Code") { }
                            column(PrintOutputRess; PrintOutputRess) { }

                            trigger OnAfterGetRecord()
                            begin
                                if ("Job Document Line".Type <> "Job Document Line".Type::Resource) then
                                    CurrReport.Break();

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
                            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                            column(LineDim_DimText; DimText) { }
                            column(LineDim_Number; DimensionLoop2.Number) { }
                            column(LineDimCaption; HeaderDimCaptionLbl) { }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    // START PSA009.stw
                                    if not DimensionSetEntry.Find('-') then
                                        // STOP PSA009.stw
                                        CurrReport.Break();
                                end else
                                    if not Continue then
                                        CurrReport.Break();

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
                                until DimensionSetEntry.Next() = 0;
                                // STOP PSA009.stw
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break();

                                // START PSA009.stw
                                if "Job Document Line"."Dimension Set ID" = 0 then
                                    CurrReport.Break();
                                DimensionSetEntry.Reset();
                                DimensionSetEntry.SetRange("Dimension Set ID", "Job Document Line"."Dimension Set ID");
                                // STOP PSA009.stw
                            end;
                        }
                        dataitem(OutputComment; "Integer")
                        {
                            DataItemTableView = sorting(Number) where(Number = const(1));
                            column(OutputComment_Description; IndentStr + "Job Document Line".Description) { }
                            column(OutputComment_Number; Number) { }
                            column(PrintOutputComment; PrintOutputComment) { }

                            trigger OnAfterGetRecord()
                            begin
                                if ("Job Document Line".Type <> Enum::KVSPSAJobDocumentLineType::" ") then  //Comment
                                    CurrReport.Break();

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
                            DataItemTableView = sorting(Number) where(Number = const(1));
                            column(OutputEndTotal_Description; IndentStr + "Job Document Line".Description) { }
                            column(OutputEndTotal_Number; Number) { }
                            column(OutputEndTotal_PosNo; "Job Document Line"."Position No.") { }
                            column(PrintOutputEndTotal; PrintOutputEndTotal) { }

                            trigger OnAfterGetRecord()
                            begin
                                //start psa04.rd
                                if "Job Document Line".Type <> "Job Document Line".Type::"End-Total" then
                                    CurrReport.Break();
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
                            DataItemLink = "Document Type" = field("Document Type"), "No." = field("Document No."), "Document Line No." = field("Line No.");
                            DataItemTableView = sorting("Document Type", "No.", "Document Line No.", Position, "Line No.") where(Position = const("After Text"), "Job Document" = const(true));
                            column(FooterText_Document_Line_No_; "Document Line No.") { }
                            column(FooterText_Document_Type; "Document Type") { }
                            column(FooterText_Line_No_; "Line No.") { }
                            column(FooterText_No_; "No.") { }
                            column(FooterText_Type; Position) { }
                            column(FootText_Text; IndentStr + Text) { }

                            trigger OnPreDataItem()
                            begin
                                //start psa05.rd
                                if not FooterText."Job Document" then
                                    CurrReport.Skip();
                                //stop psa05.rd
                            end;
                        }
                        dataitem("Reservation Entry"; "Reservation Entry")
                        {
                            DataItemLink = "Source Subtype" = field("Document Type"), "Source ID" = field("Document No."), "Source Ref. No." = field("Line No.");
                            DataItemLinkReference = "Job Document Line";
                            DataItemTableView = sorting("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.", "Reservation Status", "Expected Receipt Date") where("Source Type" = const(5025921), "Item Tracking" = filter(> None));
                            column(PrintReservationEntryHeader; PrintReservationEntryHeader) { }
                            column(Qty_in_UnitOfMeasure; ("Qty. to Handle (Base)" / "Qty. per Unit of Measure") * -1) { }
                            column(Reservation_Entry__Lot_No__; "Lot No.") { }
                            column(Reservation_Entry__Lot_No__Caption; FieldCaption("Lot No.")) { }
                            column(Reservation_Entry__Serial_No__; "Serial No.") { }
                            column(Reservation_Entry__Serial_No__Caption; FieldCaption("Serial No.")) { }
                            column(Reservation_Entry_Entry_No_; "Entry No.") { }
                            column(Reservation_Entry_Positive; Positive) { }
                            column(Reservation_Entry_Source_ID; "Source ID") { }
                            column(Reservation_Entry_Source_Ref__No_; "Source Ref. No.") { }
                            column(Reservation_Entry_Source_Subtype; "Source Subtype") { }
                            column(ShipmentQtyCaption; ShipmentQtyCaptionLbl) { }

                            trigger OnAfterGetRecord()
                            begin
                                // Start psa08.dde, psa010.tmi
                                ReservationEntryCounter := ReservationEntryCounter + 1;
                                if ReservationEntryCounter = 1 then
                                    PrintReservationEntryHeader := true
                                else
                                    PrintReservationEntryHeader := false;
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
                                CurrReport.Break();
                            SetRange("Line No.", 0, "Line No.");
                        end;
                    }
                    dataitem(Total; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = const(1));
                    }
                    dataitem(LineText; "KVSPSAJob Document Text")
                    {
                        DataItemLink = "Document Type" = field("Document Type"), "No." = field("No.");
                        DataItemLinkReference = "Job Document Header";
                        DataItemTableView = sorting("Document Type", "No.", "Document Line No.", Position, "Line No.") where(Position = const("After Text"), "Job Document" = const(true), "Document Line No." = const(0));
                        column(LineText_Document_Line_No_; "Document Line No.") { }
                        column(LineText_Document_Type; "Document Type") { }
                        column(LineText_Line_No_; "Line No.") { }
                        column(LineText_No_; "No.") { }
                        column(LineText_Text; Text) { }
                        column(LineText_Type; Position) { }

                        trigger OnAfterGetRecord()
                        begin
                            //start psa05.rd
                            if not LineText."Job Document" then
                                CurrReport.Skip();
                            //stop psa05.rd
                        end;
                    }
                    dataitem(Total2; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = const(1));
                        column(PrintShipToAddr; PrintShipToAddr) { }
                        column(ShipToAddressCaption; ShipToAddressCaptionLbl) { }
                        column(Total2_Number; Number) { }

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
                                CurrReport.Break();
                        end;
                    }
                    dataitem(Underline; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = const(1));
                        column(C_KVS_Acceptance_Caption; C_KVS_Acceptance_CaptionLbl) { }
                        column(C_KVS_BlockLetters_Caption; C_KVS_BlockLetters_CaptionLbl) { }
                        column(C_KVS_DateSignature_Caption; C_KVS_DateSignature_CaptionLbl) { }
                        column(C_KVS_Deficit_Caption; C_KVS_Deficit_CaptionLbl) { }
                        column(C_KVS_General_Caption; C_KVS_General_CaptionLbl) { }
                        column(C_KVS_Name_Caption; C_KVS_Name_CaptionLbl) { }
                        column(C_KVS_PresenterAcceptance_Caption; C_KVS_PresenterAcceptance_CaptionLbl) { }
                        column(C_KVS_ResidualPower_Caption; C_KVS_ResidualPower_CaptionLbl) { }
                        column(CompanyInfo_Name; CompanyInfo.Name) { }
                        column(PrintUnderLine; PrintUnderLine) { }
                        column(RegardsText; RegardsTextLbl) { }
                        column(SalesPurchPerson_Name; SalesPurchPerson.Name) { }
                        column(Underline_Number; Number) { }

                        trigger OnAfterGetRecord()
                        begin
                            PrintUnderLine := true;
                        end;

                        trigger OnPreDataItem()
                        begin
                            PrintUnderLine := false;
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := Text001;
                    CurrReport.PageNo := 1;

                    FirstPage := true;
                    if Number > 1 then
                        OutputNo += 1;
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

                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                Language: Codeunit Language;
            begin
                CurrReport.Language := Language.GetLanguageId("Language Code");

                DocTextTranslation.GetLanguage("Language Code");

                if not PrintOnNotePaper then begin
                    if SalesSetup."HISPrint Resp.-Center Addr." then
                        case SalesSetup."Logo Position on Documents" of
                            SalesSetup."Logo Position on Documents"::Left,
                            SalesSetup."Logo Position on Documents"::Center:

                                FormatAddress.Company(CompanyAddrRight, CompanyInfo);
                            SalesSetup."Logo Position on Documents"::Right,
                            SalesSetup."Logo Position on Documents"::"No Logo":

                                FormatAddress.Company(CompanyAddrLeft, CompanyInfo);
                        end;
                    // DAKO++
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
                    SalesPurchPerson.Init();
                    SalesPersonText := '';
                end else begin
                    SalesPurchPerson.Get("Salesperson Code");
                    SalesPersonText := Text000;
                end;
                if "Your Reference" = '' then
                    ReferenceText := ''
                else
                    ReferenceText := FieldCaption("Your Reference");
                // TODO Function Accessible in Next PSA
                // KVSPSAFormatAddress.JobShptShipTo(ShipToAddr, "Job Document Header");

                if not Job.Get("Job No.") then
                    Job.Init();

                PlaceOfPerformance := "Ship-to Name";
                if "Ship-to Address" <> '' then
                    PlaceOfPerformance := StrSubstNo('%1, %2', PlaceOfPerformance, "Ship-to Address");
                if "Ship-to Address 2" <> '' then
                    PlaceOfPerformance := StrSubstNo('%1, %2', PlaceOfPerformance, "Ship-to Address 2");
                if "Ship-to City" <> '' then
                    PlaceOfPerformance := StrSubstNo('%1, %2 %3', PlaceOfPerformance, "Ship-to Post Code", "Ship-to City");
            end;

            trigger OnPreDataItem()
            begin
                Info();
            end;
        }
        dataitem(StaticData; "Integer")
        {
            DataItemTableView = sorting(Number) where(Number = const(1));
            column(LogoPicture; CompanyInfo.Picture) { }
            column(LogoPos; LogoPos) { }
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(NoOfCopies; NoOfCopies)
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Copies';
                    }
                    field(PrintOnNotePaper; PrintOnNotePaper)
                    {
                        ApplicationArea = All;
                        Caption = 'Print on Notepaper';
                    }
                    field(PrintAs; TypeOfPrint)
                    {
                        ApplicationArea = All;
                        Caption = 'Print as';
                    }
                }
            }
        }
    }

    labels { }

    trigger OnInitReport()
    begin
        // start psa010.tmi, psa011.tmi
        CompanyInfo.Get();
        SalesSetup.Get();

        LogoPos := 0;
        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    CompanyInfoLeft.Get();
                    //CompanyInfoLeft.CALCFIELDS(Picture);
                    LogoPos := 1;
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    CompanyInfoCenter.Get();
                    //CompanyInfoCenter.CALCFIELDS(Picture);
                    LogoPos := 2;
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    CompanyInfoRight.Get();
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
        Evaluate(TypeOfPrint, "Job Document Header".GetFilter(HISPrintTypeFlowFilter));
        case TypeOfPrint of
            TypeOfPrint::Shipment:

                DocCaption := DocCaptionLbl;
            TypeOfPrint::"Finishing Message":

                DocCaption := C_KVS_FinishingMessageCaptionLbl;
            TypeOfPrint::"Order Confirmation":

                DocCaption := C_KVS_OrderConfirmationCaptionLbl;
        end;   // CASE
    end;

    var
        CompanyInfo: Record "Company Information";
        CompanyInfoCenter: Record "Company Information";
        CompanyInfoLeft: Record "Company Information";
        CompanyInfoRight: Record "Company Information";
        DimensionSetEntry: Record "Dimension Set Entry";
        Job: Record Job;
        DocTextTranslation: Record KVSKBADocumentTextTranslation;
        SalesSetup: Record "Sales & Receivables Setup";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        FormatAddress: Codeunit "Format Address";
        KVSPSAFormatAddress: Codeunit KVSPSAFormatAddress;
        _KVSV_: Boolean;
        Continue: Boolean;
        FirstPage: Boolean;
        MoreLines: Boolean;
        PrintOnNotePaper: Boolean;
        PrintOutputBeginTotal: Boolean;
        PrintOutputComment: Boolean;
        PrintOutputEndTotal: Boolean;
        PrintOutputGLAccount: Boolean;
        PrintOutputHeading: Boolean;
        PrintOutputItem: Boolean;
        PrintOutputRess: Boolean;
        PrintReservationEntryHeader: Boolean;
        PrintShipToAddr: Boolean;
        PrintUnderLine: Boolean;
        ShowCustAddr: Boolean;
        ShowInternalInfo: Boolean;
        TypeOfPrint: Enum HISJobDocumentPrintingVariant;
        LogoPos: Integer;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        OutputNo: Integer;
        ReservationEntryCounter: Integer;
        BankDetailCaptionCaptionLbl: Label 'Bank Detail';
        BeschreibungCaptionLbl: Label 'Description';
        C_KVS_Acceptance_CaptionLbl: Label 'Acceptance:';
        C_KVS_BlockLetters_CaptionLbl: Label '(block letters)';
        C_KVS_DateSignature_CaptionLbl: Label 'Date/Signature:';
        C_KVS_Deficit_CaptionLbl: Label 'Deficit:';
        C_KVS_FinishingMessageCaptionLbl: Label 'Finishing Message';
        C_KVS_General_CaptionLbl: Label 'General:';
        C_KVS_Name_CaptionLbl: Label 'Name:';
        C_KVS_OrderConfirmationCaptionLbl: Label 'Order Confirmation';
        C_KVS_OrderNo_CaptionLbl: Label 'Our Orderno.:';
        C_KVS_Performance_CaptionLbl: Label 'Performances:';
        C_KVS_PlaceOfPerformance_CaptionLbl: Label 'Place of Performance:';
        C_KVS_PresenterAcceptance_CaptionLbl: Label 'Presenter for acceptance:';
        C_KVS_ResidualPower_CaptionLbl: Label 'Residual Power:';
        C_KVS_Vendor_CaptionLbl: Label 'Vendor';
        CommercialRegisterCaptionLbl: Label 'Commercial Register';
        CompanyInfo__E_Mail_CaptionLbl: Label 'E-Mail';
        CompanyInfo__Fax_No__CaptionLbl: Label 'Fax';
        CompanyInfo__Home_Page_CaptionLbl: Label 'Home Page';
        CompanyInfo__Phone_No__CaptionLbl: Label 'Phone';
        ContinuedCaptionLbl: Label 'Continued';
        CustomerCaptionLbl: Label 'Customer';
        DocCaptionLbl: Label 'Shipment';
        DocDateCaptionLbl: Label 'Date';
        EinheitCaptionLbl: Label 'Unit of Measur';
        HeaderDimCaptionLbl: Label 'Header Dimensions';
        ManagementCaptionLbl: Label 'Management';
        Nr_CaptionLbl: Label 'No.';
        OrderQtyCaptionLbl: Label 'Quantity (Order)';
        PageCaptionLbl: Label 'Page';
        PositionCaptionLbl: Label 'Position';
        RegardsTextLbl: Label 'With best Regards';
        ShipmentQtyCaptionLbl: Label 'Qty. to Ship';
        ShippingQtyCaptionLbl: Label 'Shipping Qty.';
        ShipToAddressCaptionLbl: Label 'Ship-to Address';
        Text000: Label 'Salesperson';
        Text001: Label 'COPY';
        Text003: Label 'Page %1';
        WorkPackageCaptionLbl: Label 'Work Package';
        DocCaption: Text[20];
        SalesPersonText: Text[20];
        CopyText: Text[30];
        IndentStr: Text[30];
        ManagementText: array[3] of Text[30];
        ReferenceText: Text[30];
        CompanyAddrLeft: array[10] of Text[50];
        CompanyAddrRight: array[10] of Text[50];
        OldDimText: Text[75];
        ShipToAddr: array[10] of Text[100];
        DimText: Text[120];
        CompanyAddr: array[3] of Text[150];
        SenderWindow: Text[200];
        PlaceOfPerformance: Text[250];

    local procedure Info()
    begin
        if not PrintOnNotePaper then
            // start kvs001.nu
            if CompanyInfo.KVSKBALetterShortAddress <> '' then
                SenderWindow := CompanyInfo.KVSKBALetterShortAddress
            else
                // stop kvs001.nu
                SenderWindow :=
                  CompanyInfo.Name + '   ' +
                  CompanyInfo.Address + '   ' +
                  CompanyInfo."Post Code" + ' ' +
                  CompanyInfo.City + ' ' +
                  CompanyInfo.County;
    end;
}
