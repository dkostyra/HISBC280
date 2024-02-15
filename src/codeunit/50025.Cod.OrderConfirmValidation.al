codeunit 50025 "HISOrder Confirm. - Validation"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-15  PSC   HOER46-5    Object created

    TableNo = "CDC Document";

    trigger OnRun()
    var
        PurchaseHeaderLoc: Record "Purchase Header";
        DocumentCommentLoc: Record "CDC Document Comment";
        TemplateFieldLoc: Record "CDC Template Field";
        OrderConfirmMgtLoc: Codeunit "hisOrder Confirm. - Mgt";
        OrderNoFilterLoc: Text;
        IsValidLoc: Boolean;
        NoOrderFoundErrLoc: Label 'The Order Confirmation is linked to the order nos. %1, but no purchase orders could be found for these nos.';
    begin
        CheckTemplate(Rec);

        CODEUNIT.Run(CODEUNIT::"CDC Purch. - Validation", Rec);

        IsValidLoc := Rec.OK;
        OrderNoFilterLoc := OrderConfirmMgtLoc.GetOrderNoFilter(Rec, IsValidLoc, true);

        // *********************************************************************************************************************************
        // Check Orders exist
        // *********************************************************************************************************************************
        if OrderNoFilterLoc <> '' then begin
            PurchaseHeaderLoc.SetRange("Document Type", PurchaseHeaderLoc."Document Type"::Order);
            PurchaseHeaderLoc.SetFilter("No.", OrderNoFilterLoc);
            if PurchaseHeaderLoc.IsEmpty then begin
                IsValidLoc := false;
                DocumentCommentLoc.Add(Rec, TemplateFieldLoc, 0, DocumentCommentLoc.Area::Validation, DocumentCommentLoc."Comment Type"::Error, StrSubstNo(NoOrderFoundErrLoc, OrderNoFilterLoc));
            end;
        end;

        // *********************************************************************************************************************************
        // Check Matches & Compare with Order
        // *********************************************************************************************************************************
        CheckMatching(Rec, OrderNoFilterLoc, IsValidLoc);
        CheckComparisionFieldsHeader(Rec, OrderNoFilterLoc, IsValidLoc);

        if IsValidLoc <> Rec.OK then begin
            Rec.OK := IsValidLoc;
            Rec.Modify(false);
        end;
    end;

    var
        Template: Record "CDC Template";

    local procedure CheckTemplate(var DocumentVar: Record "CDC Document")
    begin
        if not Template.Get(DocumentVar."Template No.") then
            exit;

        Template.TestField("Purch. Inv. Reg. Step 1", Template."Purch. Inv. Reg. Step 1"::"Match & Update Order");
        Template.TestField("Purch. Match Invoice", Template."Purch. Match Invoice"::"Order Only");
    end;

    local procedure CheckMatching(var DocumentVar: Record "CDC Document"; OrderNoFilterPar: Text; var IsValidVar: Boolean): Boolean
    var
        TempDocumentLineLoc: Record "CDC Temp. Document Line" temporary;
        FieldCaptionsLoc: array[20] of Text[250];
    begin
        DocumentVar.BuildTempLinesTable(TempDocumentLineLoc);
        GetLineCaptions(DocumentVar, FieldCaptionsLoc);

        CheckForUnmatchedDCLines(DocumentVar, TempDocumentLineLoc, FieldCaptionsLoc, IsValidVar);
        CheckForUnmatchedOrderLines(DocumentVar, TempDocumentLineLoc, OrderNoFilterPar, IsValidVar);
        CheckComparisionFieldsLine(DocumentVar, TempDocumentLineLoc, OrderNoFilterPar, IsValidVar);
    end;

    local procedure CheckForUnmatchedDCLines(var DocumentVar: Record "CDC Document"; var TempDocumentLineVar: Record "CDC Temp. Document Line" temporary; FieldCaptionsPar: array[20] of Text[250]; var IsValidVar: Boolean)
    var
        PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
        DocumentCommentLoc: Record "CDC Document Comment";
        TemplateFieldLoc: Record "CDC Template Field";
        UnmatchedDCLineErrLoc: Label 'The captured document line %1 (%2: %3, %4: %5, %6: %7) could not be matched to any order position.';
    begin
        if not TempDocumentLineVar.FINDSET(FALSE) then
            exit;

        PurchDocMatchLoc.SetRange("Document No.", DocumentVar."No.");

        repeat
            PurchDocMatchLoc.SetRange("Document Line No.", TempDocumentLineVar."Line No.");
            if PurchDocMatchLoc.IsEmpty then begin
                DocumentCommentLoc.Add(DocumentVar, TemplateFieldLoc, TempDocumentLineVar."Line No.", DocumentCommentLoc.Area::Validation, DocumentCommentLoc."Comment Type"::Error,
                  StrSubstNo(UnmatchedDCLineErrLoc, TempDocumentLineVar."Line No.", FieldCaptionsPar[1], TempDocumentLineVar."Field Value 1", FieldCaptionsPar[2], TempDocumentLineVar."Field Value 2", FieldCaptionsPar[3], TempDocumentLineVar."Field Value 3"));
                IsValidVar := false;
            end;
        until TempDocumentLineVar.Next = 0;
    end;

    local procedure CheckForUnmatchedOrderLines(var DocumentVar: Record "CDC Document"; var TempDocumentLineVar: Record "CDC Temp. Document Line" temporary; OrderNoFilterPar: Text; var IsValidVar: Boolean)
    var
        PurchaseLineLoc: Record "Purchase Line";
        PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
        DocumentCommentLoc: Record "CDC Document Comment";
        TemplateFieldLoc: Record "CDC Template Field";
        PurchDocMgtLoc: Codeunit "CDC Purch. Doc. - Management";
        CommentTypeLoc: Integer;
        UnmatchedOrderLineErrLoc: Label 'The order position %5 Pos. %1 %2 %3 %4 could not be matched to an OC line.';
    begin
        if OrderNoFilterPar = '' then
            exit;

        case Template."HISHintForUnmatchedOrderLines" of
            Template."HISHintForUnmatchedOrderLines"::"No Hint":
                exit;
            Template."HISHintForUnmatchedOrderLines"::Warning:
                CommentTypeLoc := DocumentCommentLoc."Comment Type"::Warning;
            Template."HISHintForUnmatchedOrderLines"::Error:
                CommentTypeLoc := DocumentCommentLoc."Comment Type"::Error;
        end;

        PurchaseLineLoc.SetRange("Document Type", PurchaseLineLoc."Document Type"::Order);
        PurchaseLineLoc.SetFilter("Document No.", OrderNoFilterPar);
        PurchaseLineLoc.SetFilter(Quantity, '<>%1', 0);
        if not PurchaseLineLoc.FINDSET(FALSE) then
            exit;

        PurchDocMatchLoc.SetRange("Purch. Doc. Type", PurchDocMatchLoc."Purch. Doc. Type"::Order);

        repeat
            PurchDocMatchLoc.SetRange("Purch. Doc. No.", PurchaseLineLoc."Document No.");
            PurchDocMatchLoc.SetRange("Purch. Line No.", PurchaseLineLoc."Line No.");
            if PurchDocMatchLoc.IsEmpty then begin
                DocumentCommentLoc.Add(DocumentVar, TemplateFieldLoc, TempDocumentLineVar."Line No.", DocumentCommentLoc.Area::Validation, CommentTypeLoc,
                  StrSubstNo(UnmatchedOrderLineErrLoc, PurchaseLineLoc.KVSKBAPositionNo, PurchaseLineLoc.Type, PurchaseLineLoc."No.", PurchaseLineLoc.Description, PurchaseLineLoc."Document No."));
                if CommentTypeLoc = DocumentCommentLoc."Comment Type"::Error then begin
                    IsValidVar := false;
                end;
            end;
        until PurchaseLineLoc.Next = 0;
    end;

    local procedure CheckComparisionFieldsLine(var DocumentVar: Record "CDC Document"; var TempDocumentLineVar: Record "CDC Temp. Document Line" temporary; OrderNoFilterPar: Text; var IsValidVar: Boolean)
    var
        PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
        DocumentCommentLoc: Record "CDC Document Comment";
        TemplateFieldLoc: Record "CDC Template Field";
    begin
        PurchDocMatchLoc.SetRange("Document No.", DocumentVar."No.");
        if not PurchDocMatchLoc.FINDSET(FALSE) then
            exit;

        TemplateFieldLoc.SetRange("Template No.", DocumentVar."Template No.");
        TemplateFieldLoc.SetRange(Type, TemplateFieldLoc.Type::Line);
        TemplateFieldLoc.FilterGroup(-1);
        TemplateFieldLoc.SetFilter("HISCompare with Line Field No.", '<>%1', 0);
        TemplateFieldLoc.SetFilter("HISComparewithHeaderFieldNo.", '<>%1', 0);
        TemplateFieldLoc.FilterGroup(0);

        repeat
            if not TemplateFieldLoc.FINDSET(FALSE) then
                exit;

            repeat
                CheckFieldValueMatchesWithinTolerance(DocumentVar, TemplateFieldLoc, PurchDocMatchLoc."Document Line No.", PurchDocMatchLoc."Purch. Line No.", TemplateFieldLoc."HISCompare with Line Field No." <> 0, PurchDocMatchLoc."Purch. Doc. No.", IsValidVar);
            until TemplateFieldLoc.Next = 0;
        until PurchDocMatchLoc.Next = 0;
    end;

    local procedure CheckComparisionFieldsHeader(var DocumentVar: Record "CDC Document"; OrderNoFilterPar: Text; var IsValidVar: Boolean)
    var
        TemplateFieldLoc: Record "CDC Template Field";
        PurchHeaderLoc: Record "Purchase Header";
    begin
        TemplateFieldLoc.SetRange("Template No.", DocumentVar."Template No.");
        TemplateFieldLoc.SetRange(Type, TemplateFieldLoc.Type::Header);
        TemplateFieldLoc.SetFilter("HISComparewithHeaderFieldNo.", '<>%1', 0);

        PurchHeaderLoc.SetRange("Document Type", PurchHeaderLoc."Document Type"::Order);
        PurchHeaderLoc.SetFilter("No.", OrderNoFilterPar);
        if not PurchHeaderLoc.FINDSET(FALSE) then
            exit;

        repeat
            if not TemplateFieldLoc.FINDSET(FALSE) then
                exit;

            repeat
                CheckFieldValueMatchesWithinTolerance(DocumentVar, TemplateFieldLoc, 0, 0, false, PurchHeaderLoc."No.", IsValidVar);
            until TemplateFieldLoc.Next = 0;
        until PurchHeaderLoc.Next = 0;
    end;

    local procedure CheckFieldValueMatchesWithinTolerance(var DocumentVar: Record "CDC Document"; TemplateFieldPar: Record "CDC Template Field"; DCLineNoPar: Integer; PurchLineNoPar: Integer; CompareWithLineFieldPar: Boolean; OrderNoPar: Code[20]; var IsValidVar: Boolean)
    var
        DocValueLoc: Record "CDC Document Value";
        CompareDocValueLoc: Record "CDC Document Value";
        PurchaseHeaderLoc: Record "Purchase Header";
        PurchaseLineLoc: Record "Purchase Line";
        DocumentCommentLoc: Record "CDC Document Comment";
        CaptureMgtLoc: Codeunit "CDC Capture Management";
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        ValuesMatchLoc: Option "Direct Match","In Tolerance","Out of Tolerance";
        NoMatchForHeaderErrLoc: Label 'Deviation for Document: The captured Value for %1 (%2) lies outside the allowed tolerance of the exp. value (%3).';
        NoMatchForLineErrLoc: Label 'Deviation for Line %4: The captured Value for %1 (%2) lies outside the allowed tolerance of the exp. value (%3).';
        ExpValueLoc: Text;
        ActualValueLoc: Text;
        MatchInToleranceForHeaderErrLoc: Label 'Deviation for Document: The captured Value for %1 (%2) lies inside the allowed tolerance of the exp. value (%3).';
        MatchInToleranceForLineErrLoc: Label 'Deviation for Line %4: The captured Value for %1 (%2) lies inside the allowed tolerance of the exp. value (%3).';
    begin
        // Get DC Value by captured Values
        if OrderNoPar = '' then
            exit;
        if not CaptureMgtLoc.GetFieldValue(DocumentVar, TemplateFieldPar, DCLineNoPar, DocValueLoc) then
            exit;

        // Get Purchase Header/Line Value
        if not CompareWithLineFieldPar then begin // Get Value from header
            if not PurchaseHeaderLoc.Get(PurchaseHeaderLoc."Document Type"::Order, OrderNoPar) then
                exit;
            RecRefLoc.GetTable(PurchaseHeaderLoc);
            FieldRefLoc := RecRefLoc.Field(TemplateFieldPar."HISComparewithHeaderFieldNo.");
        end else begin // Get Value from Line
            if not PurchaseLineLoc.Get(PurchaseHeaderLoc."Document Type"::Order, OrderNoPar, PurchLineNoPar) then
                exit;
            RecRefLoc.GetTable(PurchaseLineLoc);
            FieldRefLoc := RecRefLoc.Field(TemplateFieldPar."HISCompare with Line Field No.");
        end;

        // Check Values are comparable
        if not CheckFieldValuesAreComparable(DocumentVar, TemplateFieldPar, RecRefLoc.Number, FieldRefLoc, CompareDocValueLoc, IsValidVar) then
            exit;

        // Compare within tolerance
        ValuesMatchLoc := ValuesMatchLoc::"Direct Match";

        case TemplateFieldPar."Data Type" of
            TemplateFieldPar."Data Type"::Boolean:
                begin
                    if DocValueLoc."Value (Boolean)" <> CompareDocValueLoc."Value (Boolean)" then begin
                        ValuesMatchLoc := ValuesMatchLoc::"Out of Tolerance";
                    end;
                    ExpValueLoc := Format(CompareDocValueLoc."Value (Boolean)");
                    ActualValueLoc := Format(DocValueLoc."Value (Boolean)");
                end;
            TemplateFieldPar."Data Type"::Date:
                begin
                    ValuesMatchLoc := DoDateFieldsMatchWithinTolerance(TemplateFieldPar, CompareDocValueLoc."Value (Date)", DocValueLoc."Value (Date)");
                    ExpValueLoc := Format(CompareDocValueLoc."Value (Date)");
                    ActualValueLoc := Format(DocValueLoc."Value (Date)");
                end;
            TemplateFieldPar."Data Type"::Number:
                begin
                    ValuesMatchLoc := DoNumberFieldsMatchWithinTolerance(TemplateFieldPar, CompareDocValueLoc."Value (Decimal)", DocValueLoc."Value (Decimal)");
                    ExpValueLoc := Format(CompareDocValueLoc."Value (Decimal)");
                    ActualValueLoc := Format(DocValueLoc."Value (Decimal)");
                end;
            TemplateFieldPar."Data Type"::Lookup,
            TemplateFieldPar."Data Type"::Text:
                begin
                    if DelChr(DocValueLoc."Value (Text)") <> DelChr(CompareDocValueLoc."Value (Text)") then begin
                        ValuesMatchLoc := ValuesMatchLoc::"Out of Tolerance";
                    end;
                    ExpValueLoc := CompareDocValueLoc."Value (Text)";
                    ActualValueLoc := DocValueLoc."Value (Text)";
                end;
        end;

        // Comment if not matching
        case ValuesMatchLoc of
            ValuesMatchLoc::"Out of Tolerance":
                begin
                    IsValidVar := false;

                    if DCLineNoPar = 0 then begin
                        DocumentCommentLoc.Add(DocumentVar, TemplateFieldPar, 0, DocumentCommentLoc.Area::Validation, DocumentCommentLoc."Comment Type"::Error,
                          StrSubstNo(NoMatchForHeaderErrLoc, TemplateFieldPar."Field Name", ActualValueLoc, ExpValueLoc));
                    end else begin
                        DocumentCommentLoc.Add(DocumentVar, TemplateFieldPar, 0, DocumentCommentLoc.Area::Validation, DocumentCommentLoc."Comment Type"::Error,
                          StrSubstNo(NoMatchForLineErrLoc, TemplateFieldPar."Field Name", ActualValueLoc, ExpValueLoc, DCLineNoPar));
                    end;
                end;
            ValuesMatchLoc::"In Tolerance":
                begin
                    if DCLineNoPar = 0 then begin
                        DocumentCommentLoc.Add(DocumentVar, TemplateFieldPar, 0, DocumentCommentLoc.Area::Validation, DocumentCommentLoc."Comment Type"::Information,
                          StrSubstNo(MatchInToleranceForHeaderErrLoc, TemplateFieldPar."Field Name", ActualValueLoc, ExpValueLoc));
                    end else begin
                        DocumentCommentLoc.Add(DocumentVar, TemplateFieldPar, 0, DocumentCommentLoc.Area::Validation, DocumentCommentLoc."Comment Type"::Information,
                          StrSubstNo(MatchInToleranceForLineErrLoc, TemplateFieldPar."Field Name", ActualValueLoc, ExpValueLoc, DCLineNoPar));
                    end;
                end;
        end;
    end;

    local procedure CheckFieldValuesAreComparable(var DocumentVar: Record "CDC Document"; TemplateFieldPar: Record "CDC Template Field"; TableNoPar: Integer; var FieldRefVar: FieldRef; var CompareDocValueVar: Record "CDC Document Value"; var IsValidVar: Boolean): Boolean
    var
        DocumentCommentLoc: Record "CDC Document Comment";
        TableFieldLoc: Record "Field";
        DummyDateTimeLoc: DateTime;
        IsComparableLoc: Boolean;
        IncompatibleDataTypesErrLoc: Label 'The Template Field %1 cannot be compared with the Order Field %2 as they are representing different data types.';
    begin
        // Check values are comparable based by data type
        TableFieldLoc.Get(TableNoPar, FieldRefVar.Number);
        case TemplateFieldPar."Data Type" of
            TemplateFieldPar."Data Type"::Boolean:
                begin
                    if TableFieldLoc.Type in [TableFieldLoc.Type::Boolean] then begin
                        CompareDocValueVar."Value (Boolean)" := FieldRefVar.Value;
                        IsComparableLoc := true;
                    end;
                end;
            TemplateFieldPar."Data Type"::Date:
                begin
                    IsComparableLoc := TableFieldLoc.Type in [TableFieldLoc.Type::Date, TableFieldLoc.Type::DateTime];
                    case TableFieldLoc.Type of
                        TableFieldLoc.Type::Date:
                            begin
                                CompareDocValueVar."Value (Date)" := FieldRefVar.Value;
                                IsComparableLoc := true;
                            end;
                        TableFieldLoc.Type::DateTime:
                            begin
                                DummyDateTimeLoc := FieldRefVar.Value;
                                CompareDocValueVar."Value (Date)" := DT2Date(DummyDateTimeLoc);
                                IsComparableLoc := true;
                            end;
                    end;
                end;
            TemplateFieldPar."Data Type"::Number:
                begin
                    if TableFieldLoc.Type in [TableFieldLoc.Type::Integer, TableFieldLoc.Type::Decimal] then begin
                        CompareDocValueVar."Value (Decimal)" := FieldRefVar.Value;
                        IsComparableLoc := true;
                    end;
                end;
            TemplateFieldPar."Data Type"::Lookup,
            TemplateFieldPar."Data Type"::Text:
                begin
                    case TableFieldLoc.Type of
                        TableFieldLoc.Type::Text,
                        TableFieldLoc.Type::Code:
                            begin
                                CompareDocValueVar."Value (Text)" := FieldRefVar.Value;
                                IsComparableLoc := true;
                            end;
                        TableFieldLoc.Type::Option:
                            begin
                                CompareDocValueVar."Value (Text)" := Format(FieldRefVar.Value);
                                IsComparableLoc := true;
                            end;
                    end;
                end;
        end;

        if IsComparableLoc then
            exit(true);

        DocumentCommentLoc.Add(DocumentVar, TemplateFieldPar, 0, DocumentCommentLoc.Area::Validation, DocumentCommentLoc."Comment Type"::Error,
          StrSubstNo(IncompatibleDataTypesErrLoc, TemplateFieldPar."Field Name", FieldRefVar.Caption));
        IsValidVar := false;
        exit(false);
    end;

    local procedure DoNumberFieldsMatchWithinTolerance(TemplateFieldPar: Record "CDC Template Field"; BaseValuePar: Decimal; NewValuePar: Decimal): Integer
    var
        ToleranceAmountLoc: Decimal;
        ValuesMatchLoc: Option "Direct Match","In Tolerance","Out of Tolerance";
    begin
        if BaseValuePar = NewValuePar then
            exit(ValuesMatchLoc::"Direct Match");
        if (TemplateFieldPar."HISToleranceallowedAbsolute" = 0) and (TemplateFieldPar."HISToleranceallowedPercentage" = 0) then
            exit(ValuesMatchLoc::"Out of Tolerance");

        ToleranceAmountLoc := Abs(TemplateFieldPar."HISToleranceallowedAbsolute");
        if Abs(TemplateFieldPar."HISToleranceallowedPercentage" * BaseValuePar / 100) > ToleranceAmountLoc then begin
            ToleranceAmountLoc := Abs(TemplateFieldPar."HISToleranceallowedPercentage" * BaseValuePar / 100);
        end;

        if Abs(BaseValuePar - NewValuePar) <= ToleranceAmountLoc then
            exit(ValuesMatchLoc::"In Tolerance");
        exit(ValuesMatchLoc::"Out of Tolerance");
    end;

    local procedure DoDateFieldsMatchWithinTolerance(TemplateFieldPar: Record "CDC Template Field"; BaseValuePar: Date; NewValuePar: Date): Integer
    var
        CalendarManagementLoc: Codeunit "Calendar Management";
        ToleranceDateLoc: Date;
        CalendarSourceType: Option Company,Customer,Vendor,Location,"Shipping Agent";
        ValuesMatchLoc: Option "Direct Match","In Tolerance","Out of Tolerance";
    begin
        // ToDo : Missing Function CalendarMgt: CalcDateBOC2
        // if (BaseValuePar = NewValuePar) then
        //     exit(ValuesMatchLoc::"Direct Match");
        // if NewValuePar = 0D then
        //     exit(ValuesMatchLoc::"Out of Tolerance");
        // if BaseValuePar = 0D then
        //     exit(ValuesMatchLoc::"Direct Match");

        // if NewValuePar > BaseValuePar then begin
        //     if Format(TemplateFieldPar."HISToleranceAllowedDateForw.") = '' then
        //         exit(ValuesMatchLoc::"Out of Tolerance");
        //     ToleranceDateLoc := CalendarManagementLoc.CalcDateBOC(Format(TemplateFieldPar."HISToleranceAllowedDateForw."), BaseValuePar, CalendarSourceType::Company, '', '', CalendarSourceType::Company, '', '', false);
        //     if NewValuePar <= ToleranceDateLoc then
        //         exit(ValuesMatchLoc::"In Tolerance");
        // end else begin
        //     if Format(TemplateFieldPar."HISToleranceallowedDateback") = '' then
        //         exit(ValuesMatchLoc::"Out of Tolerance");
        //     ToleranceDateLoc := CalendarManagementLoc.CalcDateBOC2(Format(TemplateFieldPar."HISToleranceallowedDateback"), BaseValuePar, CalendarSourceType::Company, '', '', CalendarSourceType::Company, '', '', false);
        //     if NewValuePar >= ToleranceDateLoc then
        //         exit(ValuesMatchLoc::"In Tolerance");
        // end;

        // exit(ValuesMatchLoc::"Out of Tolerance");
    end;

    internal procedure GetLineCaptions(var DocumentVar: Record "CDC Document"; var FieldCaptionsVar: array[20] of Text[250])
    var
        "Field": Record "CDC Template Field";
        Template: Record "CDC Template";
        I: Integer;
    begin
        // Code based on Function "GetCaptions" of Page "Document Lines ListPart 2"
        Clear(FieldCaptionsVar);

        Field.SetCurrentKey("Template No.", Type, "Sort Order");
        Field.SetRange("Template No.", DocumentVar."Template No.");
        Field.SetRange(Type, Field.Type::Line);
        if Field.FindSet then
            repeat
                I := I + 1;
                FieldCaptionsVar[I] := Field."Field Name";
            until (Field.Next = 0) or (I = 20);

        for I := 1 to 20 do
            if FieldCaptionsVar[I] = '' then
                FieldCaptionsVar[I] := '-';
    end;
}

