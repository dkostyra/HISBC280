codeunit 50011 "KDC Multiline Recognition Mgt"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw                  MultiLine Recognition:
    //                                      Object created
    // 
    // ### WARNING ###
    // Within the function "UpdateTemplateForMultilineRecognition" the Codeunit "Default&Multiline - Line Capt." is referenced by a CODEUNIT:: call twice.
    // If you renumber that codeunit within the database (renumberbing within text files does not cause this issue)
    // you might need to change it manually here, as NAV/BC addresses the codeunit internally by ID and not by name.
    // Therefore it does neither change the reference to the codeunit by itself nor does the compiler give a warning.


    trigger OnRun()
    begin
    end;

    [Scope('Internal')]
    procedure ComfortModeIsActive(): Boolean
    var
        DocumentCaptureSetupLoc: Record "CDC Document Capture Setup";
    begin
        DocumentCaptureSetupLoc.Get;
        exit(DocumentCaptureSetupLoc."Multi-Line Recognition Mode" = DocumentCaptureSetupLoc."Multi-Line Recognition Mode"::Comfort);
    end;

    [Scope('Internal')]
    procedure UpdateTemplateForMultilineRecognition(TemplateCodePar: Code[20])
    var
        TemplateLoc: Record "CDC Template";
        ModifyTemplateLoc: Boolean;
    begin
        TemplateLoc.Get(TemplateCodePar);
        if TemplateLoc."Codeunit ID: Line Capture" <> CODEUNIT::"KDC Def.&Multiline - Line Cap." then begin
            TemplateLoc.Validate("Codeunit ID: Line Capture", CODEUNIT::"KDC Def.&Multiline - Line Cap.");
            ModifyTemplateLoc := true;
        end;

        if TemplateLoc."Recognize Lines" = TemplateLoc."Recognize Lines"::No then begin
            TemplateLoc."Recognize Lines" := TemplateLoc."Recognize Lines"::Yes;
            ModifyTemplateLoc := true;
        end;

        if ModifyTemplateLoc then begin
            TemplateLoc.Modify(false);
        end;
    end;

    local procedure FindDCDocWithDocValueForTemplateField(TemplateCodePar: Code[20]; FieldCodePar: Code[20]; var DCDocCodeVar: Code[20]): Boolean
    var
        DCDocLoc: Record "CDC Document";
        DocValueLoc: Record "CDC Document Value";
    begin
        DocValueLoc.SetCurrentKey("Template No.", "Is Value", Type, Code);
        DocValueLoc.SetRange("Template No.", TemplateCodePar);
        DocValueLoc.SetRange("Is Value", true);
        DocValueLoc.SetRange(Code, FieldCodePar);
        DocValueLoc.SetFilter("Line No.", '>%1', 0);

        if DocValueLoc.FindLast then begin
            DCDocCodeVar := DocValueLoc."Document No.";
            exit(true);
        end;

        exit(false);
    end;

    local procedure CalculateOffsetByReferenceField(DocValueReferenceFieldPar: Record "CDC Document Value"; DocValueMultilineFieldPar: Record "CDC Document Value"; var MultilineFieldVar: Record "CDC Template Field")
    var
        DocValueMultilineCaptionLoc: Record "CDC Document Value";
    begin
        if MultilineFieldVar."Multiline has separate Caption" then begin
            if not DocValueMultilineCaptionLoc.Get(DocValueMultilineFieldPar."Document No.", false, DocValueMultilineFieldPar.Code, 0) then
                exit;
            MultilineFieldVar."Multiline Caption Offset Left" := DocValueMultilineFieldPar.Left - DocValueMultilineCaptionLoc.Right; //Calc Offset by the bottom-right corner of the caption
            MultilineFieldVar."Multiline Caption Offset Right" := DocValueMultilineFieldPar.Right - DocValueMultilineCaptionLoc.Right;
            MultilineFieldVar."Multiline Caption Offset Top" := DocValueMultilineFieldPar.Top - DocValueMultilineCaptionLoc.Bottom;
            MultilineFieldVar."Multiline Caption Offset Botm." := DocValueMultilineFieldPar.Bottom - DocValueMultilineCaptionLoc.Bottom;
            DocValueMultilineFieldPar := DocValueMultilineCaptionLoc; //Update "regular" offset by the caption
        end;

        MultilineFieldVar."Multiline Offset Left" := DocValueMultilineFieldPar.Left - DocValueReferenceFieldPar.Left;
        MultilineFieldVar."Multiline Offset Right" := DocValueMultilineFieldPar.Right - DocValueReferenceFieldPar.Left;
        MultilineFieldVar."Multiline Offset Top" := DocValueMultilineFieldPar.Top - DocValueReferenceFieldPar.Top;
        MultilineFieldVar."Multiline Offset Bottom" := DocValueMultilineFieldPar.Bottom - DocValueReferenceFieldPar.Top;
        MultilineFieldVar.Modify(false);
    end;

    [Scope('Internal')]
    procedure UpdateOffsetByReferenceField(var MultilineFieldVar: Record "CDC Template Field"; DCDocNoPar: Code[20])
    var
        DocValueReferenceFieldLoc: Record "CDC Document Value";
        DocValueMultilineFieldLoc: Record "CDC Document Value";
    begin
        MultilineFieldVar.TestField("Multiline Field");
        MultilineFieldVar.TestField("Multiline Reference Field");

        if DCDocNoPar = '' then begin
            if not FindDCDocWithDocValueForTemplateField(MultilineFieldVar."Template No.", MultilineFieldVar.Code, DCDocNoPar) then
                exit;
        end;

        DocValueMultilineFieldLoc.SetRange("Document No.", DCDocNoPar);
        DocValueMultilineFieldLoc.SetRange("Is Value", true);
        DocValueMultilineFieldLoc.SetFilter("Line No.", '>%1', 0);
        DocValueMultilineFieldLoc.SetRange(Code, MultilineFieldVar.Code);

        if DocValueMultilineFieldLoc.FindSet(false, false) then begin
            repeat
                if not ((DocValueMultilineFieldLoc.Top = 0) and (DocValueMultilineFieldLoc.Bottom = 0) and (DocValueMultilineFieldLoc.Left = 0) and (DocValueMultilineFieldLoc.Right = 0)) then begin
                    if DocValueReferenceFieldLoc.Get(DCDocNoPar, true, MultilineFieldVar."Multiline Reference Field", DocValueMultilineFieldLoc."Line No.") then begin
                        CalculateOffsetByReferenceField(DocValueReferenceFieldLoc, DocValueMultilineFieldLoc, MultilineFieldVar);
                        exit;
                    end;
                end;
            until DocValueMultilineFieldLoc.Next = 0;
        end;
    end;

    [Scope('Internal')]
    procedure ComfortMultilineRecognition(DocValuePar: Record "CDC Document Value"; var TemplateFieldVar: Record "CDC Template Field")
    var
        C_AskIsMultiLineLoc: Label 'The captured field seems to be on a different height than the other fields of the line. Does is belong to a multi line position?';
        C_AskIsNotMultiLineLoc: Label 'The captured field seems to be on the same height as the other fields of the line yet it is marked as a multiline position. Should the marker for mulitline position be removed?';
        HeightDifferenceLoc: Integer;
    begin
        HeightDifferenceLoc := JudgeIsMultilineFieldByHeight(DocValuePar, TemplateFieldVar."Template No.");
        if HeightDifferenceLoc <> 0 then begin
            if not TemplateFieldVar."Multiline Field" then begin
                if Confirm(C_AskIsMultiLineLoc, true) then begin
                    ShowMultiLineWizard(TemplateFieldVar, DocValuePar, HeightDifferenceLoc > 0);
                end;
            end;
        end else begin
            if TemplateFieldVar."Multiline Field" then begin
                if Confirm(C_AskIsNotMultiLineLoc, true) then begin
                    UnassignMultiLineField(TemplateFieldVar);
                end;
            end;
        end;
    end;

    local procedure JudgeIsMultilineFieldByHeight(DocValuePar: Record "CDC Document Value"; TemplateCodePar: Code[20]): Integer
    var
        OtherDocValueLoc: Record "CDC Document Value";
    begin
        with DocValuePar do begin
            OtherDocValueLoc.SetRange("Document No.", "Document No.");
            OtherDocValueLoc.SetRange("Is Value", true);
            OtherDocValueLoc.SetFilter(Code, GetNonMultiLineFieldsOfTemplate(TemplateCodePar));
            OtherDocValueLoc.FilterGroup(2);
            OtherDocValueLoc.SetFilter(Code, '<>%1', DocValuePar.Code);
            OtherDocValueLoc.FilterGroup(0);
            OtherDocValueLoc.SetRange("Line No.", "Line No.");
            OtherDocValueLoc.SetFilter(Top, '<>%1', 0);
            if OtherDocValueLoc.FindFirst then begin
                exit(IsSignificantHeightDifference(DocValuePar, OtherDocValueLoc));
            end;
        end;
        exit(0);
    end;

    local procedure GetNonMultiLineFieldsOfTemplate(TemplateCodePar: Code[20]) FilterStringRet: Text
    var
        TemplateFieldLoc: Record "CDC Template Field";
    begin
        TemplateFieldLoc.SetRange("Template No.", TemplateCodePar);
        TemplateFieldLoc.SetRange(Type, TemplateFieldLoc.Type::Line);
        TemplateFieldLoc.SetRange("Multiline Field", false);
        if TemplateFieldLoc.FindSet(false, false) then begin
            repeat
                FilterStringRet += TemplateFieldLoc.Code + '|';
            until TemplateFieldLoc.Next = 0;
            exit(CopyStr(FilterStringRet, 1, StrLen(FilterStringRet) - 1));
        end;
        exit(FilterStringRet);
    end;

    local procedure IsSignificantHeightDifference(DocValuePar: Record "CDC Document Value"; ReferenceDocValuePar: Record "CDC Document Value"): Integer
    begin
        if (DocValuePar.Top > ReferenceDocValuePar.Top + 0.75 * (ReferenceDocValuePar.Bottom - ReferenceDocValuePar.Top)) then
            exit(+1);// possibly below the reference field
        if (DocValuePar.Bottom < ReferenceDocValuePar.Bottom - 0.75 * (ReferenceDocValuePar.Bottom - ReferenceDocValuePar.Top)) then
            exit(-1); //possibly above
        exit(0);
    end;

    [Scope('Internal')]
    procedure AutoAssignReferenceFieldWithUnkownDocValue(var TemplateFieldVar: Record "CDC Template Field"; PrioritizedDocNoFilterPar: Code[20])
    var
        DocValueLoc: Record "CDC Document Value";
        CounterLoc: Integer;
    begin
        //Try to work with latest document values
        DocValueLoc.SetCurrentKey("Template No.", "Is Value", Type, Code);
        DocValueLoc.SetRange("Template No.", TemplateFieldVar."Template No.");
        DocValueLoc.SetRange("Is Value", true);
        DocValueLoc.SetRange(Type, TemplateFieldVar.Type);
        DocValueLoc.SetRange(Code, TemplateFieldVar.Code);
        if PrioritizedDocNoFilterPar <> '' then begin
            DocValueLoc.SetFilter("Document No.", PrioritizedDocNoFilterPar);
        end;

        if DocValueLoc.Find('+') then begin
            repeat
                if AutoAssignReferenceFieldByDocValue(TemplateFieldVar, DocValueLoc, true, false) then
                    exit;
                CounterLoc += 1; // We wouldn't want to go through all old documents so we'll limit it to 50 tries. Should never be relevant but hey, safety doesn't hurt.
            until (CounterLoc > 50) or (DocValueLoc.Next(-1) = 0);
        end;

        if PrioritizedDocNoFilterPar <> '' then begin
            if StrPos(PrioritizedDocNoFilterPar, '<>') = 0 then begin
                AutoAssignReferenceFieldWithUnkownDocValue(TemplateFieldVar, StrSubstNo('<>%1', PrioritizedDocNoFilterPar));
            end;
        end;

        //No fitting doc value found?
        AutoAssignReferenceFieldByDocValue(TemplateFieldVar, DocValueLoc, false, true);
    end;

    [Scope('Internal')]
    procedure AutoAssignReferenceFieldByDocValue(var TemplateFieldVar: Record "CDC Template Field"; DocValuePar: Record "CDC Document Value"; UseDocValuePar: Boolean; ShowErrorPar: Boolean): Boolean
    var
        ReferenceFieldLoc: Record "CDC Template Field";
        C_NoNonMultiLineFieldExistsErrLoc: Label 'All fields of the template %1 of the type %2 are marked as %3.';
        C_NoNonMultilineFieldHasValueErrLoc: Label 'There must be at least one non-multiline field captured in the document %1 before defining multiline fields.';
    begin
        ReferenceFieldLoc.SetRange("Template No.", TemplateFieldVar."Template No.");
        ReferenceFieldLoc.SetRange(Type, TemplateFieldVar.Type::Line);
        ReferenceFieldLoc.SetRange("Multiline Field", false);
        ReferenceFieldLoc.SetRange(Required, true);
        ReferenceFieldLoc.SetRange(Code, 'NO');
        ReferenceFieldLoc.FilterGroup(2);
        ReferenceFieldLoc.SetFilter(Code, '<>%1', TemplateFieldVar.Code);
        ReferenceFieldLoc.FilterGroup(0);

        // Step 1: Check if NO is a valid reference field
        if not FindValidReferenceFieldWithinFilters(ReferenceFieldLoc, DocValuePar."Document No.", DocValuePar."Line No.", UseDocValuePar) then begin
            ReferenceFieldLoc.SetRange(Code);
            // Step 2: Search for any required field which is not multiline
            if not FindValidReferenceFieldWithinFilters(ReferenceFieldLoc, DocValuePar."Document No.", DocValuePar."Line No.", UseDocValuePar) then begin
                ReferenceFieldLoc.SetRange(Required);
                // Step 3: Search for any field which is not multiline
                if not FindValidReferenceFieldWithinFilters(ReferenceFieldLoc, DocValuePar."Document No.", DocValuePar."Line No.", UseDocValuePar) then begin
                    if not ShowErrorPar then
                        exit(false);

                    if ReferenceFieldLoc.Code = '' then begin //Could'nt find a reference field at all
                        Error(C_NoNonMultiLineFieldExistsErrLoc, TemplateFieldVar."Template No.", TemplateFieldVar.Type::Line, TemplateFieldVar.FieldCaption("Multiline Field"));
                    end else begin //found reference field but without a valid
                        Error(C_NoNonMultilineFieldHasValueErrLoc, DocValuePar."Document No.");
                    end;
                end;
            end;
        end;

        TemplateFieldVar.Validate("Multiline Reference Field", ReferenceFieldLoc.Code);
        exit(true);
    end;

    [Scope('Internal')]
    procedure CheckIfReferenceFieldIsValidAndUpdateIt(var TemplateFieldVar: Record "CDC Template Field"; DocNoPar: Code[20])
    var
        ReferenceTemplateFieldLoc: Record "CDC Template Field";
    begin
        // Check if Reference Field is valid
        with TemplateFieldVar do begin
            if "Multiline Reference Field" <> '' then begin
                if ReferenceTemplateFieldLoc.Get("Template No.", Type, "Multiline Reference Field") then begin
                    if (ReferenceTemplateFieldLoc.Formula = '') and (ReferenceTemplateFieldLoc."Search for Value") and (not ReferenceTemplateFieldLoc."Multiline Field") then
                        exit; // Reference Field is still valid
                end;
            end;

            AutoAssignReferenceFieldWithUnkownDocValue(TemplateFieldVar, DocNoPar);
        end;
    end;

    local procedure FindValidReferenceFieldWithinFilters(var TemplateFieldVar: Record "CDC Template Field"; DocNoPar: Code[20]; DocLineNoPar: Integer; DocValueMustExistPar: Boolean): Boolean
    var
        DocValueLoc: Record "CDC Document Value";
    begin
        // No Document Value necessary? Take first template field within filters
        if not DocValueMustExistPar then begin
            exit(TemplateFieldVar.FindFirst);
        end;

        // Document Value necessary? Take first template field within filters which has a doc value in the wanted document line
        if not TemplateFieldVar.FindSet(false, false) then
            exit(false);

        repeat
            DocValueLoc.SetRange("Document No.", DocNoPar);
            DocValueLoc.SetRange("Is Value", true);
            DocValueLoc.SetRange(Code, TemplateFieldVar.Code);
            DocValueLoc.SetRange("Line No.", DocLineNoPar);
            if not DocValueLoc.IsEmpty then begin
                exit(true);
            end;
        until TemplateFieldVar.Next = 0;
    end;

    [Scope('Internal')]
    procedure ShowMultiLineWizard(TemplateFieldPar: Record "CDC Template Field"; DocValuePar: Record "CDC Document Value"; BelowMainLinePar: Boolean)
    var
        MultilinevarHeightWizardLoc: Page "KDC Multiline Wizard";
    begin
        MultilinevarHeightWizardLoc.SetParameter(TemplateFieldPar, DocValuePar, BelowMainLinePar);
        MultilinevarHeightWizardLoc.Run;
    end;

    local procedure UnassignMultiLineField(var TemplateFieldVar: Record "CDC Template Field")
    begin
        TemplateFieldVar.Validate("Multiline Field", false);
    end;

    [Scope('Internal')]
    procedure TryGetSeparateCaptionDocValueForMultilineField(DocValuePar: Record "CDC Document Value"; var CaptionDocValueVar: Record "CDC Document Value"): Boolean
    var
        IsHorizontalIntersectLoc: Boolean;
    begin
        if (DocValuePar.Type <> DocValuePar.Type::Line) or (not DocValuePar."Is Value") then
            exit(false);

        CaptionDocValueVar.Reset;
        CaptionDocValueVar.SetCurrentKey("Document No.", "Is Value", Type, "Page No.", "Line No.", Code);
        CaptionDocValueVar.SetRange("Document No.", DocValuePar."Document No.");
        CaptionDocValueVar.SetRange("Is Value", false);
        CaptionDocValueVar.SetRange(Type, CaptionDocValueVar.Type::Line);
        CaptionDocValueVar.SetRange("Line No.", 0);
        CaptionDocValueVar.SetRange(Code, DocValuePar.Code);
        if not CaptionDocValueVar.FindFirst then
            exit(false);

        if CaptionDocValueVar.Top + CaptionDocValueVar.Left = 0 then
            exit(false);

        exit(true);
    end;
}

