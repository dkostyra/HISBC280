report 50081 "HIS Purchase - Order"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION Framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // CMA  Christian Marose
    // DDE  Daniel Detzel
    // TMI  Thomas Milz
    // WME  Walter Melchior
    // DM   David Maravic (Ever Near)
    // ---------------------------------------------------------------
    // No. Date        Dev      ToDo         Description
    // ---------------------------------------------------------------
    // 000 2016-12-16  TMI/CMA  29           Created
    // 001 2017-03-09  TMI      29           Enable CustomMasterLayouts
    // 002 2017-04-11  TMI      29           Fixes based on QS/Feedback
    //                                       - add expected date caption
    //                                       - fix status validation
    //                                       - fix DocumentID for ECM Bridge
    //                                       - Enable save settings
    //                                       New Function
    //                                       - InitRequestPageOptions
    // 003 2017-04-27  TMI      29           Fixes based on QS/Feedback
    //                                       - Prevent break, if line is not printed
    // 004 2017-06-02  TMI      29           Bugfixing
    //                                       - Fix  init settings
    //                                       - Correct Printer-Selection
    //                                       - Improve error handling on printing
    // 005 2017-07-20  TMI      29           Bugfixing
    //                                       - Fix init options
    // 006 2017-09-05  wme      1399         Print item attribute values instead of characteristic values.
    // 007 2017-09-05  dde      120          use standard field 9000 "Assigned User ID" instead of deleted field 5048888 "Assigned UserID"
    // 008 2017-09-21  DM       1707         OMA Tool suggestions applied
    // 009 2017-10-05  TMI      118          Bugfixing/QS Feedback
    //                                       - Change Report Caption
    // 010 2018-03-14  TMI      314          Fix WebClient printing in Nav2018
    // 011 2018-03-20  TMI      283          Fix PrintCounter
    // 
    // ---------------------------------------------------------------
    // KUMAVISION ZPE
    // ---------------------------------------------------------------
    // No. Date        Dev ToDo  Description
    // ---------------------------------------------------------------
    // 001 2018-06-11  tme 382   Use new Option Check at Field PurchSetup."Check Pos.-No. In Purch. Lines"
    // 002 2018-10-30  DM        Transfer ZPE to BC
    // 003 2018-11-02  tme       Use new Standardfield PurchSetup."Archive Orders"
    // 004 2018-11-30  KPA 0512  Removed local unused variable fileMgtLoc
    // 004 2019-01-15  JOP 0515  New publisher added:
    //                             "OnBeforeAddDocumentLine"
    //                             "OnAfterAddDocumentLine"
    // 005 2019-02-08  GTE 0515  New publisher added:
    //                             "OnBeforeCreateDocumentHeader"
    //                             "OnBeforeCreateDocumentHeading"
    //                             "OnBeforePrintECM"
    //                           Add new global Variable: isHandled for handling Publisher
    //                           if isHandled = true then Skip default Code
    // 006 2019-02-13  TMI 0536  WebClient print handling changed
    // 007 2019-04-23  TME 0583  VendorAddr, ShipToAddr, BuyFromAddr, CompanyAddr to Length 100
    // 008 2019-08-07  TMI 0644  SetLastOutputMode for KUMAdoc
    // 009 2019-10-08  RHE 0661  Return Value enlarged in Function GetUnitOfMeasureDescr to avoid overflow: Text[10] --> Text[50]
    // 010 2019-10-08  RHE 0673  Function GetUnitOfMeasureDescr extended to support Unit of Measure Translations
    // 011 2020-11-13  TMI 0946  Integrated possibilitiy to reuse last RequestPage settings for archiving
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
    // 002 2018-05-07  mr                    change ECM from KFW to PSA
    // 003 2018-09-13  dm       2067         ECM Removed
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HISPurchaseOrder.rdlc';

    Caption = 'Purchase Order';
    PreviewMode = PrintLayout;
    WordMergeDataItem = DocHeader;

    dataset
    {
        dataitem(DocHeader; "Purchase Header")
        {
            DataItemTableView = SORTING("Document Type", "No.") WHERE("Document Type" = CONST(Order));
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Purchase Order';
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    dataitem(DocHeaderText; "Purchase Document Text")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                        DataItemLinkReference = DocHeader;
                        DataItemTableView = SORTING("Document Type", "Document No.", "Document Line No.", Position, "Line No.") ORDER(Ascending) WHERE(Position = CONST("Previous Text"), "Document Line No." = CONST(0), "Order Print" = CONST(true));

                        trigger OnAfterGetRecord()
                        begin
                            LineCounter += 1;
                            MasterDoc.CheckAndAddDocTextBuffer(DocHeaderBuffer, DocLineBuffer."Line Type"::DocHeaderLine,
                              DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocHeaderLine),
                              TextBuffer, Text, GetBlobText, (LineCounter = Count), (Separator <> Separator::Space), ("Formatted Text".HasValue));
                        end;

                        trigger OnPreDataItem()
                        begin
                            TextBuffer := '';
                            LineCounter := 0;
                        end;
                    }
                    dataitem(DocLine; "Purchase Line")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                        DataItemLinkReference = DocHeader;
                        DataItemTableView = SORTING("Document Type", "Document No.", "Line No.");

                        trigger OnPreDataItem()
                        begin
                            CurrReport.Break;
                        end;
                    }
                    dataitem(RoundLoop; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        PrintOnlyIfDetail = true;
                        dataitem(HeadLineText; "Purchase Document Text")
                        {
                            DataItemTableView = SORTING("Document Type", "Document No.", "Document Line No.", Position, "Line No.");

                            trigger OnAfterGetRecord()
                            begin
                                LineCounter += 1;
                                MasterDoc.CheckAndAddLineTextBuffer(DocHeaderBuffer, DocLineBuffer."Table Type"::MainTable,
                                  DocLine."Line No.", DocLineBuffer."Line Type"::PosHeaderLine,
                                  DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosHeaderLine, DocLine.Indentation - 1),
                                  TextBuffer, Text, GetBlobText, (LineCounter = Count), (Separator <> Separator::Space), ("Formatted Text".HasValue));
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not DocLine."Print Line" then begin
                                    CurrReport.Break;
                                end;

                                HeadLineText.SetRange("Document Type", DocLine."Document Type");
                                HeadLineText.SetRange("Document No.", DocLine."Document No.");
                                HeadLineText.SetRange("Document Line No.", DocLine."Line No.");
                                HeadLineText.SetRange("Order Print", true);
                                HeadLineText.SetRange(Position, Position::"Previous Text");

                                TextBuffer := '';
                                LineCounter := 0;
                            end;
                        }
                        dataitem(DocLines; "Integer")
                        {
                            DataItemTableView = SORTING(Number) ORDER(Ascending) WHERE(Number = CONST(1));

                            trigger OnAfterGetRecord()
                            begin
                                // Init Line Buffer
                                with DocLineBuffer do begin
                                    InitByPurchaseLine(DocHeaderBuffer."Doc Type", DocLineBuffer."Table Type"::MainTable, DocLine);

                                    "Line Format String" :=
                                      DocLineFormatRec.GetLineFormatForStyleIndent(CurrReport.ObjectId(false), "Line Type", DocLine."Font Style", DocLine.Indentation - 1);
                                    "Cross-Reference No." := CrossRefNo;

                                    // start zpe004.jop
                                    OnBeforeAddDocumentLine(DocHeaderBuffer, DocLineBuffer);
                                    // stop zpe004.jop
                                    MasterDoc.AddDocLine(DocHeaderBuffer, DocLineBuffer);
                                    // start zpe004.jop
                                    OnAfterAddDocumentLine(DocHeaderBuffer, DocLineBuffer);
                                    // stop zpe004.jop

                                    // start psa001.tmi
                                    // Start kfw006.wme
                                    // Retrieve/add item attribute info
                                    //IF DocLine.Type = DocLine.Type::Item THEN BEGIN
                                    // KFWMasterDocReportMgt.AddMasterDocItemAttribValueMapping(
                                    //   MasterDoc,CurrReport.OBJECTID(FALSE),
                                    //   DocHeaderBuffer,"Table Type"::MainTable,
                                    //  DocLine."Line No.",DocLine."No.",DocLine.Indentation);
                                    //END;
                                    // Stop kfw006.wme
                                    // stop psa001.tmi

                                    // Retrieve/Add Assembly Info

                                    // Retrieve/Add Shipment Info
                                end;
                            end;
                        }
                        dataitem(FootLineText; "Purchase Document Text")
                        {
                            DataItemTableView = SORTING("Document Type", "Document No.", "Document Line No.", Position, "Line No.");

                            trigger OnAfterGetRecord()
                            begin
                                LineCounter += 1;
                                MasterDoc.CheckAndAddLineTextBuffer(DocHeaderBuffer, DocLineBuffer."Table Type"::MainTable,
                                  DocLine."Line No.", DocLineBuffer."Line Type"::PosFooterLine,
                                  DocLineFormatRec.GetLineFormatDefaultIndent(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::PosFooterLine, DocLine.Indentation - 1),
                                  TextBuffer, Text, GetBlobText, (LineCounter = Count), (Separator <> Separator::Space), ("Formatted Text".HasValue));
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not DocLine."Print Line" then begin
                                    CurrReport.Break;
                                end;

                                FootLineText.SetRange("Document Type", DocLine."Document Type");
                                FootLineText.SetRange("Document No.", DocLine."Document No.");
                                FootLineText.SetRange("Document Line No.", DocLine."Line No.");
                                FootLineText.SetRange("Order Print", true);
                                FootLineText.SetRange(Position, Position::"After Text");

                                TextBuffer := '';
                                LineCounter := 0;
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                PurchLine.FindSet(false, false)
                            else
                                PurchLine.Next;
                            DocLine := PurchLine;

                            if not DocLine."Print Line" then begin
                                // start kfw003.tmi
                                //CurrReport.BREAK;
                                CurrReport.Skip;
                                // stop kfw003.tmi
                            end;

                            if DocLine."Vendor Item No." <> '' then begin
                                CrossRefNo := DocLine."Vendor Item No.";
                            end else begin
                                CrossRefNo := DocLine."Cross-Reference No.";
                            end;

                            NNC_TotalLineAmt += PurchLine."Line Amount";
                            NNC_TotalInvDiscAmt += PurchLine."Inv. Discount Amount";
                            NNC_TotalLCY := NNC_TotalLineAmt - NNC_TotalInvDiscAmt;
                            NNC_VATAmt := VATAmountLine.GetTotalVATAmount;
                            if DocHeader."Prices Including VAT" then begin
                                NNC_TotalExclVAT := NNC_TotalLCY - NNC_VATAmt;
                                NNC_TotalInclVAT := NNC_TotalLCY;
                            end else begin
                                NNC_TotalExclVAT := NNC_TotalLCY;
                                NNC_TotalInclVAT := NNC_TotalLCY + NNC_VATAmt;
                            end;
                            NNC_PmtDiscOnVAT := -VATDiscountAmount;
                        end;

                        trigger OnPostDataItem()
                        begin
                            with DocHeaderBuffer do begin
                                // Update VAT Values
                                "VAT Amount" := VATAmountLine.GetTotalVATAmount;
                                "Total excl. VAT" := NNC_TotalExclVAT;
                                "Total incl.VAT" := NNC_TotalInclVAT;
                                "Total LCY" := NNC_TotalLCY;
                                "Payment Disc. on VAT" := NNC_PmtDiscOnVAT;
                                "Total LineAmount" := NNC_TotalLineAmt;
                                "Inv. Disc. Amount" := NNC_TotalInvDiscAmt;
                                "VAT Amount Caption" := VATAmountLine.VATAmountText;
                                "Prepayment Total Amount" := PrepmtTotalAmountInclVAT;
                                "Prepayment VAT Amount" := PrepmtVATAmount;

                                if (PrepmtTotalAmountInclVAT <> 0) and (DocHeader."Prepmt. Payment Terms Code" <> '') then begin
                                    PrepmtPaymentTerms.Get(DocHeader."Prepmt. Payment Terms Code");
                                    PrepmtPaymentTerms.TranslateDescription(PrepmtPaymentTerms, DocHeader."Language Code");
                                    DocHeaderBuffer."Prepayment Payment Terms" := PrepmtPaymentTerms.Description;
                                end;

                                MasterDoc.UpdateDocHeader(DocHeaderBuffer);
                            end;

                            PurchLine.DeleteAll;

                            // Check/Set Shipment Method
                            if DocHeader."Shipment Method Code" <> '' then begin
                                ShipmentMethod.Get(DocHeader."Shipment Method Code");
                                ShipmentMethod.TranslateDescription(ShipmentMethod, DocHeader."Language Code");
                                MasterDoc.AddDocTotalText(DocHeaderBuffer, 0, DocHeaderBuffer.GetShipmentMethodCaption + ' ' + ShipmentMethod.Description);
                            end;

                            // Check/Set Payment Terms
                            if DocHeader."Payment Terms Code" <> '' then begin
                                PaymentTerms.Get(DocHeader."Payment Terms Code");
                                PaymentTerms.TranslateDescription(PaymentTerms, DocHeader."Language Code");
                                MasterDoc.AddDocTotalText(DocHeaderBuffer, 0, DocHeaderBuffer.GetPaymentTermsCaption + ' ' + PaymentTerms.Description);
                            end;
                        end;

                        trigger OnPreDataItem()
                        begin
                            MoreLines := PurchLine.FindLast;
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
                    dataitem(DocFooterText; "Purchase Document Text")
                    {
                        DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                        DataItemLinkReference = DocHeader;
                        DataItemTableView = SORTING("Document Type", "Document No.", "Document Line No.", Position, "Line No.") ORDER(Ascending) WHERE(Position = CONST("After Text"), "Document Line No." = CONST(0), "Order Print" = CONST(true));

                        trigger OnAfterGetRecord()
                        begin
                            LineCounter += 1;
                            MasterDoc.CheckAndAddDocTextBuffer(DocHeaderBuffer, DocLineBuffer."Line Type"::DocFooterLine,
                              DocLineFormatRec.GetLineFormatDefault(CurrReport.ObjectId(false), DocLineFormatRec."Line Type"::DocFooterLine),
                              TextBuffer, Text, GetBlobText, (LineCounter = Count), (Separator <> Separator::Space), ("Formatted Text".HasValue));
                        end;

                        trigger OnPreDataItem()
                        begin
                            TextBuffer := '';
                            LineCounter := 0;
                        end;
                    }
                    dataitem(VATSpec; "Integer")
                    {
                        DataItemTableView = SORTING(Number);

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);

                            MasterDoc.AddDocVATLine(DocHeaderBuffer, VATAmountLine."VAT Identifier", VATAmountLine."VAT %",
                              VATAmountLine."VAT Amount", VATAmountLine."VAT Base", VATAmountLine."Line Amount",
                              VATAmountLine."Inv. Disc. Base Amount", VATAmountLine."Invoice Discount Amount");
                        end;

                        trigger OnPreDataItem()
                        begin
                            if VATAmount = 0 then
                                CurrReport.Break;
                            SetRange(Number, 1, VATAmountLine.Count);

                            if VATAmountLine.Count <= 1 then begin
                                CurrReport.Break;
                            end;

                            CurrReport.CreateTotals(
                              VATAmountLine."Line Amount", VATAmountLine."Inv. Disc. Base Amount",
                              VATAmountLine."Invoice Discount Amount", VATAmountLine."VAT Base", VATAmountLine."VAT Amount");
                        end;
                    }
                    dataitem(VATSpecLCY; "Integer")
                    {
                        DataItemTableView = SORTING(Number);

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);

                            VALVATBaseLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                                               DocHeader."Posting Date", DocHeader."Currency Code",
                                               VATAmountLine."VAT Base", DocHeader."Currency Factor"));
                            VALVATAmountLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                                                 DocHeader."Posting Date", DocHeader."Currency Code",
                                                 VATAmountLine."VAT Amount", DocHeader."Currency Factor"));

                            MasterDoc.AddDocVATLineLCY(DocHeaderBuffer, VATAmountLine."VAT Identifier", VATAmountLine."VAT %",
                              VALExchRate, VALVATBaseLCY, VALVATAmountLCY);
                        end;

                        trigger OnPreDataItem()
                        begin
                            if (not GLSetup."Print VAT specification in LCY") or
                               (DocHeader."Currency Code" = '') or
                               (VATAmountLine.GetTotalVATAmount = 0)
                            then
                                CurrReport.Break;

                            SetRange(Number, 1, VATAmountLine.Count);
                            CurrReport.CreateTotals(VALVATBaseLCY, VALVATAmountLCY);

                            CurrExchRate.FindCurrency(DocHeader."Posting Date", DocHeader."Currency Code", 1);
                            VALExchRate := StrSubstNo(C_KFW_ExchangeRate, CurrExchRate."Relational Exch. Rate Amount", CurrExchRate."Exchange Rate Amount");
                        end;
                    }
                    dataitem(PrepmtLoop; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not PrepmtInvBuf.FindSet(false, false) then
                                    CurrReport.Break;
                            end else
                                if PrepmtInvBuf.Next = 0 then
                                    CurrReport.Break;

                            with DocLineBuffer do begin
                                InitLine(DocHeaderBuffer, DocLineBuffer."Table Type"::PrepaymentTable);
                                "Line Type" := "Line Type"::Default;
                                DocLineBuffer."No." := PrepmtInvBuf."G/L Account No.";
                                Description := PrepmtInvBuf.Description;
                                "Dimension Set ID" := PrepmtInvBuf."Dimension Set ID";
                                if DocHeader."Prices Including VAT" then begin
                                    "Line Amount" := PrepmtInvBuf."Amount Incl. VAT";
                                end else begin
                                    "Line Amount" := PrepmtInvBuf.Amount;
                                end;
                                MasterDoc.AddDocPrepaymentLine(DocLineBuffer);
                            end;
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
                    dataitem(PrepmtVATSpec; "Integer")
                    {
                        DataItemTableView = SORTING(Number);

                        trigger OnAfterGetRecord()
                        begin
                            PrepmtVATAmountLine.GetLine(Number);

                            MasterDoc.AddDocPrepaymentVATLine(DocHeaderBuffer, PrepmtVATAmountLine."VAT Identifier", PrepmtVATAmountLine."VAT %",
                              PrepmtVATAmountLine."VAT Amount", PrepmtVATAmountLine."VAT Base", PrepmtVATAmountLine."Line Amount",
                              PrepmtVATAmountLine."Inv. Disc. Base Amount", PrepmtVATAmountLine."Invoice Discount Amount");
                        end;

                        trigger OnPreDataItem()
                        begin
                            SetRange(Number, 1, PrepmtVATAmountLine.Count);
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    PrepmtLine: Record "Purchase Line" temporary;
                    TempLine: Record "Purchase Line" temporary;
                begin
                    Clear(PurchLine);
                    Clear(PurchPost);
                    PurchLine.DeleteAll;
                    VATAmountLine.DeleteAll;
                    PurchPost.GetPurchLines(DocHeader, PurchLine, 0);
                    PurchLine.CalcVATAmountLines(0, DocHeader, PurchLine, VATAmountLine);
                    PurchLine.UpdateVATOnLines(0, DocHeader, PurchLine, VATAmountLine);
                    VATAmount := VATAmountLine.GetTotalVATAmount;
                    VATBaseAmount := VATAmountLine.GetTotalVATBase;
                    VATDiscountAmount :=
                      VATAmountLine.GetTotalVATDiscount(DocHeader."Currency Code", DocHeader."Prices Including VAT");
                    TotalAmountInclVAT := VATAmountLine.GetTotalAmountInclVAT;

                    PrepmtInvBuf.DeleteAll;
                    PurchPostPrepmt.GetPurchLines(DocHeader, 0, PrepmtLine);
                    if not PrepmtLine.IsEmpty then begin
                        PurchPostPrepmt.GetPurchLinesToDeduct(DocHeader, TempLine);
                        if not TempLine.IsEmpty then
                            PurchPostPrepmt.CalcVATAmountLines(DocHeader, TempLine, PrepmtVATAmountLineDeduct, 1);
                    end;
                    PurchPostPrepmt.CalcVATAmountLines(DocHeader, PrepmtLine, PrepmtVATAmountLine, 0);
                    if PrepmtVATAmountLine.FindSet then
                        repeat
                            PrepmtVATAmountLineDeduct := PrepmtVATAmountLine;
                            if PrepmtVATAmountLineDeduct.Find then begin
                                PrepmtVATAmountLine."VAT Base" := PrepmtVATAmountLine."VAT Base" - PrepmtVATAmountLineDeduct."VAT Base";
                                PrepmtVATAmountLine."VAT Amount" := PrepmtVATAmountLine."VAT Amount" - PrepmtVATAmountLineDeduct."VAT Amount";
                                PrepmtVATAmountLine."Amount Including VAT" := PrepmtVATAmountLine."Amount Including VAT" -
                                  PrepmtVATAmountLineDeduct."Amount Including VAT";
                                PrepmtVATAmountLine."Line Amount" := PrepmtVATAmountLine."Line Amount" - PrepmtVATAmountLineDeduct."Line Amount";
                                PrepmtVATAmountLine."Inv. Disc. Base Amount" := PrepmtVATAmountLine."Inv. Disc. Base Amount" -
                                  PrepmtVATAmountLineDeduct."Inv. Disc. Base Amount";
                                PrepmtVATAmountLine."Invoice Discount Amount" := PrepmtVATAmountLine."Invoice Discount Amount" -
                                  PrepmtVATAmountLineDeduct."Invoice Discount Amount";
                                PrepmtVATAmountLine."Calculated VAT Amount" := PrepmtVATAmountLine."Calculated VAT Amount" -
                                  PrepmtVATAmountLineDeduct."Calculated VAT Amount";
                                PrepmtVATAmountLine.Modify;
                            end;
                        until PrepmtVATAmountLine.Next = 0;
                    PurchPostPrepmt.UpdateVATOnLines(DocHeader, PrepmtLine, PrepmtVATAmountLine, 0);
                    PurchPostPrepmt.BuildInvLineBuffer2(DocHeader, PrepmtLine, 0, PrepmtInvBuf);
                    PrepmtVATAmount := PrepmtVATAmountLine.GetTotalVATAmount;
                    PrepmtVATBaseAmount := PrepmtVATAmountLine.GetTotalVATBase;
                    PrepmtTotalAmountInclVAT := PrepmtVATAmountLine.GetTotalAmountInclVAT;

                    NNC_TotalLCY := 0;
                    NNC_TotalExclVAT := 0;
                    NNC_VATAmt := 0;
                    NNC_TotalInclVAT := 0;
                    NNC_PmtDiscOnVAT := 0;
                    NNC_TotalLineAmt := 0;
                    NNC_TotalInvDiscAmt := 0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                PrintOutput := not (OutputMode = OutputMode::Preview);
                // start kfw002.tmi
                //IF PurchSetup."Sanction Check" AND PrintOutput
                //THEN BEGIN
                //  TESTFIELD(Status,Status::Released);
                if PrintOutput then begin
                    if not (Status in [Status::Released, Status::"Pending Prepayment"]) then
                        FieldError(Status);
                    // stop kfw002.tmi
                end;

                if PurchLib.RunCalcPosNoInPurchLines(DocHeader, false) then begin
                    if Status = Status::Open then begin
                        PurchLib.RunCalcPosNoInPurchLines(DocHeader, true);
                        Commit;
                    end;
                end;

                PurchLib.CheckTotalStructureInPurchLine(DocHeader,
                  true);        // TRUE: Also check field Totaling in the lines
                // Start ZPE001.tme
                if PurchSetup."Check Pos.-No. In Purch. Lines" <> PurchSetup."Check Pos.-No. In Purch. Lines"::" " then begin
                    // Stop ZPE001.tme
                    PurchLib.CheckPosNoNotEmptyInPurchLine(DocHeader);
                end;

                CurrReport.Language := Language.GetLanguageID("Language Code");

                // IF PrintOutput AND GenLib.ECMIsLicensed THEN BEGIN
                //  IF GUIALLOWED THEN BEGIN   // Printed By User?
                //    "Unp. Document to archive ECM" := TRUE;
                //    MODIFY;
                //  END ELSE BEGIN  // Print From Job Queue for hanging Documents
                //    DocumentID := Bridge.SetIndexFields(TABLENAME, GETPOSITION(FALSE), FALSE, FALSE);
                //  END;
                // END;

                if PrintOutput then begin
                    MasterDoc.RunArchiveManagement(DocHeader, ArchiveDocument, LogInteraction, Usage);
                    MasterDoc.RunSegManagement(DocHeader, LogInteraction, Usage);
                end;
                Mark(true);

                // start zpe005.gte
                isHandled := false;
                OnBeforeCreateDocumentHeader(DocHeaderBuffer, DocLineBuffer, isHandled, DocHeader);
                if not isHandled then begin
                    // stop zpe005.gte
                    // Fill Header Buffer
                    CreateDocumentHeader;
                    // start zpe005.gte
                end;
                // stop zpe005.gte

                // start zpe005.gte
                isHandled := false;
                OnBeforeCreateDocumentHeading(DocHeaderBuffer, DocLineBuffer, isHandled, DocHeader, DocHdgBuffer);
                if not isHandled then begin
                    // stop zpe005.gte
                    // Fill Heading Buffer
                    CreateDocumentHeading;
                    // start zpe005.gte
                end;
                // stop zpe005.gte
            end;

            trigger OnPostDataItem()
            begin
                // Code in Funktion ausgelagert für die bessere Mergbarkeit
                PrintMasterReport;
            end;

            trigger OnPreDataItem()
            begin
                // start zpe008.tmi
                DocumentDispSingleInstance.SetLastOutputMode(OutputMode)
                // stop zpe008.tmi
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(NoOfCopies; NoOfCopies)
                    {
                        ApplicationArea = KVSBasic;
                        Caption = 'Number of Copies';
                    }
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        ApplicationArea = KVSBasic;
                        Caption = 'Show Internal Information';
                    }
                    field(ArchiveDocument; ArchiveDocument)
                    {
                        ApplicationArea = KVSBasic;
                        Caption = 'Archive Document';

                        trigger OnValidate()
                        begin
                            if not ArchiveDocument then
                                LogInteraction := false;
                        end;
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        ApplicationArea = KVSBasic;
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
                        ApplicationArea = KVSBasic;
                        Caption = 'Print with Notepaper';
                    }
                    field(PrintOrderCancelation; PrintOrderCancelation)
                    {
                        ApplicationArea = KVSBasic;
                        Caption = 'Print Order Cancelation';
                    }
                    field(OutputMode; OutputMode)
                    {
                        ApplicationArea = KVSBasic;
                        Caption = 'Output';
                        OptionCaption = ',Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML';
                        Visible = (NOT isWebClient);

                        trigger OnValidate()
                        begin
                            MasterDoc.ValidateOutputMode(OutputMode, ShowPrinterSelection, SelectedPrinterName);
                            RequestOptionsPage.Update;
                        end;
                    }
                    field(PrinterSelection; SelectedPrinterName)
                    {
                        ApplicationArea = KVSBasic;
                        Caption = 'Printer';
                        Enabled = ShowPrinterSelection;
                        LookupPageID = Printers;
                        TableRelation = Printer.ID;
                        Visible = (NOT isWebClient);
                    }
                    field(OutputModeWebClient; OutputMode)
                    {
                        ApplicationArea = KVSBasic;
                        Caption = 'Output';
                        OptionCaption = ',Preview,Print,,PDF,Word,Excel,XML,HTML';
                        Visible = (isWebClient);

                        trigger OnValidate()
                        begin
                            MasterDoc.ValidateOutputMode(OutputMode, ShowPrinterSelection, SelectedPrinterName);
                            RequestOptionsPage.Update;
                        end;
                    }
                    field(SaveOptions; SaveOptions)
                    {
                        ApplicationArea = KVSBasic;
                        Caption = 'SaveOptions';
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
            Usage := Usage::"P.Order";

            // start zpe006.tmi
            isWebClient := (CurrentClientType = CLIENTTYPE::Web);
            // stop zpe006.tmi
        end;

        trigger OnOpenPage()
        var
            ParamsLoc: Text;
            DocHeaderLoc: Record "Purchase Header";
        begin
            // start kfw002.tmi
            if DocumentDispSingleInstance.GetRequestPageOnly then begin
                ProcessingMode := ProcessingMode::RequestPage;
            end;
            // stop kfw002.tmi
            case ProcessingMode of
                ProcessingMode::Control:
                    begin
                        OutputMode := DocumentDispSingleInstance.GetOutputMode;
                        ReportRequestPage.SetProcessingMode(ProcessingMode::RequestPage);
                        ReportRequestPage.SetOutputMode(OutputMode);
                        DocHeaderLoc.CopyFilters(DocHeader);
                        ReportRequestPage.SetTableView(DocHeaderLoc);
                        ParamsLoc := ReportRequestPage.RunRequestPage;
                        if ParamsLoc <> '' then begin
                            // start kfw002.tmi
                            MasterDoc.SaveDefaultReportSettings(ReportID, ParamsLoc);
                            // stop kfw002.tmi
                            ReportPrint.SetProcessingMode(ProcessingMode::Print);
                            ReportPrint.Print(ParamsLoc);
                            // start zpe008.tmi
                        end else begin
                            DocumentDispSingleInstance.SetLastOutputMode(0); // Preview/Default to prevent archiving
                                                                             // stop zpe008.tmi
                        end;
                        CurrReport.Quit;
                    end;

                ProcessingMode::RequestPage:
                    begin
                        // start kfw004.tmi
                        InitLogInteraction;
                        // Start ZPE003.tme
                        ArchiveDocument := PurchSetup."Archive Orders";
                        // Stop ZPE003.tme
                        if ProcessingMode = ProcessingMode::RequestPage then begin
                            LogInteractionEnable := LogInteraction;
                        end;
                        // stop kfw004.tmi

                        // start kfw002.tmi + kfw005.tmi
                        InitOptions('');
                        // stop kfw002.tmi + kfw005.tmi
                        if OutputMode = 0 then begin
                            OutputMode := DocumentDispSingleInstance.GetOutputMode;
                        end;
                        MasterDoc.ValidateOutputMode(OutputMode, ShowPrinterSelection, SelectedPrinterName);
                        RequestOptionsPage.Update;
                    end;

                ProcessingMode::Print:
                    begin
                        OutputFilePath := DocumentDispSingleInstance.GetOutputFileName;
                        if OutputFileName = '' then begin
                            OutputFilePath := MasterDoc.GetServerPathFileName(ReportID, '', '');
                        end;
                    end;
            end;

            // Init RequestPage
            // start kfw004.tmi
            //InitLogInteraction;
            //ArchiveDocument := PurchSetup."Arch. Orders and Ret. Orders";
            //IF ProcessingMode = ProcessingMode::RequestPage THEN BEGIN
            //  LogInteractionEnable := LogInteraction;
            //END;
            // stop kfw004.tmi
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        if not Evaluate(ReportID, CopyStr(CurrReport.ObjectId(false), 7)) then
            CurrReport.Quit;

        GLSetup.Get;
        CompanyInfo.Get;
        SalesSetup.Get;
        PurchSetup.Get;
    end;

    trigger OnPreReport()
    begin
        if not DocumentDispSingleInstance.GetRequestPage then begin
            if DocumentDispSingleInstance.GetPrintWithLogo then begin
                // start zpe011.tmi
                if DocumentDispSingleInstance.UseLastSettings() then begin
                    InitOptions(MasterDoc.GetLastSettingName());
                end;
                // stop zpe011.tmi
                PrintOnNotePaper := false;
                // start zpe011.tmi
                //ShowInternalInfo := FALSE;
                // stop zpe011.tmi
            end;
            // start kfw005.tmi
            //SetProcessingMode(ProcessingMode::Print);
            //OutputMode := DocumentDispSingleInstance.GetOutputMode;
            //OutputFilePath := DocumentDispSingleInstance.GetOutputFileName;
            // stop kfw005.tmi
        end;

        if DocumentDispSingleInstance.GetOutputMode > 0 then begin
            OutputMode := DocumentDispSingleInstance.GetOutputMode;
            OutputFilePath := DocumentDispSingleInstance.GetOutputFileName;
        end;

        // start kfw001.tmi
        DocumentDispSingleInstance.SetClientReportID(ReportID);
        // stop kfw001.tmi
        MasterDoc.InitMaster(ReportID, NoOfCopies, PrintOnNotePaper, ShowInternalInfo);
    end;

    var
        C_KFW_DocCaption: Label 'Purchase Order';
        C_KFW_DocNoCaption: Label 'Order No.';
        C_KFW_ExchangeRate: Label 'Exchange rate: %1/%2';
        C_KFW_DocCaption2: Label 'Purchase Order Cancelation';
        DocHeaderBuffer: Record "Document Header Buffer" temporary;
        DocLineBuffer: Record "Document Line Buffer" temporary;
        DocHdgBuffer: Record "Document Heading Buffer";
        DocLineFormatRec: Record "Document Line Format";
        GLSetup: Record "General Ledger Setup";
        ShipmentMethod: Record "Shipment Method";
        PaymentTerms: Record "Payment Terms";
        CompanyInfo: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        VATAmountLine: Record "VAT Amount Line" temporary;
        Language: Record Language;
        Country: Record "Country/Region";
        CurrExchRate: Record "Currency Exchange Rate";
        PurchLine: Record "Purchase Line" temporary;
        PurchSetup: Record "Purchases & Payables Setup";
        RespCenter: Record "Responsibility Center";
        PrepmtPaymentTerms: Record "Payment Terms";
        PrepmtVATAmountLine: Record "VAT Amount Line" temporary;
        PrepmtVATAmountLineDeduct: Record "VAT Amount Line" temporary;
        PrepmtInvBuf: Record "Prepayment Inv. Line Buffer" temporary;
        GenLib: Codeunit "General Lib";
        FormatAddr: Codeunit "Format Address";
        DocumentPrint: Codeunit "Document-Print";
        ReportUtils: Codeunit "Report Utilities";
        SegManagement: Codeunit SegManagement;
        ArchiveManagement: Codeunit ArchiveManagement;
        PurchLib: Codeunit "Purchase Lib";
        DocumentCountPrinted: Codeunit "Purch.Header-Printed";
        PurchPost: Codeunit "Purch.-Post";
        PurchPostPrepmt: Codeunit "Purchase-Post Prepayments";
        DocumentDispSingleInstance: Codeunit "Document Disp. SingleInstance";
        KFWMasterDocReportMgt: Codeunit "KFW Master Doc. Report Mgt.";
        MasterDoc: Report "HIS Master Document";
        ReportPrint: Report "HIS Purchase - Order";
        ReportRequestPage: Report "HIS Purchase - Order";
        DocumentID: Text;
        TextBuffer: Text;
        OutputFileName: Text;
        OutputFilePath: Text;
        CountryName: Text[50];
        SelectedPrinterName: Text;
        RequestPageParameters: Text;
        VendorAddr: array[10] of Text[100];
        ShipToAddr: array[10] of Text[100];
        BuyFromAddr: array[10] of Text[100];
        CrossRefNo: Code[20];
        VALExchRate: Text[50];
        CompanyAddr: array[10] of Text[100];
        VATAmount: Decimal;
        VATBaseAmount: Decimal;
        VATDiscountAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        NNC_TotalLCY: Decimal;
        NNC_TotalExclVAT: Decimal;
        NNC_VATAmt: Decimal;
        NNC_TotalInclVAT: Decimal;
        NNC_PmtDiscOnVAT: Decimal;
        NNC_TotalLineAmt: Decimal;
        NNC_TotalInvDiscAmt: Decimal;
        PrepmtVATAmount: Decimal;
        PrepmtVATBaseAmount: Decimal;
        PrepmtTotalAmountInclVAT: Decimal;
        PrepmtLineAmount: Decimal;
        ReportID: Integer;
        NoOfCopies: Integer;
        i: Integer;
        NoOfRecords: Integer;
        LineCounter: Integer;
        ProcessingMode: Option Control,RequestPage,Print;
        OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML;
        PrintUsage: Option "Order Confirmation","Work Order",,,,,,,,,,"Pro Forma Invoice";
        PrintMode: Option "PDF-Mail",Fax,Print;
        PrintOption: Option "PDF-Mail",Fax,Print;
        Usage: Option "S.Quote","S.Order","S.Invoice","S.Cr.Memo","S.Test","P.Quote","P.Order","P.Invoice","P.Cr.Memo","P.Receipt","P.Ret.Shpt.","P.Test","B.Stmt","B.Recon.Test","B.Check",Reminder,"Fin.Charge","Rem.Test","F.C.Test","Prod. Order","S.Blanket","P.Blanket",M1,M2,M3,M4,Inv1,Inv2,Inv3,"SM.Quote","SM.Order","SM.Invoice","SM.Credit Memo","SM.Contract Quote","SM.Contract","SM.Test","S.Return","P.Return","S.Shipment","S.Ret.Rcpt.","S.Work Order","Invt. Period Test","SM.Shipment","S.Test Prepmt.","P.Test Prepmt.","S.Arch. Quote","S.Arch. Order","P.Arch. Quote","P.Arch. Order","S. Arch. Return Order","P. Arch. Return Order","Asm. Order","P.Assembly Order","S.Order Pick Instruction",,,,,,,"S.Prof.Inv.",,,,,,,,,,,,,,,,,,,,,,,,,"C.Statement","V.Remittance";
        PrintOutput: Boolean;
        PrintOnNotePaper: Boolean;
        ShowInternalInfo: Boolean;
        DisplayAssemblyInfo: Boolean;
        ArchiveDocument: Boolean;
        LogInteraction: Boolean;
        [InDataSet]
        ArchiveDocumentEnable: Boolean;
        [InDataSet]
        LogInteractionEnable: Boolean;
        MoreLines: Boolean;
        PrintAddress: Boolean;
        [InDataSet]
        ShowPrinterSelection: Boolean;
        [InDataSet]
        SaveOptions: Boolean;
        PrintOrderCancelation: Boolean;
        isHandled: Boolean;
        [InDataSet]
        isWebClient: Boolean;

    [Scope('Internal')]
    procedure InitializeRequest(NoOfCopiesFrom: Integer; ShowInternalInfoFrom: Boolean; ArchiveDocumentFrom: Boolean; LogInteractionFrom: Boolean; PrintFrom: Boolean)
    begin
        NoOfCopies := NoOfCopiesFrom;
        ShowInternalInfo := ShowInternalInfoFrom;
        ArchiveDocument := ArchiveDocumentFrom;
        LogInteraction := LogInteractionFrom;
        PrintOutput := PrintFrom;
    end;

    [Scope('Internal')]
    procedure SetProcessingMode(ModePar: Option)
    begin
        ProcessingMode := ModePar;
    end;

    [Scope('Internal')]
    procedure SetOutputMode(ModePar: Option)
    begin
        // Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML
        OutputMode := ModePar;
    end;

    [Scope('Internal')]
    procedure SetOutFileName(OutFilePar: Text)
    begin
        OutputFileName := OutFilePar;
    end;

    [Scope('Internal')]
    procedure PrintReport(OutputModePar: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML; SalesHeaderPar: RecordRef; FileNamePar: Text)
    begin
        ReportPrint.SetProcessingMode(ProcessingMode::Print);
        ReportPrint.SetOutputMode(OutputModePar);
        ReportPrint.SetOutFileName(FileNamePar);
        ReportPrint.Print('', '', SalesHeaderPar);
    end;

    [Scope('Internal')]
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractTmplCode(13) <> '';
    end;

    [Scope('Internal')]
    procedure GetOutputMode() OutputModeLoc: Text
    begin
        OutputModeLoc := Format(OutputMode);
        exit(OutputModeLoc);
    end;

    [Scope('Internal')]
    procedure InitOptions(OptionNamePar: Text)
    begin
        // start kfw002.tmi + kfw005.tmi
        // Initialize Option settings
        if not Evaluate(ReportID, CopyStr(CurrReport.ObjectId(false), 7)) then
            CurrReport.Quit;
        if not Evaluate(NoOfCopies, MasterDoc.GetDefaultReportOption(ReportID, 'NoOfCopies', OptionNamePar)) then
            NoOfCopies := 0;
        if not Evaluate(ShowInternalInfo, MasterDoc.GetDefaultReportOption(ReportID, 'ShowInternalInfo', OptionNamePar)) then
            ShowInternalInfo := false;
        if not Evaluate(PrintOnNotePaper, MasterDoc.GetDefaultReportOption(ReportID, 'PrintOnNotePaper', OptionNamePar)) then
            PrintOnNotePaper := false;
        if not Evaluate(DisplayAssemblyInfo, MasterDoc.GetDefaultReportOption(ReportID, 'DisplayAssemblyInfo', OptionNamePar)) then
            DisplayAssemblyInfo := false;
        if not Evaluate(PrintOrderCancelation, MasterDoc.GetDefaultReportOption(ReportID, 'PrintOrderCancelation', OptionNamePar)) then
            PrintOrderCancelation := false;
        if not Evaluate(OutputMode, MasterDoc.GetDefaultReportOption(ReportID, 'OutputMode', OptionNamePar)) then
            OutputMode := 0;
        if not Evaluate(SelectedPrinterName, MasterDoc.GetDefaultReportOption(ReportID, 'SelectedPrinterName', OptionNamePar)) then
            SelectedPrinterName := '';
        // stop kfw002.tmi
        // start kfw004.tmi
        if not Evaluate(ArchiveDocument, MasterDoc.GetDefaultReportOption(ReportID, 'ArchiveDocument', OptionNamePar)) then
            ArchiveDocument := false;
        // stop kfw004.tmi + kfw005.tmi
    end;

    local procedure CreateDocumentHeader()
    begin
        with DocHeaderBuffer do begin
            InitFields("Doc Scope"::Purchase, "Doc Type"::Order, DocHeader."No.", 0, 0);

            "Language Code" := DocHeader."Language Code";
            "Dimension Set ID" := DocHeader."Dimension Set ID";

            SetCompanyInfo(DocHeader."Responsibility Center");

            "Doc Caption" := DocCaption;
            "Doc No. Caption" := C_KFW_DocNoCaption;
            "Version Info" := '';
            "Doc Date" := DocHeader."Document Date";
            "Price incl. VAT" := DocHeader."Prices Including VAT";
            // start kfw002.tmi
            "Document ID" := DocumentID;
            // stop kfw002.tmi

            FormatAddr.PurchHeaderBuyFrom(VendorAddr, DocHeader);
            SetDestAddress(VendorAddr);

            if RespCenter.Get(DocHeader."Responsibility Center") then begin
                FormatAddr.RespCenter(CompanyAddr, RespCenter);
            end else begin
                FormatAddr.Company(CompanyAddr, CompanyInfo);
            end;

            // Check/Set ShipToAddress
            PrintAddress := false;
            FormatAddr.PurchHeaderShipTo(ShipToAddr, DocHeader);
            for i := 1 to ArrayLen(ShipToAddr) do begin
                if (ShipToAddr[i] <> CompanyAddr[i])
                then begin
                    PrintAddress := true;
                end;
            end;
            if PrintAddress then begin
                SetShipToAddress(ShipToAddr);
            end;

            // Check/Set InvoiceToAddress
            PrintAddress := false;
            FormatAddr.PurchHeaderBuyFrom(BuyFromAddr, DocHeader);
            for i := 1 to ArrayLen(BuyFromAddr) do begin
                if BuyFromAddr[i] <> VendorAddr[i]
                then begin
                    PrintAddress := true;
                end;
            end;
            if PrintAddress then begin
                SetInvoiceToAddress(BuyFromAddr);
                "Invoice Address Caption" := GetBuyFromAddressCaption;
            end;

            DocHeaderBuffer."Currency Code" := DocHeader."Currency Code";
            if DocHeader."Currency Code" = '' then begin
                GLSetup.TestField("LCY Code");
                DocHeaderBuffer."Currency Code" := GLSetup."LCY Code";
            end;
            "Total Text" := StrSubstNo(GetTotalCurrency, DocHeaderBuffer."Currency Code");
            "Total incl. VAT Caption" := StrSubstNo(GetTotalInclVAT, DocHeaderBuffer."Currency Code");
            "Total excl. VAT Caption" := StrSubstNo(GetTotalExclVAT, DocHeaderBuffer."Currency Code");

            // start kfw002.tmi
            "Shipment Return Date Caption" := GetExpectedDateCaption;
            // stop kfw002.tmi

            MasterDoc.AddDocHeader(DocHeaderBuffer);
        end;
    end;

    local procedure CreateDocumentHeading()
    var
        SalesPurchPerson_NameLoc: Text[50];
        SalesPurchPerson2_NameLoc: Text[50];
        SalesPurchPerson2_PhoneNoLoc: Text[30];
        SalesPurchPerson2_FaxNoLoc: Text[30];
        SalesPurchPerson2_EmailLoc: Text[80];
    begin
        with DocHeader do begin
            MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
              C_KFW_DocNoCaption, DocHdgBuffer.FormatBoldWhiteSmoke,
              "No.", DocHdgBuffer.FormatBoldWhiteSmoke, '', '', '', '', '', '');

            // start psa001.tmi
            if "Job No." <> '' then begin
                MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                  DocHeaderBuffer.GetJobNoCaption, DocHdgBuffer.FormatDefault,
                  "Job No.", DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
            end;
            // stop psa001.tmi

            MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
              DocHeaderBuffer.GetVendorCaption, DocHdgBuffer.FormatDefault,
              "Pay-to Vendor No.", DocHdgBuffer.FormatDefault, '', '', '', '', '', '');

            if "Vendor Order No." <> '' then begin
                MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                  DocHeaderBuffer.GetYourOrderCaption, DocHdgBuffer.FormatDefault,
                  "Vendor Order No.", DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
            end;

            if "Your Reference" <> '' then begin
                MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                  FieldCaption("Your Reference"), DocHdgBuffer.FormatDefault,
                  "Your Reference", DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
            end;

            if "VAT Registration No." <> '' then begin
                MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                  FieldCaption("VAT Registration No."), DocHdgBuffer.FormatDefault,
                  "VAT Registration No.", DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
            end;

            // Retrieve Contact Person Info
            MasterDoc.GetSalesPurchPersonInfo(0, "Purchaser Code", '',
                                         // Start kfw007.dde
                                         // "Assigned UserID", SalesPurchPerson_NameLoc, SalesPurchPerson2_NameLoc,
                                         "Assigned User ID", SalesPurchPerson_NameLoc, SalesPurchPerson2_NameLoc,
                                         // Stop kfw007.dde
                                         SalesPurchPerson2_PhoneNoLoc, SalesPurchPerson2_FaxNoLoc, SalesPurchPerson2_EmailLoc);

            case CompanyInfo."Doc.Heading Style" of
                CompanyInfo."Doc.Heading Style"::ContactInfoTopRight:
                    begin
                        // start psa001.tmi
                        // Add Separator Line
                        MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                          '', DocHdgBuffer.FormatDefault, '', DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
                        // stop psa001.tmi

                        if SalesPurchPerson_NameLoc <> '' then begin
                            MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                            DocHeaderBuffer.GetPurchasePersonCaption, DocHdgBuffer.FormatDefault,
                              SalesPurchPerson_NameLoc, DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
                        end;

                        if SalesPurchPerson2_NameLoc <> '' then begin
                            MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                              DocHeaderBuffer.GetClerkCaption, DocHdgBuffer.FormatDefault,
                              SalesPurchPerson2_NameLoc, DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
                        end;

                        if SalesPurchPerson2_PhoneNoLoc <> '' then begin
                            MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                              DocHeaderBuffer.GetPhoneNoCaption, DocHdgBuffer.FormatDefault,
                              SalesPurchPerson2_PhoneNoLoc, DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
                        end;

                        if SalesPurchPerson2_FaxNoLoc <> '' then begin
                            MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                              DocHeaderBuffer.GetFaxNoCaption, DocHdgBuffer.FormatDefault,
                              SalesPurchPerson2_FaxNoLoc, DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
                        end;

                        if SalesPurchPerson2_EmailLoc <> '' then begin
                            MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                              DocHeaderBuffer.GetEmailCaption, DocHdgBuffer.FormatDefault,
                              SalesPurchPerson2_EmailLoc, DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
                        end;

                        if DocHeaderBuffer."Company Home Page" <> '' then begin
                            MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                              DocHeaderBuffer.GetHomePageCaption, DocHdgBuffer.FormatDefault,
                              DocHeaderBuffer."Company Home Page", DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
                        end;
                    end;


                CompanyInfo."Doc.Heading Style"::ContactInfoLine5:
                    begin
                        // Contact Info Line (5 Columns)
                        if DocHeaderBuffer."Company Home Page" <> '' then begin
                            MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                              DocHeaderBuffer.GetHomePageCaption, DocHdgBuffer.FormatDefault,
                              DocHeaderBuffer."Company Home Page", DocHdgBuffer.FormatDefault, '', '', '', '', '', '');
                        end;

                        // 5 Columns Heading/Line
                        MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingLine5,
                          DocHeaderBuffer.GetPurchasePersonCaption, DocHdgBuffer.FormatBoldWhiteSmoke,
                          DocHeaderBuffer.GetClerkCaption, DocHdgBuffer.FormatBoldWhiteSmoke,
                          DocHeaderBuffer.GetPhoneNoCaption, DocHdgBuffer.FormatBoldWhiteSmoke,
                          DocHeaderBuffer.GetFaxNoCaption, DocHdgBuffer.FormatBoldWhiteSmoke,
                          DocHeaderBuffer.GetEmailCaption, DocHdgBuffer.FormatBoldWhiteSmoke);

                        MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingLine5,
                          SalesPurchPerson_NameLoc, '',
                          SalesPurchPerson2_NameLoc, '',
                          SalesPurchPerson2_PhoneNoLoc, '',
                          SalesPurchPerson2_FaxNoLoc, '',
                          SalesPurchPerson2_EmailLoc, '');
                    end;
            end; // CASE HeadingStyle

            // Insert Blanket Order No.
            if CheckBlanketOrderNo(DocHeader."No.") <> '' then begin
                // start psa001.tmi
                MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                  '', DocHdgBuffer.FormatDefault,
                  '', DocHdgBuffer.FormatDefault, '', '', '', '', '', ''); // Empty line for space
                                                                           // stop psa001.tmi

                MasterDoc.AddDocHeading(DocHeaderBuffer, DocHdgBuffer."Heading Type"::HeadingRight,
                  DocHeaderBuffer.GetDocHeaderBlanketOrderNoCaption, DocHdgBuffer.FormatDefault,
                  CheckBlanketOrderNo(DocHeader."No."), DocHdgBuffer.FormatDefault, '', '', '', '', '', ''); // Shipment No.
            end;
        end;
    end;

    local procedure SetPrintCount()
    var
        DocHeaderLoc: Record "Purchase Header";
    begin
        if MasterDoc.GetPrintStatus then begin
            // start kfw011.tmi
            //DocumentCountPrinted.RUN(DocHeader);
            DocHeaderLoc.CopyFilters(DocHeader);
            if DocHeaderLoc.FindSet then begin
                repeat
                    DocumentCountPrinted.Run(DocHeaderLoc);
                until DocHeaderLoc.Next = 0;
            end;
            // stop kfw011.tmi
        end;
    end;

    local procedure PrintMasterReport()
    var
        ToDo: Record "To-do";
        outFileLoc: Text[250];
        clientTempPathLoc: Text[250];
        FileCreatedLoc: Boolean;
        ReportFormatLoc: ReportFormat;
    begin
        outFileLoc := OutputFileName;
        // start kfw010.tmi
        FileCreatedLoc := false;
        // stop kfw010.tmi
        case OutputMode of
            OutputMode::Default, OutputMode::Preview:
                begin
                    // start zpe005.gte
                    isHandled := false;
                    OnBeforePrintECM(DocHeaderBuffer, DocLineBuffer, isHandled, DocHeader,
                                     OutputMode, OutputFileName, OutputFilePath, SelectedPrinterName, ReportID);
                    if not isHandled then begin
                        // stop zpe005.gte
                        MasterDoc.Execute('');
                        // start zpe005.gte
                    end;
                    // stop zpe005.gte
                end;
            OutputMode::DefaultPrinter:
                begin
                    // start zpe005.gte
                    isHandled := false;
                    OnBeforePrintECM(DocHeaderBuffer, DocLineBuffer, isHandled, DocHeader,
                                     OutputMode, OutputFileName, OutputFilePath, SelectedPrinterName, ReportID);
                    if not isHandled then begin
                        // stop zpe005.gte
                        MasterDoc.Print('', MasterDoc.GetPrinterDevice(ReportID));
                        // start zpe005.gte
                    end;
                    // stop zpe005.gte
                end;
            OutputMode::PrinterSelection:
                begin
                    // start zpe005.gte
                    isHandled := false;
                    OnBeforePrintECM(DocHeaderBuffer, DocLineBuffer, isHandled, DocHeader,
                                     OutputMode, OutputFileName, OutputFilePath, SelectedPrinterName, ReportID);
                    if not isHandled then begin
                        // stop zpe005.gte
                        MasterDoc.Print('', SelectedPrinterName);
                        // start zpe005.gte
                    end;
                    // stop zpe005.gte
                end;
            OutputMode::PDF:
                begin
                    // start zpe005.gte
                    isHandled := false;
                    OnBeforePrintECM(DocHeaderBuffer, DocLineBuffer, isHandled, DocHeader,
                                     OutputMode, OutputFileName, OutputFilePath, SelectedPrinterName, ReportID);
                    if not isHandled then begin
                        // stop zpe005.gte
                        // start kfw010.tmi
                        //IF MasterDoc.SAVEASPDF(OutputFilePath) THEN BEGIN
                        //  IF DocumentDispSingleInstance.GetRequestPage THEN BEGIN
                        //    clientTempPathLoc := fileMgtLoc.ClientTempFileName('');
                        //    IF outFileLoc = '' THEN
                        //      outFileLoc := MasterDoc.GetOutFileName('pdf');
                        //    IF DOWNLOAD(OutputFilePath,'Download file',clientTempPathLoc,'PDF file(*.pdf)|*.pdf',outFileLoc) THEN
                        //      fileMgtLoc.DeleteServerFile(OutputFilePath);
                        //  END;
                        //END ELSE BEGIN
                        //  // start kfw004.tmi
                        //  //IF CONFIRM(C_KFW_CreateOutFileFailed,TRUE,OutputFilePath) THEN;
                        //  ERROR(DocHeaderBuffer.GetCreateOutFileFailedMsg,OutputFilePath,GETLASTERRORTEXT);
                        //  // stop kfw004.tmi
                        //END;
                        ReportFormatLoc := REPORTFORMAT::Pdf;
                        FileCreatedLoc := MasterDoc.SaveAsPdf(OutputFilePath);
                        // stop kfw010.tmi
                        // start zpe005.gte
                    end;
                    // stop zpe005.gte
                end;
            OutputMode::Word:
                begin
                    // start kfw010.tmi
                    //IF MasterDoc.SAVEASWORD(OutputFilePath) THEN BEGIN
                    //  IF DocumentDispSingleInstance.GetRequestPage THEN BEGIN
                    //    clientTempPathLoc := fileMgtLoc.ClientTempFileName('');
                    //    IF outFileLoc = '' THEN
                    //      outFileLoc := MasterDoc.GetOutFileName('doc');
                    //    IF DOWNLOAD(OutputFilePath,'Download file',clientTempPathLoc,'WORD file(*.doc)|*.doc',outFileLoc) THEN
                    //      fileMgtLoc.DeleteServerFile(OutputFilePath);
                    //  END;
                    //END ELSE BEGIN
                    //  // start kfw004.tmi
                    //  //IF CONFIRM(C_KFW_CreateOutFileFailed,TRUE,outFileLoc) THEN;
                    //  ERROR(DocHeaderBuffer.GetCreateOutFileFailedMsg,OutputFilePath,GETLASTERRORTEXT);
                    //  // stop kfw004.tmi
                    //END;
                    ReportFormatLoc := REPORTFORMAT::Word;
                    FileCreatedLoc := MasterDoc.SaveAsWord(OutputFilePath);
                    // stop kfw010.tmi
                end;
            OutputMode::Excel:
                begin
                    // start kfw010.tmi
                    //IF MasterDoc.SAVEASEXCEL(OutputFilePath) THEN BEGIN
                    //  IF DocumentDispSingleInstance.GetRequestPage THEN BEGIN
                    //    clientTempPathLoc := fileMgtLoc.ClientTempFileName('');
                    //    IF outFileLoc = '' THEN
                    //      outFileLoc := MasterDoc.GetOutFileName('xls');
                    //    IF DOWNLOAD(OutputFilePath,'Download file',clientTempPathLoc,'Excel file(*.xls)|*.xls',outFileLoc) THEN
                    //      fileMgtLoc.DeleteServerFile(OutputFilePath);
                    //  END;
                    //END ELSE BEGIN
                    //  // start kfw004.tmi
                    //  //IF CONFIRM(C_KFW_CreateOutFileFailed,TRUE,outFileLoc) THEN;
                    //  ERROR(DocHeaderBuffer.GetCreateOutFileFailedMsg,OutputFilePath,GETLASTERRORTEXT);
                    //  // stop kfw004.tmi
                    //END;
                    ReportFormatLoc := REPORTFORMAT::Excel;
                    FileCreatedLoc := MasterDoc.SaveAsExcel(OutputFilePath);
                    // stop kfw010.tmi
                end;
            OutputMode::XML:
                begin
                    // start kfw010.tmi
                    //// start kfw004.tmi
                    ////IF MasterDoc.SAVEASXML(outFileLoc) THEN BEGIN
                    //IF MasterDoc.SAVEASXML(OutputFilePath) THEN BEGIN
                    //// stop kfw004.tmi
                    //  IF DocumentDispSingleInstance.GetRequestPage THEN BEGIN
                    //    clientTempPathLoc := fileMgtLoc.ClientTempFileName('');
                    //    IF outFileLoc = '' THEN
                    //      outFileLoc := MasterDoc.GetOutFileName('xml');
                    //    IF DOWNLOAD(OutputFilePath,'Download file',clientTempPathLoc,'XML file(*.xml)|*.xml',outFileLoc) THEN
                    //      fileMgtLoc.DeleteServerFile(OutputFilePath);
                    //  END;
                    //END ELSE BEGIN
                    //  // start kfw004.tmi
                    //  //IF CONFIRM(C_KFW_CreateOutFileFailed,TRUE,outFileLoc) THEN;
                    //  ERROR(DocHeaderBuffer.GetCreateOutFileFailedMsg,OutputFilePath,GETLASTERRORTEXT);
                    //  // stop kfw004.tmi
                    //END;
                    ReportFormatLoc := REPORTFORMAT::Xml;
                    FileCreatedLoc := MasterDoc.SaveAsXml(OutputFilePath);
                    // stop kfw010.tmi
                end;
            OutputMode::HTML:
                begin
                    // start kfw010.tmi
                    //IF MasterDoc.SAVEASHTML(OutputFilePath) THEN BEGIN
                    //  IF DocumentDispSingleInstance.GetRequestPage THEN BEGIN
                    //    clientTempPathLoc := fileMgtLoc.ClientTempFileName('html');
                    //    IF outFileLoc = '' THEN
                    //      outFileLoc := MasterDoc.GetOutFileName('htm');
                    //    IF DOWNLOAD(OutputFilePath,'Download file',clientTempPathLoc,'HTML file(*.htm)|*.htm',outFileLoc) THEN
                    //      fileMgtLoc.DeleteServerFile(OutputFilePath);
                    //  END;
                    //END ELSE BEGIN
                    //  // start kfw004.tmi
                    //  //IF CONFIRM(C_KFW_CreateOutFileFailed,TRUE,OutputFilePath) THEN;
                    //  ERROR(DocHeaderBuffer.GetCreateOutFileFailedMsg,OutputFilePath,GETLASTERRORTEXT);
                    //  // stop kfw004.tmi
                    //END;
                    ReportFormatLoc := REPORTFORMAT::Html;
                    FileCreatedLoc := MasterDoc.SaveAsHtml(OutputFilePath);
                    // stop kfw010.tmi
                end;
        end;

        // start kfw010.tmi
        case OutputMode of
            OutputMode::PDF,
            OutputMode::Word,
            OutputMode::Excel,
            OutputMode::XML,
            OutputMode::HTML:
                begin
                    if FileCreatedLoc then begin
                        if DocumentDispSingleInstance.GetRequestPage then begin
                            MasterDoc.ProcessOutputFile(OutputFilePath, ReportFormatLoc);
                        end;
                    end else begin
                        Error(DocHeaderBuffer.GetCreateOutFileFailedMsg, OutputFilePath, GetLastErrorText);
                    end;
                end;
        end;
        // stop kfw010.tmi

        SetPrintCount;

        CurrReport.Quit;
    end;

    local procedure GetUnitOfMeasureDescr(UOMCode: Code[10]): Text[50]
    var
        UnitOfMeasure: Record "Unit of Measure";
        UnitofMeasureTranslation: Record "Unit of Measure Translation";
    begin
        // START ZPE010.rhe
        if (DocHeaderBuffer."Language Code" <> '') then
            if UnitofMeasureTranslation.Get(UOMCode, DocHeaderBuffer."Language Code") then
                exit(UnitofMeasureTranslation.Description);
        // STOP ZPE010.rhe
        if not UnitOfMeasure.Get(UOMCode) then
            exit(UOMCode);
        exit(UnitOfMeasure.Description);
    end;

    local procedure DocCaption(): Text[250]
    begin
        if PrintOrderCancelation then
            exit(C_KFW_DocCaption2);
        exit(C_KFW_DocCaption);
    end;

    local procedure CheckBlanketOrderNo(DocHeaderNoPar: Code[20]): Text[50]
    var
        PurchaseLineLoc: Record "Purchase Line";
        xRecBlanketOrderNoLoc: Text;
    begin
        // Check if Purch. Order Lines from the same Blanket Purch. Order
        Clear(xRecBlanketOrderNoLoc);

        PurchaseLineLoc.Reset;
        PurchaseLineLoc.SetRange("Document No.", DocHeaderNoPar);
        PurchaseLineLoc.SetFilter("Blanket Order No.", '<>%1', '');
        if PurchaseLineLoc.FindSet then begin
            repeat
                if (xRecBlanketOrderNoLoc <> '') and (xRecBlanketOrderNoLoc <> PurchaseLineLoc."Blanket Order No.") then begin
                    exit('');
                end;
                xRecBlanketOrderNoLoc := PurchaseLineLoc."Blanket Order No.";
            until PurchaseLineLoc.Next = 0;
        end;

        exit(xRecBlanketOrderNoLoc);
    end;

    local procedure _Publisher_()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAddDocumentLine(var DocumentHeaderBuffer: Record "Document Header Buffer" temporary; var DocumentLineBuffer: Record "Document Line Buffer" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record "Document Header Buffer" temporary; var DocumentLineBuffer: Record "Document Line Buffer" temporary)
    begin
    end;

    [IntegrationEvent(TRUE, false)]
    local procedure OnBeforeCreateDocumentHeader(var DocumentHeaderBuffer: Record "Document Header Buffer" temporary; var DocumentLineBuffer: Record "Document Line Buffer" temporary; var Handled: Boolean; var DocumentHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(TRUE, false)]
    local procedure OnBeforeCreateDocumentHeading(var DocumentHeaderBuffer: Record "Document Header Buffer" temporary; var DocumentLineBuffer: Record "Document Line Buffer" temporary; var Handled: Boolean; var DocumentHeader: Record "Purchase Header"; var DocumentHeadingBuffer: Record "Document Heading Buffer")
    begin
    end;

    [IntegrationEvent(TRUE, false)]
    local procedure OnBeforePrintECM(var DocumentHeaderBuffer: Record "Document Header Buffer" temporary; var DocumentLineBuffer: Record "Document Line Buffer" temporary; var Handled: Boolean; var DocumentHeader: Record "Purchase Header"; var OutputMode: Option Default,Preview,DefaultPrinter,PrinterSelection,PDF,Word,Excel,XML,HTML; var OutputFileName: Text; var OutputFilePath: Text; var SelectedPrinterName: Text; var ReportID: Integer)
    begin
    end;
}

