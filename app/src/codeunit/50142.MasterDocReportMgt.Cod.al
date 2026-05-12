// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-18  AnMa    200179237   Extension Print "Blanked Order No." -> new function GetBlankedOrderNoCaption()
//                     200179919   Rename "VAT Registration No." -> new function GetVATRegistrationNoCaption() 
// 2026-05-07  AnMa    200182120   Print KTR and Teil-Akt. -> new functions  

codeunit 50142 HISMasterDocReportMgt
{
    // General Report Functions/Utilities
    var
        CompanyInfo: Record "Company Information";
        KVSKBADocumentLineFormat: Record KVSKBADocumentLineFormat;
        AutoFormat: Codeunit "Auto Format";
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;
        BlockNo: Integer;

        HISAdvPaymentServicesCaptionLbl: Label 'Provided Services', Comment = 'Abgearbeitete Leistung:';
        HISAdvanceAmountCaptionLbl: Label 'Advance Amount', Comment = 'Anzahlungs-betrag';
        HISAdvPaymentDateCaptionLbl: Label 'Payment', Comment = 'Bezahlt am';
        HISAdvPaymentDocumentNoCaptionLbl: Label 'Doc. No.', Comment = 'Belegnr.';
        HISAdvPaymentGrossAmountCaptionLbl: Label 'Gross Amount', Comment = 'Betrag brutto';
        HISAdvPaymentNetAmountCaptionLbl: Label 'Net Amount', Comment = 'Betrag netto';
        HISAdvPaymentPostingDateCaptionLbl: Label 'Date', Comment = 'Datum';
        HISAdvPaymentsCaptionLbl: Label 'Advance Payments', Comment = 'Anzahlungen';
        HISAdvPaymentVATAmountCaptionLbl: Label 'VAT Amount', Comment = 'MwSt. Betrag';
        HISContactPersonCaptionLbl: Label 'Contact Person', Comment = 'Ansprechpartner', MaxLength = 50;
        HISCreditMemoCaptionLbl: Label 'Credit Memo', Comment = 'Gutschrift', MaxLength = 50;
        HISCustomer2CaptionLbl: Label 'Customer No.', Comment = 'Debitorennr.', MaxLength = 50;
        HISDocDateCaptionLbl: Label 'Document Date', Comment = 'Belegdatum';
        HISGuaranteeStatementNoCaptionLbl: Label 'Guarantee Statement No.', Comment = 'Bürgschafts- Referenz-Nr. (bitte auf Bürgschaft angeben)';
        HISInternalShipmentCaptionLbl: Label 'Internal SHIPMENT', Comment = 'Interner LIEFERSCHEIN';
        HISItemNoCaptionLbl: Label 'Item No.', Comment = 'Artikelnr.';
        // Start HIS Ticket#200179237
        HISBlankedOrderNoLbl: Label 'Blanked Order No.', Comment = 'Rahmenbestellnr.';
        HISOrderNoLbl: Label 'Order No.', Comment = 'Bestellnr.';
        // Start HIS Ticket#200179237
        HISVATRegistrationNoLbl: Label 'Your VAT Reg. No.', Comment = 'Ihre USt-IdNr.';  // Start HIS Ticket#200179919
        HISJobNoCaptionLbl: Label 'Job No.', Comment = 'Projektnr.';
        HISDiscountCaptionLbl: Label 'Discount', Comment = 'Rabatt';
        HISOrderAddressCaptionLbl: Label 'Order Address', Comment = 'Bestelladresse';
        HISPackingNoteCaptionLbl: Label 'PACKING NOTE', Comment = 'PACKSCHEIN';
        HISPercentageCaptionLbl: Label 'Percent.', Comment = 'Prozent-satz';
        HISQuantityDeliveredCaptionLbl: Label 'Qty. delivered', Comment = 'Liefermenge';
        HISShipmentEfficiencyDateCaptionLbl: Label 'Shipment/ Efficiency Date', Comment = 'Liefer-/Leist.-datum';
        HISTotalCostInCurrencyCaptionLbl: Label 'Amount in %1', Comment = 'Betrag in %1';
        HISTotalInCurrencyCaptionLbl: Label 'Total %1 excl. VAT', Comment = 'Total %1 ohne MwSt.';
        HISUnitCostInCurrencyCaptionLbl: Label 'Unit Cost in %1', Comment = 'Preis in %1';
        HISVendorItemNoCaptionLbl: Label 'Vendor Item No.', Comment = 'Kred. Artikelnr.';
        HISMaxOfSupportedTextBlocksErr: Label 'The maximum of %1 supported text blocks (%2) is reached.';
        //PalletAssignmentCaptionLbl: Label 'Pallet Assignment', Comment = 'Palletenzuordnung', MaxLength = 50;

        ReportIDTxt: Label 'Report %1', MaxLength = 20, Locked = true;

        TextBlockArray: array[200] of Text;


    #region Generic Utilities
    ///////////////////////////////////////////////////////////////////////////////////////////////
    // Generic Utilities
    ///////////////////////////////////////////////////////////////////////////////////////////////

    procedure Append2TextBuffer(var TextBufferVar: Text; Text2AddPar: Text)
    begin
        // Append additional comma separated text to TextBuffer
        if TextBufferVar <> '' then
            TextBufferVar := TextBufferVar + ', ';
        TextBufferVar := TextBufferVar + Text2AddPar;
    end;

    procedure GetCRLF() CRLF: Text
    begin
        CRLF[1] := 13;
        CRLF[2] := 10;
        exit(CRLF);
    end;

    procedure FormatBold(TextToFormat: Text): Text
    begin
        exit('<b>' + TextToFormat + '</b>');
    end;

    procedure FormatBoldRed(TextToFormat: Text): Text
    begin
        exit('<b><font color="#FF0000">' + TextToFormat + '</font></b>');
    end;

    procedure FormatAmount(Amount: Decimal; CurrencyCode: Code[10]): Text
    begin
        exit(Format(Amount, 0, AutoFormat.ResolveAutoFormat("Auto Format"::AmountFormat, CurrencyCode)));
    end;

    procedure FormatAmountWithCurrency(Amount: Decimal; CurrencyCode: Code[10]) FormattedAmount: Text
    begin
        FormattedAmount := Format(Amount, 0, AutoFormat.ResolveAutoFormat("Auto Format"::AmountFormat, CurrencyCode));
        if CurrencyCode <> '' then
            FormattedAmount += ' ' + CurrencyCode;
        exit(FormattedAmount);
    end;

    internal procedure CheckCompanyLocation(var CompanyInformation: Record "Company Information"; var HISCompanyLocation: Record "HISCompany Location"; LanguageCode: Code[10]): Boolean;
    var
        HISLocationDocumentText: Record "HISLocation Document Text";
        UserSetupLoc: Record "User Setup";
    begin
        // Retrieve HISCompanyLocation and HISLocationDocumentText. Save values to CompanyInformation/HISCompanyLocation
        UserSetupLoc.Get(UserId);
        if HISCompanyLocation.Get(UserSetupLoc."HISCompany Location Code") then begin
            CompanyInformation.Name := HISCompanyLocation.Name;
            CompanyInformation."Name 2" := HISCompanyLocation."Name 2";
            CompanyInformation.Address := HISCompanyLocation.Address;
            CompanyInformation."Address 2" := HISCompanyLocation."Address 2";
            CompanyInformation.City := HISCompanyLocation.City;
            CompanyInformation."Post Code" := HISCompanyLocation."Post Code";
            CompanyInformation."Phone No." := HISCompanyLocation."Phone No.";
            CompanyInformation."Fax No." := HISCompanyLocation."Fax No.";
            CompanyInformation."Country/Region Code" := HISCompanyLocation."Country/Region Code";
            CompanyInformation."E-Mail" := HISCompanyLocation."E-Mail";
#pragma warning disable AL0432 // TODO Remove with BC 2x
            CompanyInformation."Home Page" := CopyStr(HISCompanyLocation."Home Page", 1, MaxStrLen(CompanyInformation."Home Page"));
#pragma warning restore AL0432
            CompanyInformation.KVSKBALetterShortAddress := CopyStr(HISCompanyLocation."Letter Short Address", 1, 80);
            HISCompanyLocation.CalcFields("Footer Logo");

            if LanguageCode = '' then
                exit(true);

            HISLocationDocumentText.SetRange("Company Location Code", HISCompanyLocation.Code);
            HISLocationDocumentText.SetRange("Language Code", LanguageCode);
            if HISLocationDocumentText.FindFirst() then begin
                HISCompanyLocation."Footer Text Left 1" := HISLocationDocumentText."Footer Text Left 1";
                HISCompanyLocation."Footer Text Left 2" := HISLocationDocumentText."Footer Text Left 2";
                HISCompanyLocation."Footer Text Left 3" := HISLocationDocumentText."Footer Text Left 3";
                HISCompanyLocation."Footer Text Left 4" := HISLocationDocumentText."Footer Text Left 4";
                HISCompanyLocation."Footer Text Left 5" := HISLocationDocumentText."Footer Text Left 5";
                HISCompanyLocation."Footer Text Left 6" := HISLocationDocumentText."Footer Text Left 6";
                HISCompanyLocation."Footer Text Left 7" := HISLocationDocumentText."Footer Text Left 7";
                HISCompanyLocation."Footer Text Left 8" := HISLocationDocumentText."Footer Text Left 8";
                HISCompanyLocation."Footer Text Left 9" := HISLocationDocumentText."Footer Text Left 9";
                HISCompanyLocation."Footer Text Right 1" := HISLocationDocumentText."Footer Text Right 1";
                HISCompanyLocation."Footer Text Right 2" := HISLocationDocumentText."Footer Text Right 2";
                HISCompanyLocation."Footer Text Right 3" := HISLocationDocumentText."Footer Text Right 3";
                HISCompanyLocation."Footer Text Right 4" := HISLocationDocumentText."Footer Text Right 4";
                HISCompanyLocation."Footer Text Right 5" := HISLocationDocumentText."Footer Text Right 5";
                HISCompanyLocation."Footer Text Right 6" := HISLocationDocumentText."Footer Text Right 6";
                HISCompanyLocation."Footer Text Right 7" := HISLocationDocumentText."Footer Text Right 7";
                HISCompanyLocation."Footer Text Right 8" := HISLocationDocumentText."Footer Text Right 8";
                HISCompanyLocation."Footer Text Right 9" := HISLocationDocumentText."Footer Text Right 9";
            end;
            exit(true);
        end else
            Clear(HISCompanyLocation);

        exit(false);
    end;

    procedure ShowJobIndividualInformation(CompanyInformation: Record "Company Information"): Boolean
    begin
        case CompanyInformation.HISMasterDocLayoutVariant of
            CompanyInformation.HISMasterDocLayoutVariant::KommunikationNetze,
            CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme,
            CompanyInformation.HISMasterDocLayoutVariant::BauPlan:
                exit(true);
        end;
        exit(false);
    end;

    procedure AddIndividualInformation(var MasterDoc: Codeunit KVSKBAMasterDoc; var TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; JobNo: Code[20]) LineAdded: Boolean
    var
        Job: Record Job;
        TempDocHdgBuffer: Record KVSKBADocumentHeadingBuffer temporary;
    begin
        // Add individual job fields to heading
        LineAdded := false;

        if JobNo <> '' then
            if Job.Get(JobNo) then begin
                if Job."HISIndividual Field Caption 1" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 1", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 1", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 2" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 2", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 2", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 3" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 3", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 3", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 4" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 4", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 4", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 5" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 5", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 5", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 6" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 6", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 6", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
            end;
        exit;
    end;

    procedure GetReportIDAsText(TempDocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary): Text
    begin
        // Format ReportID for the new "great" KBA function
        exit(StrSubstNo(ReportIDTxt, TempDocumentHeaderBuffer."Report ID"));
    end;

    #endregion Generic Utilities

    #region ExtTextBlock Handling
    ///////////////////////////////////////////////////////////////////////////////////////////////
    // ExtTextBlock Handling
    ///////////////////////////////////////////////////////////////////////////////////////////////

    procedure FindExtTextBlocks(DocHeaderBuffer: Record KVSKBADocumentHeaderBuffer; ExtTextNoPar: Code[20]) NoOfBlocks: Integer
    var
        ExtTextHdrLoc: Record "Extended Text Header";
        ExtTextLineLoc:
                Record "Extended Text Line";
    begin
        // Search and save ext. ext lines
        BlockNo := 0;
        NoOfBlocks := 0;
        Clear(TextBlockArray);

        if DocHeaderBuffer."Report ID" = 0 then
            exit(0);
        if ExtTextNoPar = '' then
            exit(0);

        ExtTextHdrLoc.Reset();
        ExtTextHdrLoc.SetRange("Table Name", ExtTextHdrLoc."Table Name"::"Standard Text");
        ExtTextHdrLoc.SetRange("No.", ExtTextNoPar);
        ExtTextHdrLoc.SetCurrentKey("Table Name", "No.", "Language Code", "All Language Codes", "Starting Date", "Ending Date");
        ExtTextHdrLoc.SetRange("Starting Date", 0D, DocHeaderBuffer."Doc Date");
        ExtTextHdrLoc.SetFilter("Ending Date", '%1..|%2', DocHeaderBuffer."Doc Date", 0D);
        if DocHeaderBuffer."Language Code" = '' then begin
            ExtTextHdrLoc.SetRange("Language Code", '');
            if not ExtTextHdrLoc.FindLast() then
                exit(0);
        end else begin
            ExtTextHdrLoc.SetRange("Language Code", DocHeaderBuffer."Language Code");
            if not ExtTextHdrLoc.FindLast() then begin
                ExtTextHdrLoc.SetRange("All Language Codes", true);
                ExtTextHdrLoc.SetRange("Language Code", '');
                if not ExtTextHdrLoc.FindLast() then
                    exit(0);
            end;
        end;

        BlockNo := 1;

        repeat
            ExtTextLineLoc.Reset();
            ExtTextLineLoc.SetRange("Table Name", ExtTextHdrLoc."Table Name");
            ExtTextLineLoc.SetRange("No.", ExtTextHdrLoc."No.");
            ExtTextLineLoc.SetRange("Text No.", ExtTextHdrLoc."Text No.");
            ExtTextLineLoc.SetRange("Language Code", ExtTextHdrLoc."Language Code");

            if not ExtTextLineLoc.FindSet(false) then
                exit;
            repeat
                // While we have a Space-Separator, we append the text otherwise we start a new block
                if ExtTextLineLoc.KVSKBAFormattedText.HasValue then
                    if TextBlockArray[BlockNo] = '' then begin
                        TextBlockArray[BlockNo] := ExtTextLineLoc.KVSKBAGetBlobText();
                        BlockNo := BlockNo + 1;
                    end else begin
                        BlockNo := BlockNo + 1;
                        TextBlockArray[BlockNo] := ExtTextLineLoc.KVSKBAGetBlobText();
                        BlockNo := BlockNo + 1;
                    end;

                if TextBlockArray[BlockNo] = '' then
                    TextBlockArray[BlockNo] := ExtTextLineLoc.Text
                else
                    TextBlockArray[BlockNo] := TextBlockArray[BlockNo] + ' ' + ExtTextLineLoc.Text;

                if ExtTextLineLoc.KVSKBASeparator <> ExtTextLineLoc.KVSKBASeparator::Space then
                    BlockNo := BlockNo + 1;
            until (ExtTextLineLoc.Next() = 0) or (BlockNo > ArrayLen(TextBlockArray));
        until (ExtTextLineLoc.Next() = 0) or (BlockNo > ArrayLen(TextBlockArray));

        if (BlockNo <= ArrayLen(TextBlockArray)) and (ExtTextLineLoc.KVSKBASeparator = ExtTextLineLoc.KVSKBASeparator::Space) then
            BlockNo := BlockNo + 1;
        if BlockNo > ArrayLen(TextBlockArray) then
            Message(HISMaxOfSupportedTextBlocksErr, ArrayLen(TextBlockArray), ExtTextNoPar);
        NoOfBlocks := BlockNo - 1;
    end;

    procedure GetExtTextBlockLine(BlockNoPar: Integer) TextBlockRet: Text
    begin
        TextBlockRet := '';
        if (BlockNoPar > 0) and (BlockNoPar <= ArrayLen(TextBlockArray)) then
            TextBlockRet := TextBlockArray[BlockNoPar];
        exit;
    end;

    procedure AddEfficiencyDateText(var MasterDoc: Codeunit KVSKBAMasterDoc; TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; LanguageCode: Code[10]; EfficiencyPeriod: Text) EfficiencyDateText: Text[100]
    var
        TempDocHdgBuffer: Record KVSKBADocumentHeadingBuffer temporary;
    begin
        // Spacer
        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            ' ', TempDocHdgBuffer.FormatDefault(), '', TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');

        // Use Col3 to trigger single line Output in Layout
        MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
            '', TempDocHdgBuffer.FormatDefault(), '', '',
            GetEfficiencyDateText(LanguageCode, EfficiencyPeriod), '',
            '', '', '', '')
    end;

    procedure GetEfficiencyDateText(LanguageCode: Code[10]; EfficiencyPeriod: Text) EfficiencyDateText: Text[100]
    var
        KVSKBADocumentTextTranslation: Record KVSKBADocumentTextTranslation;
    begin
        EfficiencyDateText := '';
        KVSKBADocumentTextTranslation.GetLanguage(LanguageCode);

        if EfficiencyPeriod = '' then begin
            KVSKBADocumentTextTranslation.TestField(KVSPSANeutralEfficiencDateText);
            EfficiencyDateText := CopyStr(KVSKBADocumentTextTranslation.KVSPSANeutralEfficiencDateText, 1, MaxStrLen(EfficiencyDateText));
        end else begin
            KVSKBADocumentTextTranslation.TestField(KVSPSAEfficiencyDateText);
            EfficiencyDateText := CopyStr(StrSubstNo(KVSKBADocumentTextTranslation.KVSPSAEfficiencyDateText, EfficiencyPeriod), 1, MaxStrLen(EfficiencyDateText));
        end;
    end;

    procedure GetSalesLinePositionNo(SalesLine: Record "Sales Line") PositionNo: Text
    var
        SalesLineLoc: Record "Sales Line";
    begin
        PositionNo := '';
        if SalesLine.Type in [SalesLine.Type::KVSKBAEndSubtotalBundle] then begin
            SalesLineLoc.SetRange("Document Type", SalesLine."Document Type");
            SalesLineLoc.SetRange("Document No.", SalesLine."Document No.");
            SalesLineLoc.SetFilter("Line No.", '<%1', SalesLine."Line No.");
            SalesLineLoc.SetRange(KVSKBAIndentation, SalesLine.KVSKBAIndentation);
            SalesLineLoc.SetFilter(Type, '%1|%2', SalesLine.Type::KVSKBABundle, SalesLine.Type::KVSKBASubtotal);
            if SalesLineLoc.FindLast() then
                PositionNo := SalesLineLoc.KVSKBAPositionNo;
        end;

        exit;
    end;

    procedure AddPurchDocHeadingText(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var CompanyInformation: Record "Company Information"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        i: Integer;
        NoOfBlocks: Integer;
    begin
        // Add Purchase Heading Informations by extended Text block to HIS heading
        CompanyInformation.Get();
        if CompanyInformation.HISPurchOrderHeaderExtTextCode <> '' then begin
            NoOfBlocks := FindExtTextBlocks(DocumentHeaderBuffer, CompanyInformation.HISPurchOrderHeaderExtTextCode);
            i := 1;
            while (i <= NoOfBlocks) do begin
                AddDocHeadingLineExtended(MasterDoc, DocumentHeaderBuffer, GetExtTextBlockLine(i));
                i += 1;
            end;
        end;
    end;

    procedure AddDocHeadingLineExtended(var MasterDoc: Codeunit KVSKBAMasterDoc; TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer; HeaderText: Text)
    var
        TempDocHdgBuffer: Record KVSKBADocumentHeadingBuffer temporary;
    begin
        // Add Heading Line
        MasterDoc.AddDocHeading(TempKVSKBADocumentHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingLine1,
              CopyStr(HeaderText, 1, 100), TempDocHdgBuffer.FormatNormal(),
              CopyStr(HeaderText, 101, 100), '',
              CopyStr(HeaderText, 201, 100), '',
              CopyStr(HeaderText, 301, 100), '',
              CopyStr(HeaderText, 401, 100), 'HISHeadingText');
    end;

    #endregion ExtTextBlock Handling

    #region CustomTable Handling
    ///////////////////////////////////////////////////////////////////////////////////////////////
    // CustomTable Handling
    ///////////////////////////////////////////////////////////////////////////////////////////////

    // AddAdditionalPalletAssignmentInfo Functions

    procedure AddAdditionalPalletAssignmentInfo(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var MasterDoc: Codeunit KVSKBAMasterDoc; ShipmentPalletLineDocType: Enum HISShipmPalletLineDocType; Posted: Boolean; DocumentNo: Code[20])
    var
        JobShipmentPalletLine: Record "HISJob Shipment Pallet Line";
        PostJobShipmentPalletLine: Record HISPostJobShipmentPalletLine;
    begin
        // Add additional shipment details to DocFooter

        if (HISMasterDocSingleInstMgt.GetJobShipmentPrintingType() = HISJobShipmentPrintingType::PrintPackingNote) then begin
            // Add EmptyLines
            AddAdditionalPalletAssignmentHeaderLine(DocumentHeaderBuffer, MasterDoc);
            AddAdditionalPalletAssignmentLine(MasterDoc, DocumentHeaderBuffer, KVSKBADocumentLineType::NullPosition, '', '', '', '', '', '');
            AddAdditionalPalletAssignmentLine(MasterDoc, DocumentHeaderBuffer, KVSKBADocumentLineType::NullPosition, '', '', '', '', '', '');
            AddAdditionalPalletAssignmentLine(MasterDoc, DocumentHeaderBuffer, KVSKBADocumentLineType::NullPosition, '', '', '', '', '', '');
        end else
            if Posted then begin
                PostJobShipmentPalletLine.Reset();
                PostJobShipmentPalletLine.SetRange("Document Type", ShipmentPalletLineDocType);
                PostJobShipmentPalletLine.SetRange("Document No.", DocumentNo);
                if PostJobShipmentPalletLine.FindSet(false) then begin
                    AddAdditionalPalletAssignmentHeaderLine(DocumentHeaderBuffer, MasterDoc);
                    repeat
                        // AddPalletLine
                        AddAdditionalPalletAssignmentLine(MasterDoc, DocumentHeaderBuffer, KVSKBADocumentLineType::StandardLine,
                            PostJobShipmentPalletLine.Position,
                            Format(PostJobShipmentPalletLine.Quantity),
                            PostJobShipmentPalletLine."Unit of Measure",
                            PostJobShipmentPalletLine.Measures,
                            Format(PostJobShipmentPalletLine.Weight),
                            PostJobShipmentPalletLine.Description);
                    until PostJobShipmentPalletLine.Next() = 0;
                end;
            end else begin
                JobShipmentPalletLine.Reset();
                JobShipmentPalletLine.SetRange("Document Type", ShipmentPalletLineDocType);
                JobShipmentPalletLine.SetRange("Document No.", DocumentNo);
                if JobShipmentPalletLine.FindSet(false) then begin
                    AddAdditionalPalletAssignmentHeaderLine(DocumentHeaderBuffer, MasterDoc);
                    repeat
                        // AddPalletLine
                        AddAdditionalPalletAssignmentLine(MasterDoc, DocumentHeaderBuffer, KVSKBADocumentLineType::StandardLine,
                            JobShipmentPalletLine.Position,
                            Format(JobShipmentPalletLine.Quantity),
                            JobShipmentPalletLine."Unit of Measure",
                            JobShipmentPalletLine.Measures,
                            Format(JobShipmentPalletLine.Weight),
                            JobShipmentPalletLine.Description);
                    until JobShipmentPalletLine.Next() = 0;
                end;
            end;
    end;

    procedure AddAdditionalPalletAssignmentHeaderLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        JobShipmentPalletLine: Record "HISJob Shipment Pallet Line";
    begin
        // Add additional shipment details to DocFooter
        AddAdditionalPalletAssignmentLine(MasterDoc, DocumentHeaderBuffer, KVSKBADocumentLineType::HeaderLine,
            JobShipmentPalletLine.FieldCaption(Position),
            JobShipmentPalletLine.FieldCaption(Quantity),
            JobShipmentPalletLine.FieldCaption("Unit of Measure"),
            JobShipmentPalletLine.FieldCaption(Measures),
            JobShipmentPalletLine.FieldCaption(Weight),
            JobShipmentPalletLine.FieldCaption(Description));
    end;

    procedure AddAdditionalPalletAssignmentLine(
            var MasterDoc: Codeunit KVSKBAMasterDoc;
            TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer;
            LineType: Enum KVSKBADocumentLineType;
            Col1: Text; Col2: Text; Col3: Text; Col4: Text; Col5: Text; Col6: Text)
    var
        TempKVSKBADocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary;
        KVSKBADocumentTableType: Enum KVSKBADocumentTableType;
    begin
        // Add Footer Line
        TempKVSKBADocumentLineBuffer."Table Type" := KVSKBADocumentTableType::HISPalletAssignmentTab;
        TempKVSKBADocumentLineBuffer."Line Type" := LineType;
        TempKVSKBADocumentLineBuffer."Line No." := 10000;
        TempKVSKBADocumentLineBuffer."Detail Line No." := 0;
        TempKVSKBADocumentLineBuffer."Line Format String" := KVSKBADocumentLineFormat.GetLineFormatDefault(TempKVSKBADocumentHeaderBuffer."Report ID", LineType);
        MasterDoc.AddCustomFieldValue('HISPACol1', Col1);
        MasterDoc.AddCustomFieldValue('HISPACol2', Col2);
        MasterDoc.AddCustomFieldValue('HISPACol3', Col3);
        MasterDoc.AddCustomFieldValue('HISPACol4', Col4);
        MasterDoc.AddCustomFieldValue('HISPACol5', Col5);
        MasterDoc.AddCustomFieldValue('HISPACol6', Col6);
        MasterDoc.AddDocLine(TempKVSKBADocumentHeaderBuffer, TempKVSKBADocumentLineBuffer);
    end;

    // AddAdvPaymentPlan Functions

    procedure AddAdvPaymentPlan(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var MasterDoc: Codeunit KVSKBAMasterDoc; AdvChainEntryNo: Integer)
    var
        AdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
    begin
        // Add AdvPaymentPlan to DocFooter
        AdvancePlanningEntry.Reset();
        AdvancePlanningEntry.SetRange("Advance Chain Entry No.", AdvChainEntryNo);
        if AdvancePlanningEntry.FindSet(false) then begin
            AddAdvPaymentPlanHeaderLine(DocumentHeaderBuffer, MasterDoc);
            repeat
                // Add AdvPaymentPlanLine
                AddAddAdvPaymentPlanLine(MasterDoc, DocumentHeaderBuffer, KVSKBADocumentLineType::StandardLine,
                    Format(AdvancePlanningEntry."Planing Type"),
                    Format(AdvancePlanningEntry."Percent of Amount"),
                    AdvancePlanningEntry.Description + ' ' + AdvancePlanningEntry."Description 2",
                    AdvancePlanningEntry."HISGuarantee Statement No.", // "HISCustomer Reference No.",
                    Format(AdvancePlanningEntry."Date of Invoice"),
                    Format(AdvancePlanningEntry."Adv.Amount"));
            until AdvancePlanningEntry.Next() = 0;
        end;
    end;

    procedure AddAdvPaymentPlanHeaderLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        AdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
    begin
        // Add additional shipment details to DocFooter
        AddAddAdvPaymentPlanLine(MasterDoc, DocumentHeaderBuffer, KVSKBADocumentLineType::HeaderLine,
            AdvancePlanningEntry.FieldCaption("Planing Type"),
            HISPercentageCaptionLbl,  // AdvancePlanningEntry.FieldCaption("Percent of Amount"),
            AdvancePlanningEntry.FieldCaption(Description),
            HISGuaranteeStatementNoCaptionLbl,  // AdvancePlanningEntry.FieldCaption("HISGuarantee Statement No."),
            HISShipmentEfficiencyDateCaptionLbl, //AdvancePlanningEntry.FieldCaption("Date of Invoice"),
            HISAdvanceAmountCaptionLbl);
    end;

    procedure AddAddAdvPaymentPlanLine(
            var MasterDoc: Codeunit KVSKBAMasterDoc;
            TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer;
            LineType: Enum KVSKBADocumentLineType;
            Col1: Text; Col2: Text; Col3: Text; Col4: Text; Col5: Text; Col6: Text)
    var
        TempKVSKBADocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary;
        KVSKBADocumentTableType: Enum KVSKBADocumentTableType;
    begin
        // Add Footer Line
        TempKVSKBADocumentLineBuffer."Table Type" := KVSKBADocumentTableType::HISAdvPaymentPlanTab;
        TempKVSKBADocumentLineBuffer."Line Type" := LineType;
        TempKVSKBADocumentLineBuffer."Line No." := 10000;
        TempKVSKBADocumentLineBuffer."Detail Line No." := 0;
        TempKVSKBADocumentLineBuffer."Line Format String" := KVSKBADocumentLineFormat.GetLineFormatDefault(TempKVSKBADocumentHeaderBuffer."Report ID", LineType);
        MasterDoc.AddCustomFieldValue('HISAdvPPCol1', Col1);
        MasterDoc.AddCustomFieldValue('HISAdvPPCol2', Col2);
        MasterDoc.AddCustomFieldValue('HISAdvPPCol3', Col3);
        MasterDoc.AddCustomFieldValue('HISAdvPPCol4', Col4);
        MasterDoc.AddCustomFieldValue('HISAdvPPCol5', Col5);
        MasterDoc.AddCustomFieldValue('HISAdvPPCol6', Col6);
        MasterDoc.AddDocLine(TempKVSKBADocumentHeaderBuffer, TempKVSKBADocumentLineBuffer);
    end;

    // HIS AdvPaymentList Functions

    procedure AddHISAdvPaymentLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer; TotalNetAmount: Text; TotalGrossAmount: Text; PostingDate: Text; DocumentNo: Text; NetAmount: Text; VATAmount: Text; GrossAmount: Text; PaymentDate: Text)
    var
        TempKVSKBADocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary;
        KVSKBADocumentTableType: Enum KVSKBADocumentTableType;
    begin
        // Add Footer Line
        TempKVSKBADocumentLineBuffer."Table Type" := KVSKBADocumentTableType::HISAdvPaymentsList;
        TempKVSKBADocumentLineBuffer."Line Type" := KVSKBADocumentLineType::StandardLine;
        TempKVSKBADocumentLineBuffer."Line No." := 20000;
        TempKVSKBADocumentLineBuffer."Detail Line No." := 0;
        TempKVSKBADocumentLineBuffer."Line Format String" := KVSKBADocumentLineFormat.GetLineFormatDefault(TempKVSKBADocumentHeaderBuffer."Report ID", KVSKBADocumentLineFormat."Line Type"::CommentLine);
        MasterDoc.AddCustomFieldValue('HISAdvPaymentServicesTotalNet', TotalNetAmount);
        MasterDoc.AddCustomFieldValue('HISAdvPaymentServicesTotalGross', TotalGrossAmount);
        MasterDoc.AddCustomFieldValue('HISAdvPaymentPostingDate', PostingDate);
        MasterDoc.AddCustomFieldValue('HISAdvPaymentDocumentNo', DocumentNo);
        MasterDoc.AddCustomFieldValue('HISAdvPaymentNetAmount', NetAmount);
        MasterDoc.AddCustomFieldValue('HISAdvPaymentVATAmount', VATAmount);
        MasterDoc.AddCustomFieldValue('HISAdvPaymentGrossAmount', GrossAmount);
        MasterDoc.AddCustomFieldValue('HISAdvPaymentDate', PaymentDate);
        MasterDoc.AddDocLine(TempKVSKBADocumentHeaderBuffer, TempKVSKBADocumentLineBuffer);
    end;

    // HIS FooterTab Functions

    procedure AddHISFooterLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer; FooterText: Text)
    var
        TempKVSKBADocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary;
        KVSKBADocumentTableType: Enum KVSKBADocumentTableType;
    begin
        // Add Footer Line
        TempKVSKBADocumentLineBuffer."Table Type" := KVSKBADocumentTableType::HISFooterTable;
        TempKVSKBADocumentLineBuffer."Line Type" := TempKVSKBADocumentLineBuffer."Line Type"::DocFooterLine;
        TempKVSKBADocumentLineBuffer."Line No." := 10000;
        TempKVSKBADocumentLineBuffer."Detail Line No." := 0;
        TempKVSKBADocumentLineBuffer."Line Format String" := KVSKBADocumentLineFormat.GetLineFormatDefault(TempKVSKBADocumentHeaderBuffer."Report ID", KVSKBADocumentLineFormat."Line Type"::DocFooterLine);
        MasterDoc.AddCustomFieldValue('HISFooterText', FooterText);
        MasterDoc.AddDocLine(TempKVSKBADocumentHeaderBuffer, TempKVSKBADocumentLineBuffer);
    end;

    procedure AddHISFooterTextPurchaseHeader(var MasterDoc: Codeunit "KVSKBAMasterDoc"; var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var DocumentHeader: Record "Purchase Header")
    var
        DocFooterText: Record KVSKBAPurchaseDocumentText;
        TextBuffer: Text;
        LineCounter: Integer;
    begin
        TextBuffer := '';
        LineCounter := 0;

        DocFooterText.SetRange("Document Type", DocumentHeader."Document Type");
        DocFooterText.SetRange("Document No.", DocumentHeader."No.");
        DocFooterText.SetRange(Position, DocFooterText.Position::"After Text");
        DocFooterText.SetRange("Document Line No.", 0);
        DocFooterText.SetRange("Order Print", true);
        DocFooterText.SetFilter("Order Type", '%1|%2', '', DocumentHeader.KVSKBAPurchaseOrderType);

        if DocFooterText.FindSet(false) then
            repeat
                LineCounter += 1;
                if DocFooterText.Text <> '' then
                    if TextBuffer <> '' then
                        TextBuffer := TextBuffer + ' ' + DocFooterText.Text
                    else
                        TextBuffer := DocFooterText.Text;
                if ((LineCounter = DocFooterText.Count()) or (DocFooterText.Separator <> DocFooterText.Separator::Space) or (DocFooterText."Formatted Text".HasValue())) and
                   ((TextBuffer <> '') or ((TextBuffer = '') and not DocFooterText."Formatted Text".HasValue())) // ensure to print empty lines
                then begin
                    AddHISFooterLine(MasterDoc, DocumentHeaderBuffer, TextBuffer);
                    TextBuffer := '';
                end;
                if DocFooterText."Formatted Text".HasValue() then
                    AddHISFooterLine(MasterDoc, DocumentHeaderBuffer, DocFooterText.GetBlobText());

            // GlobalMasterDoc.CheckAndAddDocTextBuffer
            // (
            //     TempDocHeaderBuffer, TempDocLineBuffer."Line Type"::DocFooterLine,
            //     DocLineFormatRec.GetLineFormatDefault(TempDocHeaderBuffer."Report ID", DocLineFormatRec."Line Type"::DocFooterLine),
            //     TextBuffer, Text, GetBlobText(), (LineCounter = Count()), (Separator <> Separator::Space), ("Formatted Text".HasValue()));
            until DocFooterText.Next() = 0;
    end;

    procedure AddAdditionalBaseShipmentInfo(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var MasterDoc: Codeunit KVSKBAMasterDoc; ShippingAgentCode: Code[10]; HISShippingContact: Text)
    var
        ShippingAgent: Record "Shipping Agent";
    begin
        // Add additional shipment details to DocFooter
        if ShippingAgentCode <> '' then
            //MasterDoc.AddDocTotalText(DocumentHeaderBuffer, TempDocTotalBuffer."Line Type"::TotalText, ShippingAgent.TableCaption() + ': ' + ShippingAgentCode);
            AddHISFooterLine(MasterDoc, DocumentHeaderBuffer, ShippingAgent.TableCaption() + ': ' + ShippingAgentCode);
        if HISShippingContact <> '' then
            //MasterDoc.AddDocTotalText(DocumentHeaderBuffer, TempDocTotalBuffer."Line Type"::TotalText, CopyStr(HISShippingContact, 1, 100));
            AddHISFooterLine(MasterDoc, DocumentHeaderBuffer, CopyStr(HISShippingContact, 1, 100));
    end;

    procedure AddCertificatePicture(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var MasterDoc: Codeunit KVSKBAMasterDoc)
    begin
        // Add certififate Image Line to Document
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInfo);
        if CompanyInfo."HISCertificate Picture".HasValue then
            AddCertificateLine(MasterDoc, DocumentHeaderBuffer, CompanyInfo);
    end;

    procedure AddCertificateLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer; var CompanyInfoPar: Record "Company Information")
    var
        TempKVSKBADocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary;
        KVSKBADocumentTableType: Enum KVSKBADocumentTableType;
    begin
        // Add Certificate Line
        TempKVSKBADocumentLineBuffer."Table Type" := KVSKBADocumentTableType::HISFooterTable;
        TempKVSKBADocumentLineBuffer."Line Type" := TempKVSKBADocumentLineBuffer."Line Type"::Default;
        TempKVSKBADocumentLineBuffer."Line No." := 10000;
        TempKVSKBADocumentLineBuffer."Detail Line No." := 0;
        TempKVSKBADocumentLineBuffer."Line Format String" := '';
        if CompanyInfoPar."HISCertificate Picture".HasValue then begin
            CompanyInfoPar.CalcFields("HISCertificate Picture");
            TempKVSKBADocumentLineBuffer.Picture := CompanyInfoPar."HISCertificate Picture";
            MasterDoc.AddDocLine(TempKVSKBADocumentHeaderBuffer, TempKVSKBADocumentLineBuffer);
        end;
    end;

    procedure AddHISFooterTabLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer; LineType: Enum KVSKBADocumentLineType; Heading: Boolean; Col1: Text; Col2: Text; Col3: Text; Col4: Text; Col5: Text; Col6: Text; Col7: Text)
    var
        TempKVSKBADocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary;
        KVSKBADocumentTableType: Enum KVSKBADocumentTableType;
    begin
        // Add Footer Line
        TempKVSKBADocumentLineBuffer."Table Type" := KVSKBADocumentTableType::HISFooterTable;
        TempKVSKBADocumentLineBuffer."Line Type" := LineType;
        TempKVSKBADocumentLineBuffer."Line No." := 10000;
        TempKVSKBADocumentLineBuffer."Detail Line No." := 0;
        TempKVSKBADocumentLineBuffer."Line Format String" := KVSKBADocumentLineFormat.GetLineFormatDefault(TempKVSKBADocumentHeaderBuffer."Report ID", KVSKBADocumentLineFormat."Line Type"::CommentLine);
        MasterDoc.AddCustomFieldValue('HISFooterCol1', Col1);
        MasterDoc.AddCustomFieldValue('HISFooterCol2', Col2);
        MasterDoc.AddCustomFieldValue('HISFooterCol3', Col3);
        MasterDoc.AddCustomFieldValue('HISFooterCol4', Col4);
        MasterDoc.AddCustomFieldValue('HISFooterCol5', Col5);
        MasterDoc.AddCustomFieldValue('HISFooterCol6', Col6);
        MasterDoc.AddCustomFieldValue('HISFooterCol7', Col7);
        if Heading then begin
            MasterDoc.AddCustomFieldValue('HISFooterBorderBottom', 'Solid');
            TempKVSKBADocumentLineBuffer."Line Format String" := KVSKBADocumentLineFormat.GetLineFormatForStyle(TempKVSKBADocumentHeaderBuffer."Report ID", KVSKBADocumentLineFormat."Line Type"::CommentLine, KVSKBAFontStyle::Bold);
        end else
            MasterDoc.AddCustomFieldValue('HISFooterBorderBottom', 'None');
        MasterDoc.AddDocLine(TempKVSKBADocumentHeaderBuffer, TempKVSKBADocumentLineBuffer);
    end;

    procedure AddPaymentTerms(TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var PaymentTerms: Record "Payment Terms"; var IsHandled: Boolean; PaymentTermsCode: Code[10]; LanguageCode: Code[10]; MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        TempDocTotalBuffer: Record KVSKBADocumentTotalBuffer temporary;
    begin
        // OnBeforeAddPaymentTerms(TempDocHeaderBuffer, GlobalPaymentTerms, GlobalIsHandled, DocHeader, GlobalMasterDoc);
        if not IsHandled then
            if PaymentTermsCode <> '' then begin
                PaymentTerms.Get(PaymentTermsCode);
                PaymentTerms.TranslateDescription(PaymentTerms, LanguageCode);
                MasterDoc.AddDocTotalText(TempDocHeaderBuffer, TempDocTotalBuffer."Line Type"::TotalText, TempDocHeaderBuffer.GetPaymentTermsCaption() + ' ' + PaymentTerms.Description);
                IsHandled := true;
            end;
    end;

    procedure AddPaymentTermsExtended(TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var PaymentTerms: Record "Payment Terms"; var IsHandled: Boolean; PaymentTermsCode: Code[10]; LanguageCode: Code[10]; DueDate: Date; PaymentDiscountDate: Date; MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        TempDocTotalBuffer: Record KVSKBADocumentTotalBuffer temporary;
        TextBuffer: Text;
        PaymentDiscount: Decimal;
        PrintDefaultPaymentLineLoc: Boolean;
    begin
        if not IsHandled then begin
            TextBuffer := StrSubstNo(TempDocHeaderBuffer.GetPaymentDiscount(), DueDate);
            PrintDefaultPaymentLineLoc := true;

            if PaymentTermsCode <> '' then begin
                PaymentTerms.Get(PaymentTermsCode);
                PaymentTerms.TranslateDescription(PaymentTerms, LanguageCode);
                if PaymentTerms."Discount %" <> 0 then begin
                    if (PaymentDiscountDate < DueDate) then
                        //MasterDoc.AddDocTotalAmount(TempDocHeaderBuffer, TempDocTotalBuffer."Line Type"::TotalAmount, CopyStr(TextBuffer, 1, 250), TempDocHeaderBuffer."Total incl.VAT", TempDocHeaderBuffer."Currency Code", 0D);
                        MasterDoc.AddDocTotalText(TempDocHeaderBuffer, TempDocTotalBuffer."Line Type"::TotalText,
                            CopyStr(TextBuffer + FormatAmountWithCurrency(TempDocHeaderBuffer."Total incl.VAT", TempDocHeaderBuffer."Currency Code"), 1, 250));
                    PrintDefaultPaymentLineLoc := false;
                    TextBuffer := StrSubstNo(TempDocHeaderBuffer.GetPaymentDiscountUntil(), Format(PaymentDiscountDate), Format(PaymentTerms."Discount %"));
                    PaymentDiscount := TempDocHeaderBuffer."Total incl.VAT" - (Round(TempDocHeaderBuffer."Total incl.VAT" * PaymentTerms."Discount %" / 100));
                    //MasterDoc.AddDocTotalAmount(TempDocHeaderBuffer, TempDocTotalBuffer."Line Type"::TotalAmount, CopyStr(TextBuffer, 1, 250), PaymentDiscount, TempDocHeaderBuffer."Currency Code", 0D);
                    MasterDoc.AddDocTotalText(TempDocHeaderBuffer, TempDocTotalBuffer."Line Type"::TotalText,
                        CopyStr(TextBuffer + FormatAmountWithCurrency(PaymentDiscount, TempDocHeaderBuffer."Currency Code"), 1, 250));
                end;
            end;
            if PrintDefaultPaymentLineLoc then
                //MasterDoc.AddDocTotalAmount(TempDocHeaderBuffer, TempDocTotalBuffer."Line Type"::TotalAmount, CopyStr(TextBuffer, 1, 250), TempDocHeaderBuffer."Total incl.VAT", TempDocHeaderBuffer."Currency Code", 0D);
                MasterDoc.AddDocTotalText(TempDocHeaderBuffer, TempDocTotalBuffer."Line Type"::TotalText,
                    CopyStr(TextBuffer + FormatAmountWithCurrency(TempDocHeaderBuffer."Total incl.VAT", TempDocHeaderBuffer."Currency Code"), 1, 250));
            IsHandled := true;
        end;
    end;
    #endregion CustomTable Handling


    #region Single DocLine Handling
    ///////////////////////////////////////////////////////////////////////////////////////////////
    // Single DocLine Handling
    ///////////////////////////////////////////////////////////////////////////////////////////////

    procedure GetPrintSingleLine(ReportID: Integer): Boolean
    begin
        case ReportID of
            Report::"KVSPSAUnposted Job - Shipment",
            Report::"KVSPSAPosted Job - Shipment":
                exit(false);
        end;
        exit(true);
    end;

    internal procedure AddDateLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; ShipRetDateCaption: Text; ShipRetDate: Date)
    begin
        if ShipRetDate <> 0D then
            MasterDoc.AddDocLine_Text(TempDocHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                CopyStr(ShipRetDateCaption + ': ' + Format(ShipRetDate), 1, 250),
                KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLineBuffer.Indentation));
    end;

    internal procedure AddDiscountLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; LineDiscount: Decimal)
    begin
        if LineDiscount <> 0 then
            MasterDoc.AddDocLine_Text(TempDocHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                GetLineDiscountCaption() + ': ' + Format(LineDiscount) + ' %',
                KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLineBuffer.Indentation));
    end;

    internal procedure AddItemNoLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; ItemNo: Code[20])
    begin
        if (ItemNo <> '') and (DocumentLineBuffer.Type = DocumentLineBuffer.Type::Item) then
            MasterDoc.AddDocLine_Text(TempDocHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                GetItemNoCaption() + ': ' + ItemNo,
                KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLineBuffer.Indentation));
    end;

    // Start HIS Ticket#200179237
    internal procedure AddBlankedOrderNoLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; BlankedOrderNo: Code[20])
    var
        BlankedOrder: Record "Purchase Header";
    begin
        if (BlankedOrderNo <> '') and (DocumentLineBuffer.Type = DocumentLineBuffer.Type::Item) then begin
            if BlankedOrder.Get(BlankedOrder."Document Type"::"Blanket Order", BlankedOrderNo) then
                if (BlankedOrder."Vendor Order No." <> '') then begin
                    MasterDoc.AddDocLine_Text(TempDocHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                        GetBlankedOrderNoCaption() + ': ' + BlankedOrderNo + ', ' + GetOrderNoCaption() + ': ' + BlankedOrder."Vendor Order No.",
                        KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLineBuffer.Indentation));
                    exit;
                end;
            MasterDoc.AddDocLine_Text(TempDocHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                GetBlankedOrderNoCaption() + ': ' + BlankedOrderNo,
                KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLineBuffer.Indentation));
        end;
    end;
    // Stop HIS Ticket#200179237

    internal procedure AddAlternativeLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; Alternative: Enum KVSKBAAlternative)
    begin
        if (Alternative <> Alternative::" ") and (DocumentLineBuffer.Type = DocumentLineBuffer.Type::Item) then
            MasterDoc.AddDocLine_Text(TempDocHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                Format(Alternative),
                KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLineBuffer.Indentation));
    end;

    internal procedure AddVendorItemNoLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; CrossRefNo: Code[50])
    begin
        if (CrossRefNo <> '') and (DocumentLineBuffer.Type = DocumentLineBuffer.Type::Item) then
            MasterDoc.AddDocLine_Text(TempDocHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                GetVendorItemNoCaption() + ': ' + CrossRefNo,
                KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLineBuffer.Indentation));
    end;

    internal procedure AddJobNoLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; JobNo: Code[20])
    begin
        if JobNo <> '' then
            MasterDoc.AddDocLine_Text(TempDocHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
                GetJobNoCaption() + ': ' + JobNo,
                KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLineBuffer.Indentation));
    end;

    // Start HIS Ticket#200182120
    internal procedure AddAddInfoLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempDocHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; AddInfoFieldCpation: Text; AddInfoFieldValue: Text)
    begin
        MasterDoc.AddDocLine_Text(TempDocHeaderBuffer, DocumentLineBuffer."Table Type", DocumentLineBuffer."Line No.", KVSKBADocumentLineType::CommentLine,
            AddInfoFieldCpation + ': ' + AddInfoFieldValue,
            KVSKBADocumentLineFormat.GetLineFormatDefaultIndent(TempDocHeaderBuffer."Report ID", KVSKBADocumentLineType::CommentLine, DocumentLineBuffer.Indentation));
    end;
    // Stop HIS Ticket#200182120

    #endregion Single DocLine Handling


    #region Global Captions
    ///////////////////////////////////////////////////////////////////////////////////////////////
    // Global Captions
    ///////////////////////////////////////////////////////////////////////////////////////////////

    procedure GetAdvPaymentDateCaption(): Text
    begin
        exit(HISAdvPaymentDateCaptionLbl);
    end;

    procedure GetAdvPaymentDocumentNoCaption(): Text
    begin
        exit(HISAdvPaymentDocumentNoCaptionLbl);
    end;

    procedure GetAdvPaymentGrossAmountCaption(): Text
    begin
        exit(HISAdvPaymentGrossAmountCaptionLbl);
    end;

    procedure GetAdvPaymentNetAmountCaption(): Text
    begin
        exit(HISAdvPaymentNetAmountCaptionLbl);
    end;

    procedure GetAdvPaymentPostingDateCaption(): Text
    begin
        exit(HISAdvPaymentPostingDateCaptionLbl);
    end;

    procedure GetAdvPaymentsCaption(): Text
    begin
        exit(HISAdvPaymentsCaptionLbl);
    end;

    procedure GetAdvPaymentServicesCaption(): Text
    begin
        exit(HISAdvPaymentServicesCaptionLbl);
    end;

    procedure GetAdvPaymentVATAmountCaption(): Text
    begin
        exit(HISAdvPaymentVATAmountCaptionLbl);
    end;

    procedure GetContactPersonCaption(): Text[50]
    begin
        exit(HISContactPersonCaptionLbl);
    end;

    procedure GetCreditMemoCaption(): Text[50]
    begin
        exit(HISCreditMemoCaptionLbl);
    end;

    procedure GetCustomer2Caption(): Text[50]
    begin
        exit(HISCustomer2CaptionLbl);
    end;

    procedure GetDocDateCaption(): Text[50]
    begin
        exit(HISDocDateCaptionLbl);
    end;

    procedure GetInternalShipmentCaption(): Text[50]
    begin
        exit(HISInternalShipmentCaptionLbl);
    end;

    procedure GetItemNoCaption(): Text[50]
    begin
        exit(HISItemNoCaptionLbl);
    end;

    // Start HIS Ticket#200179237
    procedure GetBlankedOrderNoCaption(): Text[50]
    begin
        exit(HISBlankedOrderNoLbl);
    end;

    procedure GetOrderNoCaption(): Text[50]
    begin
        exit(HISOrderNoLbl);
    end;

    procedure GetVATRegistrationNoCaption(): Text[50]
    begin
        exit(HISVATRegistrationNoLbl);
    end;
    // Stopr HIS Ticket#200179237

    procedure GetJobNoCaption(): Text[50]
    begin
        exit(HISJobNoCaptionLbl);
    end;

    procedure GetLineDiscountCaption(): Text[50]
    begin
        exit(HISDiscountCaptionLbl);
    end;

    procedure GetOrderAddressCaption(): Text[50]
    begin
        exit(HISOrderAddressCaptionLbl);
    end;

    procedure GetPackingNoteCaption(): Text[50]
    begin
        exit(HISPackingNoteCaptionLbl);
    end;

    procedure GetQuantityDeliveredCaption(): Text[50]
    begin
        exit(HISQuantityDeliveredCaptionLbl);
    end;

    procedure GetTotalCostInCurrencyCaption(): Text[50]
    begin
        exit(HISTotalCostInCurrencyCaptionLbl);
    end;

    procedure GetTotalInCurrencyCaption(): Text[50]
    begin
        exit(HISTotalInCurrencyCaptionLbl);
    end;

    procedure GetUnitCostInCurrencyCaption(): Text[50]
    begin
        exit(HISUnitCostInCurrencyCaptionLbl);
    end;

    procedure GetVendorItemNoCaption(): Text[50]
    begin
        exit(HISVendorItemNoCaptionLbl);
    end;

    #endregion Global Captions
}