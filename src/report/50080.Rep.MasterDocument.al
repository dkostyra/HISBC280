report 50080 "HIS Master Document"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION Framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // CMA  Christian Marose
    // NU   Nino Ullmann
    // TMI  Thomas Milz
    // ---------------------------------------------------------------
    // No. Date        DEV      ToDo         Description
    // ---------------------------------------------------------------
    // 000 2017-01-10  TMI/CMA  29           Created
    // 001 2017-03-13  TMI      29           Fixes from Test Feedback
    //                                       - prevent printing Logo/Address when printing on notepaper
    //                                       - move init code from OnInitReport to OnPreReport trigger
    //                                       - correct totals (Bundle/CarryAmount) for alternatives
    //                                       - Block separator integrated in MainTableShipment
    // 002 2017-04-12  TMI      29           Fixes from Test/QS Feedback
    //                                       - Prevent emty line on formatted text lines
    //                                       - Enable heading control formatting (parameter 4)
    //                                       - support printing in header insert order instead of DocNo.
    //                                       - New functions to store/retrieve report settings
    //                                         - GetDefaultReportOption
    //                                         - GetOptionValue
    //                                         - SaveDefaultReportSettings
    // 003 2017-06-02  TMI      29           Continued caption changed
    // 004 2017-07-20  TMI      29       New Features
    //                                       - Enable formatted TotalTexts (new function: AddDocTotalFormattedText) (KT112)
    //                                       - Add additional heading lines and filler in HeadingLines/TotalTexts (KT112)
    //                                       - New Option "Print Comp. Addr. on Note" integrated (KT115)
    //                                       Bugfixing
    //                                       - Fix printing shipment lines
    //                                       - Correct default font usages (KT111)
    //                                       - Improve error message in case of missing Bundle/Subtotal Heading (KT117)
    // 005 2017-10-05  TMI      118      Bugfixing
    //                                       - new param to get filename added
    //                                       - Characteristics replaced by ItemAttribute
    // 006 2018-01-08  nu       227      Set all lines to 0.3pt
    // 007 2018-01-30  TMI      118      Bugfixing for SP5
    //                                   - Prevent printing CarryAmount on last pages
    //                                   - Improve error message for PWS
    //                                   - Fix empty line printing Beginning/After Texts
    // 008 2018-03-14  TMI      341      New function to process output files generated on the server
    //                                   - ProcessOutputFile
    // 009 2018-03-19  TMI      343      Include DocNoPrint in Layout
    // 010 2018-03-22  TMI      333      Prevent printer selection in RequestPage for WebClients
    //                                   - Duplicate formatted text lines removed in Layout
    // 011 2018-04-23  TMI      212      Additional fields for ServiceDocs added
    // 
    // ---------------------------------------------------------------
    // KUMAVISION ZPE
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // TMI  Thomas Milz
    // NU   Nino Ullmann
    // ---------------------------------------------------------------
    // No. Date        Dev ToDo  Description
    // ---------------------------------------------------------------
    // 001 2018-06-13  TMI 381   Fix CarryAmount in nested totals
    // 002 2018-06-25  TMI       Prevent printing useless pagebreaks on shipments
    // 003 2018-07-19  TMI       Bugfixes
    //                           - Fix footer margin/by additional rect
    //                           - Fix printing CarryAmount even if it is disabled
    // 004 2018-07-24  TMI 212   Layout extensions for ServiceDocs
    // 005 2018-08-07  NU        Fix BendMark
    // 006 2018-08-14  TMI       Fix overlapping
    // 007 2018-09-17  stw 0465  Delete Print Bar Code
    // 008 2018-10-30  DM        Transfer ZPE to BC
    // 009 2018-11-04  tme 0494  Variables LotNoPar, SerialNoPar enlarged to Code 50
    // 009 2018-11-22  tmi 0503  Prevent service line headings, if not needed
    // 010 2018-12-03  tme 0507  at Function AddDocHeading increase the Length Variables ColxValuePar 100
    // 011 2019-01-08  tmi 0520  Changed DocDate format in DataSet and layout in header
    // 012 2019-01-09  JOP 0515  New publisher added:
    //                             "OnBeforeInsertTmpDocTotalBufferInAddDocTotal"
    //                             "OnBeforeInsertTmpDocLineBufferInAddDocLine"
    //                             "OnBeforeAddDocVATClause"
    // 013 2019-01-23  tmi 0535  MainTableShipment: position col. widened
    //                           - new FormatShortDate function in Layout
    // 014 2019-01-31  tmi 0527  Prevent printing Shipment/Return-Date Caption, if not needed
    // 015 2019-01-31  tmi 0534  Fix visibility of NullPosition lines in ServiceDocs
    // 016 2019-02-13  tmi 0536  Temporary Enable/Use DefaultPrinter as PRINT function in WebClient for PDF generation
    // 017 2019-02-26  tmi 0555  Fix Header-Copytext Issue for item tracking appendix, by DummyGroup in layout
    // 018 2019-04-09  tmi       Add bundle/subtotal level check
    // 019 2019-05-23  tme 0602  Change find Printer and new Publisher OnAfterGetPrinterName
    // 020 2019-05-27  tmi 0604  New functions required for Service Doc Texts
    //                           - CheckAndAddDetailLineTextBuffer
    //                           - AddDocLine_LongTextDetail
    // 021 2020-03-19  tmi 0691  Item Tracking for ServiceDocs improved
    // 022 2020-11-12  tmi 0946  Save/Restore last settings added
    // 023 2021-01-27  tmi 0990  Fix additional Text lines in ReminderTab (Layout only)
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : PSA 10.00
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // TMI  Thomas Milz
    // ---------------------------------------------------------------
    // No. Date        DEV      ToDo         Description
    // ---------------------------------------------------------------
    // 001 2017-01-26  TMI      1387         Integration KFW MasterDoc
    // 002 2018-03-12  TMI      1894         Change to 2 lines per doc line
    // 
    // ----------------------------------------------
    // KUMAVISION AG
    // Module : Advance (Anzahlungen)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // TMI  Thomas Milz
    // ----------------------------------------------
    // No. Date        DEV      ToDo         Description
    // ----------------------------------------------
    // 001 2018-04-25  TMI      1949         AZ Extensions added
    //                                       - MainTableAZ added
    // 
    // 
    // HIS--------------------------------
    // 001  2022-01-18  DAKO                 FooterText 5-7 inserted
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HISMasterDocument.rdlc';

    Caption = 'Master Document';
    PDFFontEmbedding = true;
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(tmpDocHeaderBuffer; "Document Header Buffer")
        {
            DataItemTableView = SORTING("Entry No.") ORDER(Ascending);
            RequestFilterHeading = 'Sales Order';
            UseTemporary = true;
            column(Doc_Scope; "Doc Scope")
            {
            }
            column(Doc_Type; "Doc Type")
            {
            }
            column(Doc_No; "No.")
            {
            }
            column(Doc_NoOcc; "Doc. No. Occurrence")
            {
            }
            column(Doc_VersionNo; "Version No.")
            {
            }
            column(Doc_EntryNo; "Entry No.")
            {
            }
            dataitem(MasterCopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(OutputNo; Number)
                {
                }
                dataitem(StaticDocData; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(CopyText; CopyText)
                    {
                    }
                    column(PageCaption; C_KFW_PageCaption)
                    {
                    }
                    column(DocDateCaption; C_KFW_DateCaption)
                    {
                    }
                    column(ContinuedCaption; C_KFW_ContinuedCaption)
                    {
                    }
                    column(Doc_Caption; tmpDocHeaderBuffer."Doc Caption")
                    {
                    }
                    column(DocNo_Caption; tmpDocHeaderBuffer."Doc No. Caption")
                    {
                    }
                    column(DocNo_Print; tmpDocHeaderBuffer."Doc No. Print")
                    {
                    }
                    column(SenderWindow; tmpDocHeaderBuffer."Sender Window")
                    {
                    }
                    column(CompanyAddrBlock; tmpDocHeaderBuffer."Company Address" + tmpDocHeaderBuffer."Company Address 2")
                    {
                    }
                    column(DestAddrBlock; tmpDocHeaderBuffer."Destination Address" + tmpDocHeaderBuffer."Destination Address 2")
                    {
                    }
                    column(ShipToAddrBlock; tmpDocHeaderBuffer."Ship to Address" + tmpDocHeaderBuffer."Ship to Address 2")
                    {
                    }
                    column(InvoiceToAddrBlock; tmpDocHeaderBuffer."Invoice to Address" + tmpDocHeaderBuffer."Invoice to Address 2")
                    {
                    }
                    column(Doc_VersionInfo; tmpDocHeaderBuffer."Version Info")
                    {
                    }
                    column(DocumentID; tmpDocHeaderBuffer."Document ID")
                    {
                    }
                    column(Doc_Barcode; tmpDocHeaderBuffer."Bar Code")
                    {
                    }
                    column(Doc_Date; Format(tmpDocHeaderBuffer."Doc Date"))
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
                    column(DocHeaderDim_Caption; tmpDocHeaderBuffer.GetHeaderDimCaption)
                    {
                    }
                    column(DocHeaderDim_Text; GetDimText(tmpDocHeaderBuffer."Dimension Set ID"))
                    {
                    }
                    column(PositionCaption; tmpDocHeaderBuffer.GetPositionCaption)
                    {
                    }
                    column(NoCaption; tmpDocHeaderBuffer.GetNoCaption)
                    {
                    }
                    column(CrossRefNoCaption; CrossRefNoCaption)
                    {
                    }
                    column(DescriptionCaption; tmpDocHeaderBuffer.GetDescriptionCaption)
                    {
                    }
                    column(QuantityCaption; tmpDocHeaderBuffer.GetQuantityCaption)
                    {
                    }
                    column(UOMCaption; tmpDocHeaderBuffer.GetUOMCaption)
                    {
                    }
                    column(UnitPriceCaption; tmpDocHeaderBuffer.GetUnitPriceCaption)
                    {
                    }
                    column(DiscountCaption; DiscountCaption)
                    {
                    }
                    column(VATPercentCaption; tmpDocHeaderBuffer.GetVATPercentCaption)
                    {
                    }
                    column(AmountCaption; tmpDocHeaderBuffer.GetAmountCaption)
                    {
                    }
                    column(TotalCaption; tmpDocHeaderBuffer.GetTotalCaption)
                    {
                    }
                    column(ShipRetDateCaption; ShipmentReturnDateCaption)
                    {
                    }
                    column(LineDimCaption; tmpDocHeaderBuffer.GetLineDimCaption)
                    {
                    }
                    column(ShipToAddressCaption; tmpDocHeaderBuffer."Shipment Address Caption")
                    {
                    }
                    column(InvoiceToAddressCaption; tmpDocHeaderBuffer."Invoice Address Caption")
                    {
                    }
                    column(ShipmentMethodCaption; tmpDocHeaderBuffer."Shipment Method Caption")
                    {
                    }
                    column(PaymentTermsCaption; tmpDocHeaderBuffer."Payment Terms Caption")
                    {
                    }
                    column(Total_DueText; tmpDocHeaderBuffer."Total Due Text")
                    {
                    }
                    column(Total_Currency; tmpDocHeaderBuffer."Total Currency Text")
                    {
                    }
                    column(Total_AmountInclVAT; tmpDocHeaderBuffer."Total Amount incl. VAT")
                    {
                    }
                    column(Total_PaymentDiscountCaption; tmpDocHeaderBuffer."Payment Discount Caption")
                    {
                    }
                    column(Total_PaymentDiscount; tmpDocHeaderBuffer."Payment Discount")
                    {
                    }
                    column(CurrencyCode; tmpDocHeaderBuffer."Currency Code")
                    {
                    }
                    column(VAT_PriceInclVAT; tmpDocHeaderBuffer."Price incl. VAT")
                    {
                    }
                    column(VAT_BaseDiscountPercent; tmpDocHeaderBuffer."VAT Base Discount %")
                    {
                    }
                    column(VAT_VATAmount; tmpDocHeaderBuffer."VAT Amount")
                    {
                    }
                    column(VAT_TotalExclVAT; tmpDocHeaderBuffer."Total excl. VAT")
                    {
                    }
                    column(VAT_TotalInclVAT; tmpDocHeaderBuffer."Total incl.VAT")
                    {
                    }
                    column(VAT_TotalLCY; tmpDocHeaderBuffer."Total LCY")
                    {
                    }
                    column(VAT_PaymentDiscOnVAT; tmpDocHeaderBuffer."Payment Disc. on VAT")
                    {
                    }
                    column(VAT_TotalLineAmount; tmpDocHeaderBuffer."Total LineAmount")
                    {
                    }
                    column(VAT_InvDiscAmount; tmpDocHeaderBuffer."Inv. Disc. Amount")
                    {
                    }
                    column(VAT_TotalCaption; tmpDocHeaderBuffer."Total Caption")
                    {
                    }
                    column(VAT_SubtotalCaption; tmpDocHeaderBuffer.GetSubtotalCaption)
                    {
                    }
                    column(VAT_InvDiscountAmountCaption; tmpDocHeaderBuffer.GetInvDiscountAmountCaption)
                    {
                    }
                    column(VAT_VATAmountCaption; tmpDocHeaderBuffer."VAT Amount Caption")
                    {
                    }
                    column(VAT_TotalExclVATCaption; tmpDocHeaderBuffer."Total excl. VAT Caption")
                    {
                    }
                    column(VAT_TotalInclVATCaption; tmpDocHeaderBuffer."Total incl. VAT Caption")
                    {
                    }
                    column(VAT_VATDiscountAmountCaption; tmpDocHeaderBuffer.GetVATDiscountAmountCaption)
                    {
                    }
                    column(VAT_TotalText; tmpDocHeaderBuffer."Total Text")
                    {
                    }
                    column(VAT_PrintTotals; tmpDocHeaderBuffer."Print VAT Totals")
                    {
                    }
                    column(VAT_BaseCaption; tmpDocHeaderBuffer.GetVATBaseCaption)
                    {
                    }
                    column(VAT_AmountCaption; tmpDocHeaderBuffer.GetVATAmountCaption)
                    {
                    }
                    column(Prepmt_SpecCaption; tmpDocHeaderBuffer.GetPrepayment_SpecificationCaption)
                    {
                    }
                    column(Prepmt_VATAmountSpecCaption; tmpDocHeaderBuffer.GetPrepmtVATAmountSpecCaption)
                    {
                    }
                    column(Prepmt_TotalAmount; tmpDocHeaderBuffer."Prepayment Total Amount")
                    {
                    }
                    column(Prepmt_VATAmount; tmpDocHeaderBuffer."Prepayment VAT Amount")
                    {
                    }
                    column(Prepmt_PaymentTermsCaption; tmpDocHeaderBuffer.GetPrepmtPaymentTerms_DescriptionCaption)
                    {
                    }
                    column(Prepmt_PaymentTerms; tmpDocHeaderBuffer."Prepayment Payment Terms")
                    {
                    }
                    column(Shipment_OrderQuantityCaption; tmpDocHeaderBuffer."Order Quantity Caption")
                    {
                    }
                    column(Shipment_ShippedQuantityCaption; tmpDocHeaderBuffer."Shipped Quantity Caption")
                    {
                    }
                    column(Shipment_OutstandingQuantityCaption; tmpDocHeaderBuffer."Outstanding Quantity Caption")
                    {
                    }
                    column(LotNoCaption; tmpDocHeaderBuffer.GetLotNoCaption)
                    {
                    }
                    column(SerialNoCaption; tmpDocHeaderBuffer.GetSerialNoCaption)
                    {
                    }
                    column(DocumentDateCaption; tmpDocHeaderBuffer.GetDocumentDateCaption)
                    {
                    }
                    column(DocumentTypeCaption; tmpDocHeaderBuffer.GetDocumentTypeCaption)
                    {
                    }
                    column(DocumentNoCaption; tmpDocHeaderBuffer.GetDocumentNoCaption)
                    {
                    }
                    column(DueDateCaption; tmpDocHeaderBuffer.GetDueDateCaption)
                    {
                    }
                    column(OrigAmountCaption; tmpDocHeaderBuffer.GetOrigAmountCaption)
                    {
                    }
                    column(RemainingAmountCaption; tmpDocHeaderBuffer.GetRemainingAmountCaption)
                    {
                    }
                    column(WeightCaption; tmpDocHeaderBuffer.GetWeightCaption)
                    {
                    }
                    column(ServiceItemNoCaption; tmpDocHeaderBuffer.GetServiceItemNoCaption)
                    {
                    }
                    column(WarrantyCaption; tmpDocHeaderBuffer.GetWarrantyCaption)
                    {
                    }
                    column(RepairStatusCaption; tmpDocHeaderBuffer.GetRepairStatusCaption)
                    {
                    }
                    column(ResponseDateCaption; tmpDocHeaderBuffer.GetResponseDateCaption)
                    {
                    }
                    column(ResponseTimeCaption; tmpDocHeaderBuffer.GetResponseTimeCaption)
                    {
                    }
                    column(GroupCodeCaption; tmpDocHeaderBuffer.GetGroupCodeCaption)
                    {
                    }
                    column(ShelfCodeCaption; tmpDocHeaderBuffer.GetShelfCodeCaption)
                    {
                    }
                    column(AdditionalItemNoCaption; tmpDocHeaderBuffer.GetAdditionalItemNoCaption)
                    {
                    }
                    column(ServiceItemLineCaption; tmpDocHeaderBuffer.GetServiceItemLineCaption)
                    {
                    }
                    column(ServiceInvoiceLineCaption; tmpDocHeaderBuffer.GetServiceInvoiceLineCaption)
                    {
                    }
                    column(ServiceShipmentLineCaption; tmpDocHeaderBuffer.GetServiceShipmentLineCaption)
                    {
                    }
                    column(TypeCaption; tmpDocHeaderBuffer.GetTypeCaption)
                    {
                    }
                    column(VariantCaption; tmpDocHeaderBuffer.GetVariantCaption)
                    {
                    }
                    column(QuantityToConsumeCaption; tmpDocHeaderBuffer.GetQuantityToConsumeCaption)
                    {
                    }
                    column(QuantityConsumedCaption; tmpDocHeaderBuffer.GetQuantityConsumedCaption)
                    {
                    }
                    column(QuantityInvoicedCaption; tmpDocHeaderBuffer.GetQuantityInvoicedCaption)
                    {
                    }
                    column(LineValueCaption; tmpDocHeaderBuffer.GetLineValueCaption)
                    {
                    }
                    column(ResponseTimeHourCaption; tmpDocHeaderBuffer.GetResponseTimeHourCaption)
                    {
                    }
                    column(ServicePeriodCaption; tmpDocHeaderBuffer.GetServicePeriodCaption)
                    {
                    }
                    column(ServiceDiscountsCaption; tmpDocHeaderBuffer.GetServiceDiscountsCaption)
                    {
                    }
                    column(ServiceTypeCaption; tmpDocHeaderBuffer.GetServiceTypeCaption)
                    {
                    }
                    column(ServiceGroupCaption; tmpDocHeaderBuffer.GetServiceGroupCaption)
                    {
                    }
                    column(StartingDateCaption; tmpDocHeaderBuffer.GetStartingDateCaption)
                    {
                    }
                    column(ContractNoCaption; tmpDocHeaderBuffer.GetContractNoCaption)
                    {
                    }
                    column(ItemNoCaption; tmpDocHeaderBuffer.GetItemNoCaption)
                    {
                    }
                    column(ServiceLinesCaption; tmpDocHeaderBuffer.GetServiceLinesCaption)
                    {
                    }
                    column(AdditionalCaption1; tmpDocHeaderBuffer."Additional Caption 1")
                    {
                    }
                    column(AdditionalCaption2; tmpDocHeaderBuffer."Additional Caption 2")
                    {
                    }
                    column(AdditionalCaption3; tmpDocHeaderBuffer."Additional Caption 3")
                    {
                    }
                }
                dataitem(tmpDocHeadingBuffer; "Document Heading Buffer")
                {
                    DataItemLink = "Doc Scope" = FIELD("Doc Scope"), "Doc Type" = FIELD("Doc Type"), "No." = FIELD("No."), "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence"), "Version No." = FIELD("Version No.");
                    DataItemLinkReference = tmpDocHeaderBuffer;
                    DataItemTableView = SORTING("Doc Scope", "Doc Type", "No.", "Doc. No. Occurrence", "Version No.", "Entry No.");
                    UseTemporary = true;
                    column(DocHeading_Type; "Heading Type")
                    {
                    }
                    column(DocHeading_EntryNo; "Entry No.")
                    {
                    }
                    column(DocHeading_Col1Value; "Column Value 1")
                    {
                    }
                    column(DocHeading_Col1Format; "Column Format 1")
                    {
                    }
                    column(DocHeading_Col2Value; "Column Value 2")
                    {
                    }
                    column(DocHeading_Col2Format; "Column Format 2")
                    {
                    }
                    column(DocHeading_Col3Value; "Column Value 3")
                    {
                    }
                    column(DocHeading_Col3Format; "Column Format 3")
                    {
                    }
                    column(DocHeading_Col4Value; "Column Value 4")
                    {
                    }
                    column(DocHeading_Col4Format; "Column Format 4")
                    {
                    }
                    column(DocHeading_Col5Value; "Column Value 5")
                    {
                    }
                    column(DocHeading_Col5Format; "Column Format 5")
                    {
                    }
                }
                dataitem(MasterPageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(PageLoop_Number; Number)
                    {
                    }
                    dataitem(tmpDocHeaderLineBuffer; "Document Line Buffer")
                    {
                        DataItemLink = "Doc Scope" = FIELD("Doc Scope"), "Doc Type" = FIELD("Doc Type"), "Doc No." = FIELD("No."), "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence"), "Version No." = FIELD("Version No.");
                        DataItemLinkReference = tmpDocHeaderBuffer;
                        DataItemTableView = SORTING("Doc Scope", "Doc Type", "Doc No.", "Doc. No. Occurrence", "Version No.", "Table Type", "Line No.", "Detail Line No.", "Entry No.") ORDER(Ascending);
                        UseTemporary = true;
                        column(DocHeaderLine_EntryNo; "Entry No.")
                        {
                        }
                        column(DocHeaderLine_Text; GetBlobText)
                        {
                        }
                        column(DocHeaderLine_Format; "Line Format String")
                        {
                        }
                        column(DocHeaderLine_TextType; "Text Type")
                        {
                        }
                    }
                    dataitem(tmpDocLineBuffer; "Document Line Buffer")
                    {
                        DataItemLink = "Doc Scope" = FIELD("Doc Scope"), "Doc Type" = FIELD("Doc Type"), "Doc No." = FIELD("No."), "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence"), "Version No." = FIELD("Version No.");
                        DataItemLinkReference = tmpDocHeaderBuffer;
                        DataItemTableView = SORTING("Doc Scope", "Doc Type", "Doc No.", "Doc. No. Occurrence", "Version No.", "Table Type", "Line No.", "Detail Line No.", "Entry No.") ORDER(Ascending);
                        UseTemporary = true;
                        column(DocLine_TableType; "Table Type")
                        {
                        }
                        column(DocLine_LineNo; "Line No.")
                        {
                        }
                        column(DocLine_DetailLineNo; "Detail Line No.")
                        {
                        }
                        column(DocLine_Type; "Line Type")
                        {
                        }
                        column(DocLine_EntryNo; "Entry No.")
                        {
                        }
                        column(DocLine_SortTrigger1; "Sort Trigger 1")
                        {
                        }
                        column(DocLine_SortTrigger2; "Sort Trigger 2")
                        {
                        }
                        column(NewPageTrigger; NewPageTrigger)
                        {
                        }
                        column(NewBlockTrigger; NewBlockTrigger)
                        {
                        }
                        column(DocLine_Format; "Line Format String")
                        {
                        }
                        column(DocLine_BlobText; GetBlobText)
                        {
                        }
                        column(DocLine_Text; Text)
                        {
                        }
                        column(DocLine_TextType; "Text Type")
                        {
                        }
                        column(DocLine_PosNo; "Position No.")
                        {
                        }
                        column(DocLine_No; "No.")
                        {
                        }
                        column(DocLine_CrossRefNo; "Cross-Reference No.")
                        {
                        }
                        column(DocLine_Description; Description)
                        {
                        }
                        column(DocLine_Description2; "Description 2")
                        {
                        }
                        column(DocLine_Quantity; Quantity)
                        {
                        }
                        column(DocLine_UOM; "Unit of Measure")
                        {
                        }
                        column(DocLine_UnitPrice; "Unit Price")
                        {
                            AutoFormatExpression = tmpDocHeaderLineBuffer."Currency Code";
                            AutoFormatType = 2;
                        }
                        column(DocLine_LineDiscount; "Line Discount %")
                        {
                        }
                        column(DocLine_Amount; Amount)
                        {
                        }
                        column(DocLine_LineAmount; "Line Amount")
                        {
                            AutoFormatExpression = tmpDocHeaderLineBuffer."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(DocLine_VAT; "VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(DocLine_SubTotal; Subtotal)
                        {
                        }
                        column(DocLine_CarryAmount; "Carry Amount")
                        {
                        }
                        column(DocLine_ShortText3; "Short Text 3")
                        {
                        }
                        column(DocLine_ShortText2; "Short Text 2")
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
                        column(DocLine_DimText; GetDimText("Dimension Set ID"))
                        {
                        }
                        column(DocLine_QuantityOrig; "Quantity (Original)")
                        {
                            DecimalPlaces = 0 : 0;
                        }
                        column(DocLine_QuantityShipped; "Quantity Shipped")
                        {
                            DecimalPlaces = 0 : 0;
                        }
                        column(DocLine_QuantityOutstanding; "Quantity Outstanding")
                        {
                            DecimalPlaces = 0 : 0;
                        }
                        column(DocLine_ShortText1; "Short Text 1")
                        {
                        }
                        column(DocLine_LocationCode; "Location Code")
                        {
                        }
                        column(DocLine_ShipRetDate; Format("Posted Ship.-Rcpt. Date", 0, 1))
                        {
                        }
                        column(DocLine_LotNo; "Lot No.")
                        {
                        }
                        column(DocLine_SerialNo; "Serial No.")
                        {
                        }
                        column(DocLine_DocumentDate; "Document Date")
                        {
                        }
                        column(DocLine_ShortText4; "Short Text 4")
                        {
                        }
                        column(DocLine_DueDate; "Due Date")
                        {
                        }
                        column(DocLine_LineType; Type)
                        {
                        }
                        column(DocLine_VariantCode; "Variant Code")
                        {
                        }
                        column(DocLine_Weight; Weight)
                        {
                        }
                        column(DocLine_PriceUnit; "Price Unit")
                        {
                        }
                        column(DocLine_ServiceItemNo; "Service Item No.")
                        {
                        }
                        column(DocLine_RepairStatus; "Repair Status")
                        {
                        }
                        column(DocLine_Warranty; Warranty)
                        {
                        }
                        column(DocLine_ResponseDate; "Response Date")
                        {
                        }
                        column(DocLine_ResponseTime; "Response Time")
                        {
                        }
                        column(DocLine_GroupCode; "Group Code")
                        {
                        }
                        column(DocLine_ShelfCode; "Shelf Code")
                        {
                        }
                        column(DocLine_AdditionalItemNo; "Additional Item No.")
                        {
                        }
                        column(DocLine_ResponseTimeHour; "Response Time (Hour)")
                        {
                        }
                        column(DocLine_ContractNo; "Contract No.")
                        {
                        }
                        column(DocLine_QuantityConsumed; "Quantity (Consumed)")
                        {
                        }
                        column(DocLine_QuantityInvoiced; "Quantity (Invoiced)")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            AltUnitPrice := '';
                            AltLineAmount := '';

                            if "Print Page Break" then
                                ForceNewPage;

                            if "Print new Line Block" then
                                ForceNewLineBlock;

                            if "Table Type" = "Table Type"::MainTable then begin
                                PrintCarryAmount := true;
                            end;

                            if (DocLine_LastLineNo > 0) and (DocLine_LastLineNo <> "Line No.")
                            then begin
                                if "Line Type" <> "Line Type"::CommentLine then begin
                                    ForceNewLineBlock;
                                end;
                            end;

                            if "Line Type" = "Line Type"::AlternativeLine then begin
                                // Start ZPE008.dm
                                // AltUnitPrice := '('+FORMAT("Unit Price",0,ApplicationManagement.AutoFormatTranslate(1,tmpDocHeaderBuffer."Currency Code"))+')';
                                // AltLineAmount := '('+FORMAT("Line Amount",0,ApplicationManagement.AutoFormatTranslate(1,tmpDocHeaderBuffer."Currency Code"))+')';
                                AltUnitPrice := '(' + Format("Unit Price", 0, AutoFormatManagement.AutoFormatTranslate(1, tmpDocHeaderBuffer."Currency Code")) + ')';
                                AltLineAmount := '(' + Format("Line Amount", 0, AutoFormatManagement.AutoFormatTranslate(1, tmpDocHeaderBuffer."Currency Code")) + ')';
                                // Stop ZPE008.dm
                                // start kfw001.tmi
                                "Line Amount" := 0;
                                // stop kfw001.tmi
                            end;

                            case Type of
                                Type::Subtotal:
                                    begin
                                        if SubTotalLevel >= ArrayLen(SubTotalOnLevel) then begin
                                            Error(C_KFW_MaxSubtotalLevel, SubTotalLevel);
                                        end;

                                        SubTotalLevel += 1;
                                        SubTotalOnLevel[SubTotalLevel] := 0;
                                        IsBundleOnLevel[SubTotalLevel] := false;
                                        // start zpe001.tmi
                                        CarryAmountOnLevel[SubTotalLevel] := 0;
                                        // stop zpe001.tmi
                                    end;

                                Type::Bundle:
                                    begin
                                        if SubTotalLevel >= ArrayLen(SubTotalOnLevel) then begin
                                            Error(C_KFW_MaxSubtotalLevel, SubTotalLevel);
                                        end;

                                        SubTotalLevel += 1;
                                        SubTotalOnLevel[SubTotalLevel] := 0;
                                        IsBundleOnLevel[SubTotalLevel] := true;
                                        // start zpe001.tmi
                                        CarryAmountOnLevel[SubTotalLevel] := 0;
                                        // stop zpe001.tmi
                                    end;

                                Type::"End-Subtotal/Bundle":
                                    begin
                                        // start KFW004.tmi + KFW007.tmi
                                        if SubTotalLevel <= 0 then begin
                                            Error(C_KFW_MinSubtotalLevel, tmpDocHeaderBuffer."No.", "Line No.");
                                        end;
                                        // stop KFW004.tmi + KFW007.tmi

                                        // start zpe001.tmi
                                        "Carry Amount" := CarryAmountOnLevel[SubTotalLevel];
                                        // stop zpe001.tmi
                                        Subtotal := SubTotalOnLevel[SubTotalLevel];
                                        if SubTotalLevel > 0 then begin
                                            SubTotalLevel -= 1;
                                        end;

                                        if SubTotalLevel > 0 then begin
                                            SubTotalOnLevel[SubTotalLevel] += Subtotal;
                                            if IsBundleOnLevel[SubTotalLevel] then begin
                                                Subtotal := 0;
                                                // start zpe001.tmi
                                                //  END ELSE BEGIN
                                                //    "Carry Amount" := Subtotal;
                                                //  END;
                                                //END ELSE BEGIN
                                                //  "Carry Amount" := Subtotal;
                                            end;
                                            // stop zpe001.tmi
                                        end;
                                    end;

                                Type::"Charge (Item)", Type::"Fixed Asset", Type::"G/L Account", Type::Item, Type::Resource:
                                    begin
                                        if SubTotalLevel > 0 then begin
                                            SubTotalOnLevel[SubTotalLevel] += "Line Amount";
                                            // start zpe001.tmi
                                            CarryAmountOnLevel[SubTotalLevel] += "Line Amount";
                                            // stop zpe001.tmi
                                            if IsBundleOnLevel[SubTotalLevel] then begin
                                                "Line Amount" := 0;
                                                "Unit Price" := 0;
                                                "Line Discount %" := 0;
                                                "VAT %" := 0;
                                            end;
                                        end else begin
                                            "Carry Amount" := "Line Amount";
                                        end;
                                    end;
                            end;
                            DocLine_LastLineNo := "Line No.";
                        end;

                        trigger OnPostDataItem()
                        begin
                            // start ZPE018.tmi
                            if SubTotalLevel <> 0 then begin
                                Error(C_KFW_STBundleStartWithoutEndFound, tmpDocHeaderBuffer."No.");
                            end;
                            // stop ZPE018.tmi
                        end;

                        trigger OnPreDataItem()
                        begin
                            // start zpe001.tmi
                            //SubTotalNew := 0;
                            Clear(CarryAmountOnLevel);
                            // stop zpe001.tmi
                            SubTotalLevel := 0;
                            DocLine_LastLineNo := 0;
                            Clear(SubTotalOnLevel);
                            Clear(IsBundleOnLevel);
                        end;
                    }
                    dataitem(tmpDocFooterLineBuffer; "Document Line Buffer")
                    {
                        DataItemLink = "Doc Scope" = FIELD("Doc Scope"), "Doc Type" = FIELD("Doc Type"), "Doc No." = FIELD("No."), "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence"), "Version No." = FIELD("Version No.");
                        DataItemLinkReference = tmpDocHeaderBuffer;
                        DataItemTableView = SORTING("Doc Scope", "Doc Type", "Doc No.", "Doc. No. Occurrence", "Version No.", "Table Type", "Line No.", "Detail Line No.", "Entry No.") ORDER(Ascending);
                        UseTemporary = true;
                        column(DocFooterLine_EntryNo; "Entry No.")
                        {
                        }
                        column(DocFooterLine_Text; GetBlobText)
                        {
                        }
                        column(DocFooterLine_Format; "Line Format String")
                        {
                        }
                        column(DocFooterLine_TextType; "Text Type")
                        {
                        }
                    }
                    dataitem(tmpDocTotalBuffer; "Document Total Buffer")
                    {
                        DataItemLink = "Doc Scope" = FIELD("Doc Scope"), "Doc Type" = FIELD("Doc Type"), "No." = FIELD("No."), "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence"), "Version No." = FIELD("Version No.");
                        DataItemLinkReference = tmpDocHeaderBuffer;
                        DataItemTableView = SORTING("Doc Scope", "Doc Type", "No.", "Doc. No. Occurrence", "Version No.", "Entry No.") ORDER(Ascending);
                        UseTemporary = true;
                        column(DocTotal_LineType; "Line Type")
                        {
                        }
                        column(DocTotal_Text; Text)
                        {
                        }
                        column(DocTotal_Amount; Amount)
                        {
                        }
                        column(DocTotal_CurrencyCode; "Currency Code")
                        {
                        }
                        column(DocTotal_Date; Date)
                        {
                        }
                        column(DocTotal_BlobText; GetBlobText)
                        {
                        }
                    }
                    dataitem(tmpDocVATInfoBuffer; "Document VAT Info Buffer")
                    {
                        DataItemLink = "Doc Scope" = FIELD("Doc Scope"), "Doc Type" = FIELD("Doc Type"), "Doc No." = FIELD("No."), "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence"), "Version No." = FIELD("Version No.");
                        DataItemLinkReference = tmpDocHeaderBuffer;
                        DataItemTableView = SORTING("Doc Scope", "Doc Type", "Doc No.", "Doc. No. Occurrence", "Version No.", "VAT Line Type", "Entry No.") ORDER(Ascending);
                        UseTemporary = true;
                        column(VATInfo_Type; "VAT Line Type")
                        {
                        }
                        column(VATInfo_Caption; Format("VAT Type Caption"))
                        {
                        }
                        column(VATInfo_EntryNo; "Entry No.")
                        {
                        }
                        column(VATInfo_VATPercentCaption; FieldCaption("VAT %"))
                        {
                        }
                        column(VATInfo_VATBaseCaption; FieldCaption("VAT Base"))
                        {
                        }
                        column(VATInfo_VATAmountCaption; FieldCaption("VAT Amount"))
                        {
                        }
                        column(VATInfo_VATIdentifierCaption; FieldCaption("VAT Identifier"))
                        {
                        }
                        column(VATInfo_LineAmountCaption; FieldCaption("Line Amount"))
                        {
                        }
                        column(VATInfo_InvDiscBaseAmountCaption; FieldCaption("Inv. Disc. Base Amount"))
                        {
                        }
                        column(VATInfo_InvDiscAmountCaption; FieldCaption("Invoice Discount Amount"))
                        {
                        }
                        column(VATInfo_VATClauseCodeCaption; FieldCaption("VAT Clause Code"))
                        {
                        }
                        column(VATInfo_DescriptionCaption; FieldCaption(Description))
                        {
                        }
                        column(VATInfo_Description2Caption; FieldCaption("Description 2"))
                        {
                        }
                        column(VATInfo_VATPercent; "VAT %")
                        {
                        }
                        column(VATInfo_VATBase; "VAT Base")
                        {
                        }
                        column(VATInfo_VATAmount; "VAT Amount")
                        {
                        }
                        column(VATInfo_VATIdentifier; "VAT Identifier")
                        {
                        }
                        column(VATInfo_LineAmount; "Line Amount")
                        {
                        }
                        column(VATInfo_InvDiscBaseAmount; "Inv. Disc. Base Amount")
                        {
                        }
                        column(VATInfo_InvDiscAmount; "Invoice Discount Amount")
                        {
                        }
                        column(VATInfo_VATClauseCode; "VAT Clause Code")
                        {
                        }
                        column(VATInfo_Description; Description)
                        {
                        }
                        column(VATInfo_Description2; "Description 2")
                        {
                        }
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    NewPageTrigger := 0;
                    NewBlockTrigger := 0;
                    DocLine_LastLineNo := 0;
                    ForceNewLineBlock;

                    if Number > 1 then begin
                        CopyText := C_KFW_CopyText;
                    end;
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview then begin
                        PrintSuccessfull := true;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");
                DocTextTranslation.GetLanguage(tmpDocHeaderBuffer."Language Code");

                // Prevent printing of unused captions
                DiscountCaption := '';
                if "Print Discount Caption" then begin
                    DiscountCaption := GetDiscountCaption;
                end;
                CrossRefNoCaption := '';
                if "Print Cross Ref. No. Caption" then begin
                    CrossRefNoCaption := GetCrossRefNoCaption;
                end;
                // start zpe014.tmi
                ShipmentReturnDateCaption := '';
                if tmpDocHeaderBuffer."Print Ship.Ret.Date Caption" then begin
                    ShipmentReturnDateCaption := tmpDocHeaderBuffer."Shipment Return Date Caption";
                end;
                // stop zpe014.tmi

                // START ZPE007.stw
                // Clear Barcode if not needed
                // PrintBarcode := TRUE;
                // IF NOT CompanyInfo."Print Barcode" THEN BEGIN
                //  CLEAR("Bar Code");
                // END;
                // STOP PSA007.stw
            end;

            trigger OnPreDataItem()
            begin
                // Disable Printing from PREVIEW
                if CurrReport.Preview then;
            end;
        }
        dataitem(StaticData; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
            column(DefaultFont; CompanyInfo.GetDocumentDefaultFont)
            {
            }
            column(DefaultFontSize; Format(CompanyInfo."Doc. Default Font Size"))
            {
            }
            column(Heading_Right_BorderStyle; Format(CompanyInfo."Doc.Heading Right Border Style"))
            {
            }
            column(Heading_Line_BorderStyle; Format(CompanyInfo."Doc.Heading Line Border Style"))
            {
            }
            column(LogoPicture; CompanyInfo.Picture)
            {
            }
            column(LogoPos; LogoPos)
            {
            }
            column(PrintCarryAmount; Format(CompanyInfo."Print Carry Amount", 0, 2))
            {
            }
            column(PrintOnNote; Format(PrintOnNotePaper, 0, 2))
            {
            }
            column(PrintAdditionalFeeNote; DisplayAdditionalFeeNote)
            {
            }
            column(CompanyAddrPos; Format(CompanyAddrPos, 0, 2))
            {
            }
            column(PrintLineBlockSeparator; Format(CompanyInfo."Doc. Line Block Separator", 0, 2))
            {
            }

            trigger OnPreDataItem()
            begin
                // disable CarryAmount if there are no MainTableEntries
                if not PrintCarryAmount then begin
                    CompanyInfo."Print Carry Amount" := 0;
                end;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        // start kfw001.tmi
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
                    // start kfw004.tmi
                    CompanyAddrPos := 3;
                    // stop kfw004.tmi
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    LogoPos := 2;
                    // start kfw004.tmi
                    CompanyAddrPos := 3;
                    // stop kfw004.tmi
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    LogoPos := 3;
                    // start kfw004.tmi
                    CompanyAddrPos := 1;
                    // stop kfw004.tmi
                end;
        end;

        // start kfw004.tmi
        //IF PrintOnNotePaper THEN
        //  LogoPos := 0;
        if PrintOnNotePaper then begin
            if not CompanyInfo."Print Comp. Addr. on Note" then begin
                CompanyAddrPos := 0;
            end;
            LogoPos := 0;
        end;
        // stop kfw004.tmi

        if (LogoPos > 0) and not PrintOnNotePaper then
            CompanyInfo.CalcFields(Picture);

        HeadingLineNo := 0;
        PrintCarryAmount := false;
        // stop kfw001.tmi
    end;

    var
        C_KFW_OutFileName: Label 'Report%1.%2';
        C_KFW_CopyText: Label 'COPY';
        C_KFW_PageCaption: Label 'Page';
        C_KFW_DateCaption: Label 'Date';
        C_KFW_ContinuedCaption: Label 'Continued';
        C_KFW_LocalCurrency: Label 'Local Currency';
        C_KFW_MaxSubtotalLevel: Label 'Maximum Sublevel (%1) reached.';
        C_KFW_DefaultReportSettingEntry: Label 'KFWUserDefault';
        C_KFW_MinSubtotalLevel: Label 'BundleSubtotal end without corresponding heading found (DocNo. %1, Line No. %2).';
        GLSetup: Record "General Ledger Setup";
        CompanyInfo: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        Language: Record Language;
        DocTextTranslation: Record "Document Text Translation";
        ObjectOptions: Record "Object Options";
        AutoFormatManagement: Codeunit AutoFormatManagement;
        DocDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        CopyText: Text[30];
        AltUnitPrice: Text[30];
        AltLineAmount: Text[30];
        DiscountCaption: Text[30];
        CrossRefNoCaption: Text[50];
        DefaultParameters: Text;
        ShipmentReturnDateCaption: Text;
        SubTotalOnLevel: array[10] of Decimal;
        CarryAmountOnLevel: array[10] of Decimal;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        LogoPos: Integer;
        NewPageTrigger: Integer;
        NewBlockTrigger: Integer;
        HeadingLineNo: Integer;
        ClientReportID: Integer;
        DocHeaderLine_No: Integer;
        DocFooterLine_No: Integer;
        DocLine_EntryNo: Integer;
        DocLine_LastLineNo: Integer;
        TotalEntryNo: Integer;
        DocVATInfoEntry_No: Integer;
        SubTotalLevel: Integer;
        HeaderEntryNo: Integer;
        CompanyAddrPos: Integer;
        ShowInternalInfo: Boolean;
        DisplayAdditionalFeeNote: Boolean;
        PrintOnNotePaper: Boolean;
        IsBundleOnLevel: array[10] of Boolean;
        PrintSuccessfull: Boolean;
        PrintCarryAmount: Boolean;
        DefaultParametersRead: Boolean;
        C_KFW_DownloadCaption: Label 'Download File';
        C_KFW_DownloadFailed: Label 'Download server file %1 failed';
        C_KFW_UnknownReportFormat: Label 'Unknown report format %1 found.';
        C_KFW_InvalidOutputModeWebClient: Label 'Printer Selection ist not available on WebClient.';
        C_KFW_STBundleStartWithoutEndFound: Label 'Bundle-/Subtotal heading without corresponding footer found (DocNo. %1).';
        C_KFW_LastReportSettingEntry: Label 'KFWUserLastSetting';

    local procedure ForceNewPage()
    begin
        NewPageTrigger += 1;
    end;

    local procedure ForceNewLineBlock()
    begin
        if CompanyInfo."Doc. Line Block Separator" <> CompanyInfo."Doc. Line Block Separator"::" "
        then begin
            NewBlockTrigger += 1;
        end;
    end;

    local procedure GetDimText(DimSetIDPar: Integer) DimText: Text
    var
        DimSetEntryLoc: Record "Dimension Set Entry";
    begin
        DimText := '';
        if not ShowInternalInfo then
            exit;

        with DimSetEntryLoc do begin
            SetRange("Dimension Set ID", DimSetIDPar);
            if not FindSet then
                exit;

            repeat
                if DimText = '' then
                    DimText := StrSubstNo('%1 - %2', "Dimension Code", "Dimension Value Code")
                else
                    DimText := StrSubstNo('%1; %2 - %3', DimText, "Dimension Code", "Dimension Value Code");
            until Next = 0;
        end;
    end;

    local procedure _DocInitFunctions()
    begin
    end;

    [Scope('Internal')]
    procedure InitMaster(ReportIDPar: Integer; NoOfCopiesPar: Integer; PrintOnNotePar: Boolean; ShowInternalInfoPar: Boolean)
    begin
        tmpDocHeaderBuffer.DeleteAll;
        tmpDocLineBuffer.DeleteAll;

        ClientReportID := ReportIDPar;
        NoOfCopies := NoOfCopiesPar;
        PrintOnNotePaper := PrintOnNotePar;
        ShowInternalInfo := ShowInternalInfoPar;
        // start kfw002.tmi
        HeaderEntryNo := 0;
        // stop kfw002.tmi
    end;

    [Scope('Internal')]
    procedure AddDocHeader(DocHeaderPar: Record "Document Header Buffer")
    begin
        with tmpDocHeaderBuffer do begin
            Init;
            TransferFields(DocHeaderPar);
            // start kfw002.tmi
            HeaderEntryNo += 1;
            "Entry No." := HeaderEntryNo;
            // stop kfw002.tmi
            //IF CONFIRM('CreateHeader %1/%2/%3/%4/%5',TRUE,
            //  "Doc Scope","Doc Type","No.","Doc. No. Occurrence","Version No.") THEN;
            Insert;
        end;

        DocHeaderLine_No := 0;
        DocFooterLine_No := 0;
        DocLine_EntryNo := 0;
        TotalEntryNo := 0;
        DocVATInfoEntry_No := 0;
    end;

    [Scope('Internal')]
    procedure UpdateDocHeader(DocHeaderPar: Record "Document Header Buffer")
    begin
        with tmpDocHeaderBuffer do begin
            if Get(DocHeaderPar."Doc Scope", DocHeaderPar."Doc Type", DocHeaderPar."No.", DocHeaderPar."Doc. No. Occurrence", DocHeaderPar."Version No.")
            then begin
                TransferFields(DocHeaderPar);
                // start kfw002.tmi
                "Entry No." := HeaderEntryNo;
                // stop kfw002.tmi
                Modify;
            end else begin
                Init;
                TransferFields(DocHeaderPar);
                // start kfw002.tmi
                HeaderEntryNo += 1;
                "Entry No." := HeaderEntryNo;
                // stop kfw002.tmi
                Insert;
            end;
        end;
    end;

    local procedure _DocHeadingFunctions()
    begin
    end;

    [Scope('Internal')]
    procedure AddDocHeading(DocHeaderPar: Record "Document Header Buffer"; TypePar: Option; Col1ValuePar: Text[100]; Col1FormatPar: Text[100]; Col2ValuePar: Text[100]; Col2FormatPar: Text[100]; Col3ValuePar: Text[100]; Col3FormatPar: Text[100]; Col4ValuePar: Text[100]; Col4FormatPar: Text[100]; Col5ValuePar: Text[100]; Col5FormatPar: Text[100])
    begin
        with tmpDocHeadingBuffer do begin
            Init;
            HeadingLineNo += 1;
            "Doc Scope" := DocHeaderPar."Doc Scope";
            "Doc Type" := DocHeaderPar."Doc Type";
            "No." := DocHeaderPar."No.";
            "Doc. No. Occurrence" := DocHeaderPar."Doc. No. Occurrence";
            "Version No." := DocHeaderPar."Version No.";
            "Entry No." := HeadingLineNo;

            "Heading Type" := TypePar;
            "Column Value 1" := Col1ValuePar;
            "Column Format 1" := Col1FormatPar;
            "Column Value 2" := Col2ValuePar;
            "Column Format 2" := Col2FormatPar;
            "Column Value 3" := Col3ValuePar;
            "Column Format 3" := Col3FormatPar;
            "Column Value 4" := Col4ValuePar;
            "Column Format 4" := Col4FormatPar;
            "Column Value 5" := Col5ValuePar;
            "Column Format 5" := Col5FormatPar;
            Insert;
        end;
    end;

    local procedure _DocLineFunctions()
    begin
    end;

    [Scope('Internal')]
    procedure AddDocHeaderLine(DocHeaderPar: Record "Document Header Buffer"; TextPar: Text; FormatPar: Text; TextTypePar: Option)
    begin
        with tmpDocHeaderLineBuffer do begin
            DocHeaderLine_No += 1;
            InitLine(DocHeaderPar, "Table Type"::DocHeaderText);
            "Line No." := DocHeaderLine_No;
            "Text Type" := TextTypePar;
            SetBlobText(TextPar);
            "Line Format String" := FormatPar;
            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddDocLine_LongText(DocHeaderPar: Record "Document Header Buffer"; TableTypePar: Option; LineNoPar: Integer; LineTypePar: Option; TextPar: Text; FormatPar: Text; TextTypePar: Option)
    begin
        with tmpDocLineBuffer do begin
            DocLine_EntryNo += 1;
            InitLine(DocHeaderPar, TableTypePar); //"Table Type"::MainTable);
            "Line No." := LineNoPar;
            "Line Type" := LineTypePar;
            "Entry No." := DocLine_EntryNo;
            "Text Type" := TextTypePar;
            SetBlobText(TextPar);
            "Line Format String" := FormatPar;
            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddDocLine_LongTextDetail(DocHeaderPar: Record "Document Header Buffer"; TableTypePar: Option; LineNoPar: Integer; DetailLineNoPar: Integer; LineTypePar: Option; TextPar: Text; FormatPar: Text; TextTypePar: Option)
    begin
        // Add a details DocLine including DetailsLineNo (for ServiceDocs)
        // start zpe020.tmi
        with tmpDocLineBuffer do begin
            DocLine_EntryNo += 1;
            InitLine(DocHeaderPar, TableTypePar); //"Table Type"::MainTable);
            "Line No." := LineNoPar;
            "Detail Line No." := DetailLineNoPar;
            "Line Type" := LineTypePar;
            "Entry No." := DocLine_EntryNo;
            "Text Type" := TextTypePar;
            SetBlobText(TextPar);
            "Line Format String" := FormatPar;
            Insert;
        end;
        // stop zpe020.tmi
    end;

    [Scope('Internal')]
    procedure AddDocLine_Text(DocHeaderPar: Record "Document Header Buffer"; TableTypePar: Option; LineNoPar: Integer; LineTypePar: Option; TextPar: Text[250]; FormatPar: Text)
    begin
        with tmpDocLineBuffer do begin
            DocLine_EntryNo += 1;
            InitLine(DocHeaderPar, TableTypePar);
            "Line No." := LineNoPar;
            "Line Type" := LineTypePar;
            "Entry No." := DocLine_EntryNo;
            Description := TextPar;
            "Line Format String" := FormatPar;
            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddDocLine(var DocHeaderVal: Record "Document Header Buffer"; DocLinePar: Record "Document Line Buffer")
    begin
        with tmpDocLineBuffer do begin
            DocLine_EntryNo += 1;
            Init;
            TransferFields(DocLinePar);
            "Entry No." := DocLine_EntryNo;
            //IF CONFIRM('CreateLine %1/%2/%3/%4/%5/%6/%7/%8/%9',TRUE,
            //  "Doc Scope","Doc Type","Doc No.","Doc. No. Occurrence","Version No.","Table Type","Line No.","Detail Line No.","Entry No.") THEN;
            // start zpe012.jop
            OnBeforeInsertTmpDocLineBufferInAddDocLine(tmpDocLineBuffer, DocHeaderVal, DocLinePar);
            // stop zpe012.jop
            Insert;

            // Enable printing of needed captions
            if "Line Discount %" <> 0 then begin
                DocHeaderVal."Print Discount Caption" := true;
            end;
            if "Cross-Reference No." <> '' then begin
                DocHeaderVal."Print Cross Ref. No. Caption" := true;
            end;
            // start zpe014.tmi
            if tmpDocLineBuffer."Posted Ship.-Rcpt. Date" <> 0D then begin
                DocHeaderVal."Print Ship.Ret.Date Caption" := true;
            end;
            // stop zpe014.tmi
        end;
    end;

    [Scope('Internal')]
    procedure AddDocFooterLine(DocHeaderPar: Record "Document Header Buffer"; TextPar: Text; FormatPar: Text; TextTypePar: Option)
    begin
        with tmpDocFooterLineBuffer do begin
            DocFooterLine_No += 1;
            InitLine(DocHeaderPar, "Table Type"::DocFooterText);
            "Line No." := DocFooterLine_No;
            "Text Type" := TextTypePar;
            SetBlobText(TextPar);
            "Line Format String" := FormatPar;
            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddDocPrepaymentLine(DocLinePar: Record "Document Line Buffer")
    begin
        with tmpDocLineBuffer do begin
            DocLine_EntryNo += 1;
            Init;
            TransferFields(DocLinePar);
            "Entry No." := DocLine_EntryNo;
            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddItemTrackingHeading(DocHeaderPar: Record "Document Header Buffer"; TableTypePar: Option; LineNoPar: Integer; FormatPar: Text[250]; LotNoCaptionPar: Text[50]; SerialNoCaptionPar: Text[50]; QuantityCaptionPar: Text[30])
    begin
        with tmpDocLineBuffer do begin
            DocLine_EntryNo += 1;
            InitLine(DocHeaderPar, TableTypePar);
            "Line Type" := "Line Type"::ItemTrackingHeading;
            "Line No." := LineNoPar;
            "Entry No." := DocLine_EntryNo;
            "Line Format String" := FormatPar;
            "Short Text 1" := LotNoCaptionPar;
            "Short Text 2" := SerialNoCaptionPar;
            "Short Text 3" := QuantityCaptionPar;
            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddItemTrackingLine(DocHeaderPar: Record "Document Header Buffer"; TableTypePar: Option; LineNoPar: Integer; FormatPar: Text[250]; PositionNoPar: Code[20]; DescriptionPar: Text[250]; ItemNoPar: Code[20]; LotNoPar: Code[50]; SerialNoPar: Code[50]; QuantityPar: Decimal; SortTrigger1Par: Text[30])
    begin
        with tmpDocLineBuffer do begin
            DocLine_EntryNo += 1;
            InitLine(DocHeaderPar, TableTypePar);
            "Line Type" := "Line Type"::ItemTrackingLine;
            "Line No." := LineNoPar;
            "Entry No." := DocLine_EntryNo;
            "Line Format String" := FormatPar;
            "Position No." := PositionNoPar;
            "No." := ItemNoPar;
            Description := DescriptionPar;
            "Lot No." := LotNoPar;
            "Serial No." := SerialNoPar;
            Quantity := QuantityPar;
            "Sort Trigger 1" := SortTrigger1Par;
            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure CheckAndAddDocTextBuffer(DocHeaderPar: Record "Document Header Buffer"; DocPosPar: Option; LineFormatPar: Text; var TextBufferVar: Text; TextPar: Text; FormattedTextPar: Text; LastLinePar: Boolean; NewBlockPar: Boolean; HasFormattedTextPar: Boolean): Boolean
    begin
        if TextPar <> '' then begin
            if TextBufferVar <> '' then begin
                TextBufferVar := TextBufferVar + ' ' + TextPar;
            end else begin
                TextBufferVar := TextPar;
            end;
        end;
        // start kfw002.tmi + kfw007.tmi
        //IF LastLinePar OR NewBlockPar OR HasFormattedTextPar THEN BEGIN
        //IF (LastLinePar OR NewBlockPar OR HasFormattedTextPar) AND (TextBufferVar <> '')
        if (LastLinePar or NewBlockPar or HasFormattedTextPar) and
           ((TextBufferVar <> '') or ((TextBufferVar = '') and not HasFormattedTextPar)) // ensure to print empty lines
        then begin
            // stop kfw002.tmi + kfw007.tmi
            if DocPosPar = tmpDocLineBuffer."Line Type"::DocHeaderLine then begin
                AddDocHeaderLine(DocHeaderPar, TextBufferVar, LineFormatPar, tmpDocLineBuffer."Text Type"::"Long Text");
            end else begin
                AddDocFooterLine(DocHeaderPar, TextBufferVar, LineFormatPar, tmpDocLineBuffer."Text Type"::"Long Text");
            end;
            TextBufferVar := '';
        end;
        if HasFormattedTextPar then begin
            if DocPosPar = tmpDocLineBuffer."Line Type"::DocHeaderLine then begin
                AddDocHeaderLine(DocHeaderPar, FormattedTextPar, LineFormatPar, tmpDocLineBuffer."Text Type"::"Formatted Text");
            end else begin
                AddDocFooterLine(DocHeaderPar, FormattedTextPar, LineFormatPar, tmpDocLineBuffer."Text Type"::"Formatted Text");
            end;
        end;
        exit(false)
    end;

    [Scope('Internal')]
    procedure CheckAndAddLineTextBuffer(DocHeaderPar: Record "Document Header Buffer"; TableTypePar: Option; LineNoPar: Integer; LinePosPar: Option; LineFormatPar: Text; var TextBufferVar: Text; TextPar: Text; FormattedTextPar: Text; LastLinePar: Boolean; NewBlockPar: Boolean; HasFormattedTextPar: Boolean): Boolean
    begin
        if TextPar <> '' then begin
            if TextBufferVar <> '' then begin
                TextBufferVar := TextBufferVar + ' ' + TextPar;
            end else begin
                TextBufferVar := TextPar;
            end;
        end;
        // start kfw002.tmi + kfw007.tmi
        //IF LastLinePar OR NewBlockPar OR HasFormattedTextPar THEN BEGIN
        //IF (LastLinePar OR NewBlockPar OR HasFormattedTextPar) AND (TextBufferVar <> '')
        if (LastLinePar or NewBlockPar or HasFormattedTextPar) and
           ((TextBufferVar <> '') or ((TextBufferVar = '') and not HasFormattedTextPar)) // ensure to print empty lines
        then begin
            // stop kfw002.tmi + kfw007.tmi
            AddDocLine_LongText(DocHeaderPar, TableTypePar, LineNoPar, LinePosPar, TextBufferVar, LineFormatPar,
              tmpDocLineBuffer."Text Type"::"Long Text");
            TextBufferVar := '';
        end;
        if HasFormattedTextPar then begin
            AddDocLine_LongText(DocHeaderPar, TableTypePar, LineNoPar, LinePosPar, FormattedTextPar, LineFormatPar,
              tmpDocLineBuffer."Text Type"::"Formatted Text");
        end;
        exit(false);
    end;

    [Scope('Internal')]
    procedure CheckAndAddDetailLineTextBuffer(DocHeaderPar: Record "Document Header Buffer"; TableTypePar: Option; LineNoPar: Integer; DetailLineNoPar: Integer; LinePosPar: Option; LineFormatPar: Text; var TextBufferVar: Text; TextPar: Text; FormattedTextPar: Text; LastLinePar: Boolean; NewBlockPar: Boolean; HasFormattedTextPar: Boolean): Boolean
    begin
        // Collect and add detail line texts for DetailLines (for ServiceDocs)
        // start zpe020.tmi
        if TextPar <> '' then begin
            if TextBufferVar <> '' then begin
                TextBufferVar := TextBufferVar + ' ' + TextPar;
            end else begin
                TextBufferVar := TextPar;
            end;
        end;
        if (LastLinePar or NewBlockPar or HasFormattedTextPar) and
           ((TextBufferVar <> '') or ((TextBufferVar = '') and not HasFormattedTextPar)) // ensure to print empty lines
        then begin
            AddDocLine_LongTextDetail(DocHeaderPar, TableTypePar, LineNoPar, DetailLineNoPar, LinePosPar, TextBufferVar,
                                LineFormatPar, tmpDocLineBuffer."Text Type"::"Long Text");
            TextBufferVar := '';
        end;
        if HasFormattedTextPar then begin
            AddDocLine_LongTextDetail(DocHeaderPar, TableTypePar, LineNoPar, DetailLineNoPar, LinePosPar, FormattedTextPar,
                                      LineFormatPar, tmpDocLineBuffer."Text Type"::"Formatted Text");
        end;
        exit(false);
        // stop zpe020.tmi
    end;

    local procedure _DocTotalsFunctions()
    begin
    end;

    [Scope('Internal')]
    procedure AddDocTotalText(DocHeaderPar: Record "Document Header Buffer"; TypePar: Option; TextPar: Text[250])
    begin
        AddDocTotal(DocHeaderPar, TypePar, TextPar, 0, '', 0D);
    end;

    [Scope('Internal')]
    procedure AddDocTotal(DocHeaderPar: Record "Document Header Buffer"; TypePar: Option; TextPar: Text[250]; AmountPar: Decimal; CurrencyPar: Code[10]; DatePar: Date)
    begin
        with tmpDocTotalBuffer do begin
            Init;
            TotalEntryNo += 1;
            "Doc Scope" := DocHeaderPar."Doc Scope";
            "Doc Type" := DocHeaderPar."Doc Type";
            "No." := DocHeaderPar."No.";
            "Doc. No. Occurrence" := DocHeaderPar."Doc. No. Occurrence";
            "Version No." := DocHeaderPar."Version No.";
            "Entry No." := TotalEntryNo;
            "Line Type" := TypePar;
            Text := TextPar;
            Amount := AmountPar;
            "Currency Code" := CurrencyPar;
            Date := DatePar;
            // start zpe012.jop
            OnBeforeInsertTmpDocTotalBufferInAddDocTotal(tmpDocTotalBuffer, DocHeaderPar);
            // stop zpe012.jop
            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddDocTotalFormattedText(DocHeaderPar: Record "Document Header Buffer"; TypePar: Option; TextPar: Text)
    begin
        with tmpDocTotalBuffer do begin
            Init;
            TotalEntryNo += 1;
            "Doc Scope" := DocHeaderPar."Doc Scope";
            "Doc Type" := DocHeaderPar."Doc Type";
            "No." := DocHeaderPar."No.";
            "Doc. No. Occurrence" := DocHeaderPar."Doc. No. Occurrence";
            "Version No." := DocHeaderPar."Version No.";
            "Entry No." := TotalEntryNo;
            "Line Type" := TypePar;
            Text := '';
            SetBlobText(TextPar);
            Amount := 0;
            "Currency Code" := '';
            Date := 0D;
            Insert;
        end;
    end;

    local procedure _DocVATFunctions()
    begin
    end;

    [Scope('Internal')]
    procedure AddDocVATLine(DocHeaderPar: Record "Document Header Buffer"; VATIdentifierPar: Code[20]; VATPercentPar: Decimal; VATAmountPar: Decimal; VATBasePar: Decimal; LineAmountPar: Decimal; InvDiscBaseAmountPar: Decimal; InvDiscAmountPar: Decimal)
    begin
        with tmpDocVATInfoBuffer do begin
            Init;
            DocVATInfoEntry_No += 1;

            "Doc Scope" := DocHeaderPar."Doc Scope";
            "Doc Type" := DocHeaderPar."Doc Type";
            "Doc No." := DocHeaderPar."No.";
            "Doc. No. Occurrence" := DocHeaderPar."Doc. No. Occurrence";
            "Version No." := DocHeaderPar."Version No.";
            "VAT Line Type" := "VAT Line Type"::VATSpec;
            "Entry No." := DocVATInfoEntry_No;

            "VAT Type Caption" := "VAT Line Type"::VATSpec;
            "VAT %" := VATPercentPar;
            "VAT Base" := VATBasePar;
            "VAT Amount" := VATAmountPar;
            //"Amount Including VAT" := 0;
            "VAT Identifier" := VATIdentifierPar;
            "Line Amount" := LineAmountPar;
            "Inv. Disc. Base Amount" := InvDiscBaseAmountPar;
            "Invoice Discount Amount" := InvDiscAmountPar;
            //"VAT Clause Code" :=
            //Description :=
            //"Description 2" :=

            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddDocVATLineLCY(DocHeaderPar: Record "Document Header Buffer"; VATIdentifierPar: Code[20]; VATPercentPar: Decimal; ExchangeRatePar: Text[250]; VATBasePar: Decimal; VATAmountPar: Decimal)
    begin
        with tmpDocVATInfoBuffer do begin
            Init;
            DocVATInfoEntry_No += 1;

            "Doc Scope" := DocHeaderPar."Doc Scope";
            "Doc Type" := DocHeaderPar."Doc Type";
            "Doc No." := DocHeaderPar."No.";
            "Doc. No. Occurrence" := DocHeaderPar."Doc. No. Occurrence";
            "Version No." := DocHeaderPar."Version No.";
            "VAT Line Type" := "VAT Line Type"::VATSpecLCY;
            "Entry No." := DocVATInfoEntry_No;

            "VAT Type Caption" := "VAT Line Type"::VATSpecLCY;
            "VAT %" := VATPercentPar;
            "VAT Base" := VATBasePar;
            "VAT Amount" := VATAmountPar;
            "VAT Identifier" := VATIdentifierPar;

            // Additional CaptionInfo
            Description := ExchangeRatePar;
            if GLSetup."LCY Code" = '' then begin
                "Description 2" := C_KFW_LocalCurrency;
            end else begin
                "Description 2" := Format(GLSetup."LCY Code");
            end;

            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddDocVATClause(DocHeaderPar: Record "Document Header Buffer"; VATIdentifierPar: Code[20]; VATClauseCodePar: Code[20]; VATAmountPar: Decimal; DescriptionPar: Text[250]; Description2Par: Text[250])
    var
        exitFunctionLoc: Boolean;
    begin
        // start zpe012.jop
        exitFunctionLoc := false;
        OnBeforeAddDocVATClause(DocHeaderPar, VATIdentifierPar, VATClauseCodePar, VATAmountPar, DescriptionPar, Description2Par, exitFunctionLoc);
        if exitFunctionLoc then begin
            exit;
        end;
        // stop zpe012.jop
        with tmpDocVATInfoBuffer do begin
            Init;
            DocVATInfoEntry_No += 1;

            "Doc Scope" := DocHeaderPar."Doc Scope";
            "Doc Type" := DocHeaderPar."Doc Type";
            "Doc No." := DocHeaderPar."No.";
            "Doc. No. Occurrence" := DocHeaderPar."Doc. No. Occurrence";
            "Version No." := DocHeaderPar."Version No.";
            "VAT Line Type" := "VAT Line Type"::VATClause;
            "Entry No." := DocVATInfoEntry_No;

            "VAT Type Caption" := "VAT Line Type"::VATClause;
            "VAT Amount" := VATAmountPar;
            "VAT Identifier" := VATIdentifierPar;
            "VAT Clause Code" := VATClauseCodePar;
            Description := DescriptionPar;
            "Description 2" := Description2Par;

            Insert;
        end;
    end;

    [Scope('Internal')]
    procedure AddDocPrepaymentVATLine(DocHeaderPar: Record "Document Header Buffer"; VATIdentifierPar: Code[20]; VATPercentPar: Decimal; VATAmountPar: Decimal; VATBasePar: Decimal; LineAmountPar: Decimal; InvDiscBaseAmountPar: Decimal; InvDiscAmountPar: Decimal)
    begin
        with tmpDocVATInfoBuffer do begin
            Init;
            DocVATInfoEntry_No += 1;

            "Doc Scope" := DocHeaderPar."Doc Scope";
            "Doc Type" := DocHeaderPar."Doc Type";
            "Doc No." := DocHeaderPar."No.";
            "Doc. No. Occurrence" := DocHeaderPar."Doc. No. Occurrence";
            "Version No." := DocHeaderPar."Version No.";
            "VAT Line Type" := "VAT Line Type"::VATSpecPrepayment;
            "Entry No." := DocVATInfoEntry_No;

            "VAT Type Caption" := "VAT Line Type"::VATSpecPrepayment;
            "VAT %" := VATPercentPar;
            "VAT Base" := VATBasePar;
            "VAT Amount" := VATAmountPar;
            "VAT Identifier" := VATIdentifierPar;
            "Line Amount" := LineAmountPar;
            "Inv. Disc. Base Amount" := InvDiscBaseAmountPar;
            "Invoice Discount Amount" := InvDiscAmountPar;

            Insert;
        end;
    end;

    local procedure _MasterDocUtilityFunctions()
    begin
    end;

    [Scope('Internal')]
    procedure GetPrinterDevice(ReportIDPar: Integer): Text
    var
        PrinterName: Text;
        [RunOnClient]
        PrinterSettings: DotNet PrinterSettings;
        LocPrinterSelection: Record "Printer Selection";
    begin
        // start kfw010.tmi
        if CurrentClientType = CLIENTTYPE::Web then begin
            exit('');
        end;
        // stop kfw010.tmi

        if PrinterName = '' then begin
            // Start ZPE019.tme
            Clear(LocPrinterSelection);

            if LocPrinterSelection.ReadPermission then begin
                if not LocPrinterSelection.Get(UserId, ReportIDPar) then
                    if not LocPrinterSelection.Get('', ReportIDPar) then
                        if not LocPrinterSelection.Get(UserId, 0) then
                            if LocPrinterSelection.Get('', 0) then;
            end;

            PrinterName := LocPrinterSelection."Printer Name";
            OnAfterGetPrinterName(ReportIDPar, PrinterName);
            // Stop ZPE019.tme
        end;

        if PrinterName = '' then begin
            // No Printer found ==> use default printer
            PrinterSettings := PrinterSettings.PrinterSettings;
            PrinterName := PrinterSettings.PrinterName;
        end;
        exit(PrinterName);
    end;

    [Scope('Internal')]
    procedure GetOutFileName(ExtensionPar: Text[10]) FileNameRet: Text[250]
    begin
        FileNameRet := StrSubstNo(C_KFW_OutFileName, ClientReportID, ExtensionPar);
    end;

    [Scope('Internal')]
    procedure GetServerPathFileName(ReportIDPar: Integer; LanguageCodePar: Code[10]; DocNoPar: Code[20]) PathLoc: Text[250]
    var
        generateFilenameLoc: Report "Doc. Disp. Generate Filename";
    begin
        // function generates language specific filename
        generateFilenameLoc.UseRequestPage(false);
        // start kfw005.tmi
        //generateFilenameLoc.SetVariables(ReportIDPar,LanguageCodePar,DocNoPar);
        generateFilenameLoc.SetVariables(ReportIDPar, LanguageCodePar, DocNoPar, '');
        // start kfw005.tmi
        generateFilenameLoc.RunModal;
        generateFilenameLoc.GetFileName(PathLoc);
        exit(PathLoc);
    end;

    [Scope('Internal')]
    procedure GetReportID(ReportID: Text): Integer
    var
        ObjectTableLoc: Record "Object";
    begin
        // Return given Report ID as Integer

        ObjectTableLoc.SetRange(Type, ObjectTableLoc.Type::Report);
        ObjectTableLoc.SetFilter(ID, CopyStr(ReportID, StrPos(ReportID, ' ')));

        if ObjectTableLoc.FindFirst then begin
            exit(ObjectTableLoc.ID);
        end;

        exit(0);
    end;

    [Scope('Internal')]
    procedure GetTableID(TableVariantPar: Variant): Integer
    var
        TableVariantRecRefLoc: RecordRef;
    begin
        // Return Table ID of given Record

        if not TableVariantPar.IsRecord then begin
            exit(0);
        end;

        TableVariantRecRefLoc.GetTable(TableVariantPar);
        exit(TableVariantRecRefLoc.Number);
    end;

    [Scope('Internal')]
    procedure GetPrintStatus(): Boolean
    begin
        exit(PrintSuccessfull);
    end;

    [Scope('Internal')]
    procedure ValidateOutputMode(var OutputModeVar: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML; var ShowPrinterSelectionVar: Boolean; var SelectedPrinterVar: Text)
    begin
        // Set OutputMode to Preview, if not set
        if OutputModeVar = OutputModeVar::Default then begin
            OutputModeVar := OutputModeVar::Preview;
        end;

        // start kfw010.tmi
        if (CurrentClientType = CLIENTTYPE::Web) and
           // start zpe016.tmi
           //(OutputModeVar IN [OutputModeVar::PrinterSelection, OutputModeVar::DefaultPrinter])
           (OutputModeVar in [OutputModeVar::PrinterSelection])
        // stop zpe016.tmi
        then begin
            OutputModeVar := OutputModeVar::Preview;
            Message(C_KFW_InvalidOutputModeWebClient);
        end;
        // stop kfw010.tmi

        // Set Boolean to show or hide printer selection in RequestPage
        if OutputModeVar = OutputModeVar::PrinterSelection then begin
            ShowPrinterSelectionVar := true;
        end else begin
            ShowPrinterSelectionVar := false;
            Clear(SelectedPrinterVar);
        end;
    end;

    [Scope('Internal')]
    procedure RunArchiveManagement(DocHeaderPar: Variant; ArchiveDocumentPar: Boolean; LogInteractionPar: Boolean; UsagePar: Option "S.Quote","S.Order","S.Invoice","S.Cr.Memo","S.Test","P.Quote","P.Order","P.Invoice","P.Cr.Memo","P.Receipt","P.Ret.Shpt.","P.Test","B.Stmt","B.Recon.Test","B.Check",Reminder,"Fin.Charge","Rem.Test","F.C.Test","Prod. Order","S.Blanket","P.Blanket",M1,M2,M3,M4,Inv1,Inv2,Inv3,"SM.Quote","SM.Order","SM.Invoice","SM.Credit Memo","SM.Contract Quote","SM.Contract","SM.Test","S.Return","P.Return","S.Shipment","S.Ret.Rcpt.","S.Work Order","Invt. Period Test","SM.Shipment","S.Test Prepmt.","P.Test Prepmt.","S.Arch. Quote","S.Arch. Order","P.Arch. Quote","P.Arch. Order","S. Arch. Return Order","P. Arch. Return Order","Asm. Order","P.Assembly Order","S.Order Pick Instruction",,,,,,,"S.Prof.Inv.",,,,,,,,,,,,,,,,,,,,,,,,,"C.Statement","V.Remittance")
    var
        ArchiveManagementLoc: Codeunit ArchiveManagement;
        DocHeaderRecRefLoc: RecordRef;
        SalesHeaderLoc: Record "Sales Header";
        SalesInvHeaderLoc: Record "Sales Invoice Header";
        SalesCrMemoHeaderLoc: Record "Sales Cr.Memo Header";
        SalesShpHeaderLoc: Record "Sales Shipment Header";
        PurchHeaderLoc: Record "Purchase Header";
        PurchInvHeaderLoc: Record "Purch. Inv. Header";
        PurchCrMemoHeaderLoc: Record "Purch. Cr. Memo Hdr.";
        PurchRcptHeaderLoc: Record "Purch. Rcpt. Header";
    begin
        if ArchiveDocumentPar then begin
            //ArchiveManagementLoc.SetArchiveSource(1);  // 1 = Print

            DocHeaderRecRefLoc.GetTable(DocHeaderPar);

            case DocHeaderRecRefLoc.Number of

                // Sales Header
                GetTableID(SalesHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(SalesHeaderLoc);
                        SalesHeaderLoc.FindFirst;
                        case UsagePar of
                            // Sales - Quote
                            UsagePar::"S.Quote":
                                begin
                                    ArchiveManagementLoc.StoreSalesDocument(SalesHeaderLoc, LogInteractionPar);
                                end;

                            // Sales - Order Confirmation
                            UsagePar::"S.Order":
                                begin
                                    ArchiveManagementLoc.StoreSalesDocument(SalesHeaderLoc, LogInteractionPar);
                                end;

                            // Sales - Pro forma Invoice
                            UsagePar::"S.Prof.Inv.":
                                begin
                                    ArchiveManagementLoc.StoreSalesDocument(SalesHeaderLoc, LogInteractionPar);
                                end;

                            // Blanket Sales Order
                            UsagePar::"S.Blanket":
                                begin
                                    ArchiveManagementLoc.StoreSalesDocument(SalesHeaderLoc, LogInteractionPar);
                                end;
                        end;
                    end;

                // Sales Invoice Header
                GetTableID(SalesInvHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(SalesInvHeaderLoc);
                        SalesInvHeaderLoc.FindFirst;
                    end;

                // Sales Cr. Memo Header
                GetTableID(SalesCrMemoHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(SalesCrMemoHeaderLoc);
                        SalesCrMemoHeaderLoc.FindFirst;
                    end;

                // Sales Shipment Header
                GetTableID(SalesShpHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(SalesShpHeaderLoc);
                        SalesShpHeaderLoc.FindFirst;
                    end;

                // Purchase Header
                GetTableID(PurchHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(PurchHeaderLoc);
                        PurchHeaderLoc.FindFirst;
                        case UsagePar of
                            // Purchase - Quote
                            UsagePar::"P.Quote":
                                begin
                                    ArchiveManagementLoc.StorePurchDocument(PurchHeaderLoc, LogInteractionPar);
                                end;

                            // Purchase - Order
                            UsagePar::"P.Order":
                                begin
                                    ArchiveManagementLoc.StorePurchDocument(PurchHeaderLoc, LogInteractionPar);
                                end;

                            // Blanket Purchase Order
                            UsagePar::"P.Blanket":
                                begin
                                    ArchiveManagementLoc.StorePurchDocument(PurchHeaderLoc, LogInteractionPar);
                                end;
                        end;
                    end;

                // Purchase Invoice Header
                GetTableID(PurchInvHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(PurchInvHeaderLoc);
                        PurchInvHeaderLoc.FindFirst;
                    end;

                // Purchase Cr. Memo Header
                GetTableID(PurchCrMemoHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(PurchCrMemoHeaderLoc);
                        PurchCrMemoHeaderLoc.FindFirst;
                    end;

                // Purchase Receipt Header
                GetTableID(PurchRcptHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(PurchRcptHeaderLoc);
                        PurchRcptHeaderLoc.FindFirst;
                    end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure RunSegManagement(DocHeaderPar: Variant; LogInteractionPar: Boolean; UsagePar: Option "S.Quote","S.Order","S.Invoice","S.Cr.Memo","S.Test","P.Quote","P.Order","P.Invoice","P.Cr.Memo","P.Receipt","P.Ret.Shpt.","P.Test","B.Stmt","B.Recon.Test","B.Check",Reminder,"Fin.Charge","Rem.Test","F.C.Test","Prod. Order","S.Blanket","P.Blanket",M1,M2,M3,M4,Inv1,Inv2,Inv3,"SM.Quote","SM.Order","SM.Invoice","SM.Credit Memo","SM.Contract Quote","SM.Contract","SM.Test","S.Return","P.Return","S.Shipment","S.Ret.Rcpt.","S.Work Order","Invt. Period Test","SM.Shipment","S.Test Prepmt.","P.Test Prepmt.","S.Arch. Quote","S.Arch. Order","P.Arch. Quote","P.Arch. Order","S. Arch. Return Order","P. Arch. Return Order","Asm. Order","P.Assembly Order","S.Order Pick Instruction",,,,,,,"S.Prof.Inv.",,,,,,,,,,,,,,,,,,,,,,,,,"C.Statement","V.Remittance")
    var
        SegManagementLoc: Codeunit SegManagement;
        DocHeaderRecRefLoc: RecordRef;
        SalesHeaderLoc: Record "Sales Header";
        SalesInvHeaderLoc: Record "Sales Invoice Header";
        SalesCrMemoHeaderLoc: Record "Sales Cr.Memo Header";
        SalesShpHeaderLoc: Record "Sales Shipment Header";
        ReturnReceiptHeaderRec: Record "Return Receipt Header";
        PurchHeaderLoc: Record "Purchase Header";
        PurchInvHeaderLoc: Record "Purch. Inv. Header";
        PurchCrMemoHeaderLoc: Record "Purch. Cr. Memo Hdr.";
        PurchRcptHeaderLoc: Record "Purch. Rcpt. Header";
        ReturnShipmentHeaderLoc: Record "Return Shipment Header";
    begin
        if LogInteractionPar then begin
            DocHeaderRecRefLoc.GetTable(DocHeaderPar);

            case DocHeaderRecRefLoc.Number of

                // Sales Header
                GetTableID(SalesHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(SalesHeaderLoc);
                        SalesHeaderLoc.FindFirst;
                        with SalesHeaderLoc do begin
                            CalcFields("No. of Archived Versions");
                            case UsagePar of

                                // Sales - Quote
                                UsagePar::"S.Quote":
                                    begin
                                        if "Bill-to Contact No." <> '' then begin
                                            SegManagementLoc.LogDocument(
                                              1, "No.", "Doc. No. Occurrence",
                                              "No. of Archived Versions", DATABASE::Contact, "Bill-to Contact No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end else begin
                                            SegManagementLoc.LogDocument(
                                              1, "No.", "Doc. No. Occurrence",
                                              "No. of Archived Versions", DATABASE::Customer, "Bill-to Customer No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end;
                                    end;

                                // Sales  - Order Confirmation
                                UsagePar::"S.Order":
                                    begin
                                        if "Bill-to Contact No." <> '' then begin
                                            SegManagementLoc.LogDocument(
                                              3, "No.", "Doc. No. Occurrence",
                                              "No. of Archived Versions", DATABASE::Contact, "Bill-to Contact No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end else begin
                                            SegManagementLoc.LogDocument(
                                              3, "No.", "Doc. No. Occurrence",
                                              "No. of Archived Versions", DATABASE::Customer, "Bill-to Customer No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end;
                                    end;

                                // Sales - Pro forma Invoice
                                UsagePar::"S.Prof.Inv.":
                                    begin
                                        if "Bill-to Contact No." <> '' then begin
                                            SegManagementLoc.LogDocument(
                                              3, "No.", "Doc. No. Occurrence",
                                              "No. of Archived Versions", DATABASE::Contact, "Bill-to Contact No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end else begin
                                            SegManagementLoc.LogDocument(
                                              3, "No.", "Doc. No. Occurrence",
                                              "No. of Archived Versions", DATABASE::Customer, "Bill-to Customer No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end;
                                    end;

                                // Blanket Sales Order
                                UsagePar::"S.Blanket":
                                    begin
                                        if "Bill-to Contact No." <> '' then begin
                                            SegManagementLoc.LogDocument(
                                              2, "No.", "Doc. No. Occurrence",
                                              "No. of Archived Versions", DATABASE::Contact, "Bill-to Contact No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end else begin
                                            SegManagementLoc.LogDocument(
                                              2, "No.", "Doc. No. Occurrence",
                                              "No. of Archived Versions", DATABASE::Customer, "Bill-to Customer No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end;
                                    end;

                                // Sales - Return Order Conf.
                                UsagePar::"S.Return":
                                    begin
                                        if "Bill-to Contact No." <> '' then begin
                                            SegManagementLoc.LogDocument(
                                              18, "No.", 0,
                                              0, DATABASE::Contact, "Bill-to Contact No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end else begin
                                            SegManagementLoc.LogDocument(
                                              18, "No.", 0,
                                              0, DATABASE::Customer, "Bill-to Customer No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                                        end;
                                    end;
                            end;
                        end;
                    end;

                // Sales Invoice Header
                GetTableID(SalesInvHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(SalesInvHeaderLoc);
                        SalesInvHeaderLoc.FindFirst;
                        with SalesInvHeaderLoc do begin
                            case UsagePar of

                                // Sales - Invoice
                                UsagePar::"S.Invoice":
                                    begin
                                        if "Bill-to Contact No." <> '' then begin
                                            SegManagementLoc.LogDocument(
                                              4, "No.", 0,
                                              0, DATABASE::Contact, "Bill-to Contact No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", '');
                                        end else begin
                                            SegManagementLoc.LogDocument(
                                              4, "No.", 0,
                                              0, DATABASE::Customer, "Bill-to Customer No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", '');
                                        end;
                                    end;
                            end;
                        end;
                    end;

                // Sales Cr. Memo Header
                GetTableID(SalesCrMemoHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(SalesCrMemoHeaderLoc);
                        SalesCrMemoHeaderLoc.FindFirst;
                        with SalesCrMemoHeaderLoc do begin
                            case UsagePar of

                                // Sales - Credit Memo
                                UsagePar::"S.Cr.Memo":
                                    begin
                                        if "Bill-to Contact No." <> '' then begin
                                            SegManagementLoc.LogDocument(
                                              6, "No.", 0,
                                              0, DATABASE::Contact, "Bill-to Contact No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", '');
                                        end else begin
                                            SegManagementLoc.LogDocument(
                                              6, "No.", 0,
                                              0, DATABASE::Customer, "Sell-to Customer No.",
                                              "Salesperson Code", "Campaign No.", "Posting Description", '');
                                        end;
                                    end;
                            end;
                        end;
                    end;

                // Sales Shipment Header
                GetTableID(SalesShpHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(SalesShpHeaderLoc);
                        SalesShpHeaderLoc.FindFirst;
                        with SalesShpHeaderLoc do begin
                            case UsagePar of

                            end;
                        end;
                    end;

                // Sales - Return Receipt Header
                GetTableID(ReturnReceiptHeaderRec):
                    begin
                        DocHeaderRecRefLoc.SetTable(ReturnReceiptHeaderRec);
                        ReturnReceiptHeaderRec.FindFirst;
                        with ReturnReceiptHeaderRec do begin
                            case UsagePar of

                                // Sales - Return Receipt
                                UsagePar::"S.Ret.Rcpt.":
                                    begin
                                        SegManagementLoc.LogDocument(
                                          20, "No.", 0,
                                          0, DATABASE::Customer, "Bill-to Customer No.",
                                          "Salesperson Code", "Campaign No.", "Posting Description", '');
                                    end;
                            end;
                        end;
                    end;

                // Purchase Header
                GetTableID(PurchHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(PurchHeaderLoc);
                        PurchHeaderLoc.FindFirst;
                        with PurchHeaderLoc do begin
                            CalcFields("No. of Archived Versions");
                            case UsagePar of

                                // Purchase  - Quote
                                UsagePar::"P.Quote":
                                    begin
                                        SegManagementLoc.LogDocument(
                                          11, "No.", "Doc. No. Occurrence",
                                          "No. of Archived Versions", DATABASE::Vendor, "Pay-to Vendor No.",
                                          "Purchaser Code", '', "Posting Description", '');
                                    end;

                                // Purchase - Order
                                UsagePar::"P.Order":
                                    begin
                                        SegManagementLoc.LogDocument(
                                          13, "No.", "Doc. No. Occurrence",
                                          "No. of Archived Versions", DATABASE::Vendor, "Buy-from Vendor No.",
                                          "Purchaser Code", '', "Posting Description", '');
                                    end;

                                // Blanket Purchase Order
                                UsagePar::"P.Blanket":
                                    begin
                                        SegManagementLoc.LogDocument(
                                          12, "No.", 0,
                                          0, DATABASE::Vendor, "Pay-to Vendor No.",
                                          "Purchaser Code", '', "Posting Description", '');
                                    end;

                                // Purchase - Return Order
                                UsagePar::"P.Return":
                                    begin
                                        if "Buy-from Contact No." <> '' then begin
                                            SegManagementLoc.LogDocument(
                                              22, "No.", 0,
                                              0, DATABASE::Contact, "Buy-from Contact No.",
                                              "Purchaser Code", '', "Posting Description", '');
                                        end else begin
                                            SegManagementLoc.LogDocument(
                                              22, "No.", 0,
                                              0, DATABASE::Vendor, "Buy-from Vendor No.",
                                              "Purchaser Code", '', "Posting Description", '');
                                        end;
                                    end;
                            end;
                        end;
                    end;

                // Purchase Invoice Header
                GetTableID(PurchInvHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(PurchInvHeaderLoc);
                        PurchInvHeaderLoc.FindFirst;
                        with PurchInvHeaderLoc do begin
                            case UsagePar of

                                // Purchase - Invoice
                                UsagePar::"P.Invoice":
                                    begin
                                        SegManagementLoc.LogDocument(
                                          14, "No.", 0,
                                          0, DATABASE::Vendor, "Buy-from Vendor No.",
                                          "Purchaser Code", '', "Posting Description", '');
                                    end;
                            end;
                        end;
                    end;

                // Purchase Cr. Memo Header
                GetTableID(PurchCrMemoHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(PurchCrMemoHeaderLoc);
                        PurchCrMemoHeaderLoc.FindFirst;
                        with PurchCrMemoHeaderLoc do begin
                            case UsagePar of

                                // Purchase - Credit Memo
                                UsagePar::"P.Cr.Memo":
                                    begin
                                        SegManagementLoc.LogDocument(
                                          16, "No.", 0,
                                          0, DATABASE::Vendor, "Buy-from Vendor No.",
                                          "Purchaser Code", '', "Posting Description", '');
                                    end;
                            end;
                        end;
                    end;

                // Purchase Receipt Header
                GetTableID(PurchRcptHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(PurchRcptHeaderLoc);
                        PurchRcptHeaderLoc.FindFirst;
                        with PurchRcptHeaderLoc do begin
                            case UsagePar of

                            end;
                        end;
                    end;

                // Purchase - Return Shipment Header
                GetTableID(ReturnShipmentHeaderLoc):
                    begin
                        DocHeaderRecRefLoc.SetTable(ReturnShipmentHeaderLoc);
                        ReturnShipmentHeaderLoc.FindFirst;
                        with ReturnShipmentHeaderLoc do begin
                            case UsagePar of

                                // Purchase - Return Shipment
                                UsagePar::"P.Ret.Shpt.":
                                    begin
                                        SegManagementLoc.LogDocument(
                                          21, "No.", 0,
                                          0, DATABASE::Vendor, "Buy-from Vendor No.",
                                          "Purchaser Code", '', "Posting Description", '');
                                    end;
                            end;
                        end;
                    end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure GetSalesPurchPersonInfo(PrintSalesPurchPersonPar: Option "Salesperson Code1","Salesperson Code2"; SalesPurchPersonCodePar: Code[20]; SalesPurchPersonCode2Par: Code[20]; AssignedUserIDPar: Code[50]; var SalesPurchPersonNameVar: Text[50]; var SalesPurchPerson2NameVar: Text[50]; var PhoneNoVar: Text[30]; var FaxNoVar: Text[30]; var EmailVar: Text[80])
    var
        SalesPurchPersonLoc: Record "Salesperson/Purchaser";
        AssignedUserLoc: Record "User Setup";
        CompanyInfoLoc: Record "Company Information";
    begin
        SalesPurchPersonLoc.Init;
        CompanyInfoLoc.Get;

        Clear(SalesPurchPersonNameVar);
        Clear(SalesPurchPerson2NameVar);
        Clear(PhoneNoVar);
        Clear(FaxNoVar);
        Clear(EmailVar);

        if (PrintSalesPurchPersonPar = PrintSalesPurchPersonPar::"Salesperson Code1") and
           (SalesPurchPersonCodePar <> '')
        then begin
            if SalesPurchPersonLoc.Get(SalesPurchPersonCodePar) then begin
                SalesPurchPersonNameVar := SalesPurchPersonLoc.Name;
                PhoneNoVar := SalesPurchPersonLoc."Phone No.";
                FaxNoVar := SalesPurchPersonLoc."Fax No.";
                EmailVar := SalesPurchPersonLoc."E-Mail";
            end;
        end else begin
            if SalesPurchPersonLoc.Get(SalesPurchPersonCode2Par) then begin
                SalesPurchPersonNameVar := SalesPurchPersonLoc.Name;
                PhoneNoVar := SalesPurchPersonLoc."Phone No.";
                FaxNoVar := SalesPurchPersonLoc."Fax No.";
                EmailVar := SalesPurchPersonLoc."E-Mail";
            end;
        end;

        if AssignedUserIDPar <> '' then begin
            if AssignedUserLoc.Get(AssignedUserIDPar) then begin
                if AssignedUserLoc."Salespers./Purch. Code" <> '' then begin
                    if SalesPurchPersonLoc.Get(AssignedUserLoc."Salespers./Purch. Code") then begin
                        SalesPurchPerson2NameVar := SalesPurchPersonLoc.Name;
                        PhoneNoVar := SalesPurchPersonLoc."Phone No.";
                        FaxNoVar := SalesPurchPersonLoc."Fax No.";
                        EmailVar := SalesPurchPersonLoc."E-Mail";
                    end;
                end;
            end;
        end;

        // use values from DocHeader, as responsibility center info is already retrieved, if available
        if PhoneNoVar = '' then begin
            PhoneNoVar := tmpDocHeaderBuffer."Company Phone No.";
        end;

        if EmailVar = '' then begin
            EmailVar := tmpDocHeaderBuffer."Company E-Mail";
        end;

        if FaxNoVar = '' then begin
            FaxNoVar := tmpDocHeaderBuffer."Company Fax No.";
        end;
    end;

    [Scope('Internal')]
    procedure GetDefaultReportOption(ReportIDPar: Integer; OptionPar: Text[50]; ParameterNamePar: Text[50]): Text
    var
        InStreamLoc: InStream;
        ParameterNameLoc: Text[50];
    begin
        // Retrieve user default option value from "Report Settings"
        // start kfw007.tmi
        if DocDispSingleInstance.GetRequestPageParams <> '' then begin
            exit(GetOptionValue(DocDispSingleInstance.GetRequestPageParams, OptionPar));
        end;
        // stop kfw007.tmi

        // start kfw005.tmi
        //IF NOT DefaultParametersRead THEN BEGIN
        ParameterNameLoc := C_KFW_DefaultReportSettingEntry;
        if ParameterNamePar <> '' then begin
            ParameterNameLoc := ParameterNamePar;
        end;

        if (not DefaultParametersRead) or (ObjectOptions."Parameter Name" <> ParameterNameLoc)
        then begin
            // stop kfw005.tmi
            DefaultParameters := '';
            with ObjectOptions do begin
                // start zpe022.tmi
                SetRange("Parameter Name", ParameterNameLoc);
                // stop zpe022.tmi
                SetRange("Object ID", ReportIDPar);
                SetRange("Object Type", "Object Type"::Report);
                SetRange("Company Name", CompanyName);
                SetRange("User Name", UserId);
                if FindSet(false, false) then begin
                    CalcFields("Option Data");
                    if "Option Data".HasValue then begin
                        "Option Data".CreateInStream(InStreamLoc, TEXTENCODING::UTF8);
                        InStreamLoc.Read(DefaultParameters);
                    end;
                end;
            end;
            DefaultParametersRead := true;
        end;

        exit(GetOptionValue(DefaultParameters, OptionPar));
    end;

    [Scope('Internal')]
    procedure GetOptionValue(ParametersPar: Text; OptionPar: Text[50]): Text
    var
        StartPosLoc: Integer;
        EndPosLoc: Integer;
        ParametersLoc: Text;
        TagLoc: Text[80];
        OptionValueLoc: Text;
    begin
        // Retrieve option value from XML parameter string
        OptionValueLoc := '';
        if ParametersPar <> ''
        then begin
            TagLoc := '<Field name="' + OptionPar + '">';
            StartPosLoc := StrPos(ParametersPar, TagLoc);
            if (StartPosLoc > 0) and (StrLen(ParametersPar) > StartPosLoc + StrLen(TagLoc))
            then begin
                ParametersLoc := CopyStr(ParametersPar, StartPosLoc + StrLen(TagLoc));
                EndPosLoc := StrPos(ParametersLoc, '</Field>');
                if EndPosLoc > 1 then begin
                    OptionValueLoc := CopyStr(ParametersLoc, 1, EndPosLoc - 1);
                end;
            end;
        end;
        exit(OptionValueLoc);
    end;

    [Scope('Internal')]
    procedure SaveDefaultReportSettings(ReportIDPar: Integer; SettingsPar: Text): Boolean
    var
        ObjectOptionsLoc: Record "Object Options";
        OutStreamLoc: OutStream;
        SaveOptionsLoc: Boolean;
    begin
        // Save user default report settings in "Report Settings"
        if SettingsPar <> '' then begin
            // start zpe022.tmi
            SaveReportSettings(ReportIDPar, SettingsPar, GetLastSettingName());
            // stop zpe022.tmi
            if not Evaluate(SaveOptionsLoc, GetOptionValue(SettingsPar, 'SaveOptions'))
            then begin
                exit(false);
            end;
            if not SaveOptionsLoc then begin
                exit(false);
            end;

            // start zpe022.tmi
            //  WITH ObjectOptionsLoc DO BEGIN
            //    SETRANGE("Parameter Name",C_KFW_DefaultReportSettingEntry);
            //    SETRANGE("Object ID",ReportIDPar);
            //    SETRANGE("Object Type","Object Type"::Report);
            //    SETRANGE("Company Name",COMPANYNAME);
            //    SETRANGE("User Name",USERID);
            //    IF FINDSET(FALSE,FALSE) THEN BEGIN
            //      CLEAR("Option Data");
            //      "Option Data".CREATEOUTSTREAM(OutStreamLoc,TEXTENCODING::UTF8);
            //      OutStreamLoc.WRITETEXT(SettingsPar);
            //      MODIFY;
            //    END ELSE BEGIN
            //      INIT;
            //      "Parameter Name" := C_KFW_DefaultReportSettingEntry;
            //      "Object ID" := ReportIDPar;
            //      "Object Type" := "Object Type"::Report;
            //      "Company Name" := COMPANYNAME;
            //      "User Name" := USERID;
            //      CLEAR("Option Data");
            //      "Option Data".CREATEOUTSTREAM(OutStreamLoc,TEXTENCODING::UTF8);
            //      OutStreamLoc.WRITETEXT(SettingsPar);
            //      INSERT;
            //    END;
            //    DefaultParameters := SettingsPar;
            //    DefaultParametersRead := TRUE;
            //    EXIT(TRUE);
            //  END;
            exit(SaveReportSettings(ReportIDPar, SettingsPar, C_KFW_DefaultReportSettingEntry));
            // stop zpe022.tmi
        end;
        exit(false);
    end;

    [Scope('Internal')]
    procedure GetLastSettingName(): Text[50]
    begin
        // Retrieve name of LastReportSettings
        // start zpe022.tmi
        exit(C_KFW_LastReportSettingEntry);
        // stop zpe022.tmi
    end;

    [Scope('Internal')]
    procedure SaveReportSettings(ReportIDPar: Integer; SettingsPar: Text; ParamSetName: Text[50]): Boolean
    var
        ObjectOptionsLoc: Record "Object Options";
        OutStreamLoc: OutStream;
        SaveOptionsLoc: Boolean;
    begin
        // Save report settings from RequestPage in "Report Settings"
        // start zpe022.tmi
        if (SettingsPar <> '') and (ParamSetName <> '') then begin
            with ObjectOptionsLoc do begin
                SetRange("Parameter Name", ParamSetName);
                SetRange("Object ID", ReportIDPar);
                SetRange("Object Type", "Object Type"::Report);
                SetRange("Company Name", CompanyName);
                SetRange("User Name", UserId);
                if FindSet(false, false) then begin
                    Clear("Option Data");
                    "Option Data".CreateOutStream(OutStreamLoc, TEXTENCODING::UTF8);
                    OutStreamLoc.WriteText(SettingsPar);
                    Modify;
                end else begin
                    Init;
                    "Parameter Name" := ParamSetName;
                    "Object ID" := ReportIDPar;
                    "Object Type" := "Object Type"::Report;
                    "Company Name" := CompanyName;
                    "User Name" := UserId;
                    Clear("Option Data");
                    "Option Data".CreateOutStream(OutStreamLoc, TEXTENCODING::UTF8);
                    OutStreamLoc.WriteText(SettingsPar);
                    Insert;
                end;
                DefaultParameters := SettingsPar;
                DefaultParametersRead := true;
                exit(true);
            end;
        end;
        exit(false);
        // stop zpe022.tmi
    end;

    [Scope('Internal')]
    procedure ProcessOutputFile(OutFilePathPar: Text; ReportFormatPar: ReportFormat)
    var
        fileMgtLoc: Codeunit "File Management";
        outFileLoc: Text[250];
        clientTempPathLoc: Text[250];
        ExtensionLoc: Text[10];
        FileFilterLoc: Text[250];
    begin
        // start kvs008.tmi
        case ReportFormatPar of
            REPORTFORMAT::Pdf:
                begin
                    ExtensionLoc := 'pdf';
                    FileFilterLoc := 'PDF file(*.pdf)|*.pdf';
                end;
            REPORTFORMAT::Word:
                begin
                    ExtensionLoc := 'doc';
                    FileFilterLoc := 'Word file(*.doc)|*.doc';
                end;
            REPORTFORMAT::Excel:
                begin
                    ExtensionLoc := 'xls';
                    FileFilterLoc := 'Excel file(*.xls)|*.xls';
                end;
            REPORTFORMAT::Xml:
                begin
                    ExtensionLoc := 'xml';
                    FileFilterLoc := 'XML file(*.xml)|*.xml';
                end;
            REPORTFORMAT::Html:
                begin
                    ExtensionLoc := 'html';
                    FileFilterLoc := 'HTML file(*.html)|*.html';
                end;
            else
                Error(C_KFW_UnknownReportFormat, ReportFormatPar);
        end;

        case CurrentClientType of
            CLIENTTYPE::Windows:
                begin
                    clientTempPathLoc := fileMgtLoc.ClientTempFileName('');
                end;
            CLIENTTYPE::Web:
                begin
                    clientTempPathLoc := '';
                end;
        end;

        if outFileLoc = ''
        then begin
            outFileLoc := GetOutFileName(ExtensionLoc);
        end;

        if Download(OutFilePathPar, C_KFW_DownloadCaption, clientTempPathLoc, FileFilterLoc, outFileLoc)
        then begin
            fileMgtLoc.DeleteServerFile(OutFilePathPar);
        end else begin
            Error(C_KFW_DownloadFailed, OutFilePathPar);
        end;
        // stop kvs008.tmi
    end;

    local procedure _Publisher_()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetPrinterName(ReportID: Integer; var PrinterName: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTmpDocTotalBufferInAddDocTotal(var TempDocumentTotalBuffer: Record "Document Total Buffer" temporary; var DocumentHeaderBuffer: Record "Document Header Buffer")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTmpDocLineBufferInAddDocLine(var TempDocumentLineBuffer: Record "Document Line Buffer" temporary; var DocumentHeaderBuffer: Record "Document Header Buffer"; var DocumentLineBuffer: Record "Document Line Buffer")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAddDocVATClause(var DocumentHeaderBuffer: Record "Document Header Buffer"; var VATIdentifier: Code[20]; var VATClauseCode: Code[20]; var VATAmount: Decimal; var Description: Text[250]; var Description2: Text[250]; var ExitStandardCode: Boolean)
    begin
    end;
}

