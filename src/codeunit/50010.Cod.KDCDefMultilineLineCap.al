codeunit 50010 "KDC Def.&Multiline - Line Cap."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw                  MultiLine Recognition:
    //                                      Object created

    Permissions = TableData "CDC Template Field" = rm;
    TableNo = "CDC Document";

    trigger OnRun()
    begin
        ExecuteRegularLineRecognition(Rec);
        ExecuteMultiLineRecognition(Rec);
    end;

    var
        WordsBuffer: Record "CDC Document Word" temporary;
        CurrDCDoc: Record "CDC Document";
        CurrDCPage: Record "CDC Document Page";
        CaptionBuffer: Record "CDC Template Field Caption" temporary;
        CaptureManagement: Codeunit "CDC Capture Management";
        LineHeight: Integer;

    local procedure ExecuteRegularLineRecognition(var DocumentVar: Record "CDC Document")
    var
        TempSavedMultiLineFieldsLoc: Record "CDC Template Field" temporary;
    begin
        HideMultiLineFieldsFromRecognition(DocumentVar."Template No.", TempSavedMultiLineFieldsLoc);
        CODEUNIT.Run(CODEUNIT::"CDC Purch./Sales - Line Capt.", DocumentVar);
        RestoreMultiLineFields(DocumentVar."Template No.", TempSavedMultiLineFieldsLoc);
    end;

    local procedure ExecuteMultiLineRecognition(var DocumentVar: Record "CDC Document")
    var
        TemplateFieldLoc: Record "CDC Template Field";
        TempDocLineLoc: Record "CDC Temp. Document Line" temporary;
        MissingAcrossPositionFieldValueBufferLoc: Record "CDC Document Value" temporary;
        MultilineRecognitionLibLoc: Codeunit "KDC Multiline Recognition Lib";
        RenumberingLinesIsNecessaryLoc: Boolean;
        WindowLoc: Dialog;
        C_ProgressBarLblLoc: Label 'Multiline Fields are read:\Line ##1## of ##2##';
        CounterLoc: Integer;
        NoOfLinesLoc: Integer;
        CurrentLineMissingRequiredAcrossPositionFieldLoc: Boolean;
        FieldFoundLoc: Boolean;
    begin
        // Check if multiline recognition is necessary
        if DocumentVar."File Type" <> DocumentVar."File Type"::OCR then
            exit;
        if not MultilineRecognitionLibLoc.MultilineRecognitionIsActive then
            exit;

        // Store/prepare parameters in global variables for easy access in subfunctions
        CurrDCDoc := DocumentVar;
        CurrDCPage.SetRange("Document No.", CurrDCDoc."No.");
        // Search for Multiline values per DC Line
        // Filter for relevant fields
        TemplateFieldLoc.SetRange(TemplateFieldLoc."Template No.", CurrDCDoc."Template No.");
        TemplateFieldLoc.SetRange(TemplateFieldLoc.Type, TemplateFieldLoc.Type::Line);
        TemplateFieldLoc.SetRange("HISMultiline Field", true);
        TemplateFieldLoc.SetRange(TemplateFieldLoc."Search for Value", true);

        if not TemplateFieldLoc.FINDSET(FALSE) then
            exit;
        // Create / Buffer Document Lines and Setup Data
        CurrDCDoc.BuildTempLinesTable(TempDocLineLoc);
        BufferCaptions(CurrDCDoc."Template No.");

        if not TempDocLineLoc.FINDSET(FALSE) then
            exit;

        CalcLineHeight;

        if GuiAllowed then begin
            NoOfLinesLoc := TempDocLineLoc.Count;
            WindowLoc.Open(C_ProgressBarLblLoc);
            WindowLoc.Update(2, NoOfLinesLoc);
        end;

        repeat
            if GuiAllowed then begin
                CounterLoc += 1;
                WindowLoc.Update(1, CounterLoc);
            end;
            // Initialize Variables
            GetDCPage(TempDocLineLoc."Page No.");
            CurrentLineMissingRequiredAcrossPositionFieldLoc := false;

            repeat
                // Search per Document Line
                TemplateFieldLoc.TestField("HISMultiline Reference Field");
                if TemplateFieldLoc."HISMultiline Variable Height" > TemplateFieldLoc."HISMultiline Variable Height"::" " then begin
                    // Process variable Height field
                    FieldFoundLoc := ProcessVariableHeightField(TemplateFieldLoc, TempDocLineLoc);
                    if (not FieldFoundLoc) and (TemplateFieldLoc."HISMultiline across Positions") then begin
                        CurrentLineMissingRequiredAcrossPositionFieldLoc := TemplateFieldLoc.Required;
                        StoreMissingAcrossPositionFieldValue(TempDocLineLoc."Line No.", TemplateFieldLoc.Code, TemplateFieldLoc."HISMultiline Variable Height" = TemplateFieldLoc."HISMultiline Variable Height"::"Above Main Line", MissingAcrossPositionFieldValueBufferLoc);
                    end;
                end else begin
                    // Process fixed Height field
                    ProcessFixedHeightField(TemplateFieldLoc, TempDocLineLoc);
                end;
            until TemplateFieldLoc.Next = 0;
            TemplateFieldLoc.Next(-2000000000);
            //Step back to the first template field to iterate again with the next document line
            // Check if all required fields exist, otherwise remove line. Lines with a missing AcrossPosition-Field are taken care of later so skip them at this point.
            if not CurrentLineMissingRequiredAcrossPositionFieldLoc then begin
                RemoveLineIfInvalid(TempDocLineLoc."Line No.", RenumberingLinesIsNecessaryLoc);
            end;
        until TempDocLineLoc.Next = 0;
        // Assign currently missing AcrossPosition-Fields by using the values of the other lines.
        // Also check if afterwards the modified lines contain all required fields
        AssignAllAcrossPositionFieldValueByOtherPositions(TempDocLineLoc, MissingAcrossPositionFieldValueBufferLoc, RenumberingLinesIsNecessaryLoc);

        if RenumberingLinesIsNecessaryLoc then begin
            RenumberLines;
        end;

        if GuiAllowed then begin
            WindowLoc.Close;
        end;
    end;

    local procedure ProcessVariableHeightField(TemplateFieldPar: Record "CDC Template Field"; var TempDocLineVar: Record "CDC Temp. Document Line" temporary): Boolean
    var
        ReferenceDocValueLoc: Record "CDC Document Value";
        TempDocLineLoc: Record "CDC Temp. Document Line" temporary;
        SearchHorizontalPosFromLoc: Integer;
        SearchHorizontalPosToLoc: Integer;
        LineVerticalPosLoc: Integer;
        LineHeightLoc: Integer;
        DirectionForwardLoc: Boolean;
        EndSearchLoc: Boolean;
    begin
        //Get Position of reference value of this line
        if not ReferenceDocValueLoc.Get(CurrDCDoc."No.", true, TemplateFieldPar."HISMultiline Reference Field", TempDocLineVar."Line No.") then
            exit(false);

        //Calculate horizontal borders of search area
        SearchHorizontalPosFromLoc := ReferenceDocValueLoc.Left + TemplateFieldPar."HISMultiline Offset Left";
        SearchHorizontalPosToLoc := ReferenceDocValueLoc.Left + TemplateFieldPar."HISMultiline Offset Right";

        //Calculate vertical position of line
        DirectionForwardLoc := TemplateFieldPar."HISMultiline Variable Height" = TemplateFieldPar."HISMultiline Variable Height"::"Below Main Line";

        GetDCPage(TempDocLineVar."Page No.");
        GetDocLineVerticalPosition(CurrDCDoc."Template No.", CurrDCDoc."No.", TempDocLineVar."Line No.", CurrDCPage."Page No.", LineVerticalPosLoc, LineHeightLoc, DirectionForwardLoc);

        if (LineHeight <> 0) and (LineHeight < LineHeightLoc) then begin
            LineHeightLoc := LineHeight;
        end;

        if (LineVerticalPosLoc = 0) or (LineHeightLoc = 0) then
            exit(false);

        //Search on original page
        if SearchVariableHeightFieldFromPos(TemplateFieldPar, TempDocLineVar, SearchHorizontalPosFromLoc, SearchHorizontalPosToLoc, LineVerticalPosLoc, LineHeightLoc, DirectionForwardLoc, EndSearchLoc) then
            exit(true);
        if EndSearchLoc then
            exit(false);

        //Continue search on next page
        repeat
            if DirectionForwardLoc then begin
                if CurrDCPage.Next = 0 then
                    exit(false);
                LineVerticalPosLoc := 0; //Start from top of the page
            end else begin
                if CurrDCPage.Next(-1) = 0 then
                    exit(false);
                LineVerticalPosLoc := CurrDCPage.Height; //Start from bottom of the page
            end;
            TempDocLineLoc.Copy(TempDocLineVar, true);
            TempDocLineLoc."Page No." := CurrDCPage."Page No.";
            TempDocLineLoc.Modify(false);
            if SearchVariableHeightFieldFromPos(TemplateFieldPar, TempDocLineLoc, SearchHorizontalPosFromLoc, SearchHorizontalPosToLoc, LineVerticalPosLoc, LineHeightLoc, DirectionForwardLoc, EndSearchLoc) then begin
                exit(true);
            end;
        until EndSearchLoc;

        exit(false);
    end;

    local procedure GetDocLineVerticalPosition(TemplateNoPar: Code[20]; DCDocNoPar: Code[20]; LineNoPar: Integer; PageNoPar: Integer; var LineVerticalPosVar: Integer; var LineHeightVar: Integer; ReturnBottomHeightLoc: Boolean)
    var
        TemplateFieldLoc: Record "CDC Template Field";
        DocValueLoc: Record "CDC Document Value";
    begin
        LineVerticalPosVar := 0;
        LineHeightVar := 0;

        TemplateFieldLoc.SetRange("Template No.", TemplateNoPar);
        TemplateFieldLoc.SetRange(Type, TemplateFieldLoc.Type::Line);
        TemplateFieldLoc.SetRange("HISMultiline Field", false);
        TemplateFieldLoc.SetRange("Search for Value", true);
        TemplateFieldLoc.SetRange(Required, true);

        if not TemplateFieldLoc.FINDSET(FALSE) then begin
            TemplateFieldLoc.SetRange(Required);
            if not TemplateFieldLoc.FINDSET(FALSE) then
                exit;
        end;
        repeat
            if DocValueLoc.Get(DCDocNoPar, true, TemplateFieldLoc.Code, LineNoPar) then begin
                if DocValueLoc."Page No." = PageNoPar then begin
                    if ReturnBottomHeightLoc then begin
                        LineVerticalPosVar := DocValueLoc.Bottom;
                    end else begin
                        LineVerticalPosVar := DocValueLoc.Top;
                    end;
                    LineHeightVar := DocValueLoc.Bottom - DocValueLoc.Top;
                end;
                exit;
            end;
        until TemplateFieldLoc.Next = 0;
    end;

    local procedure SearchVariableHeightFieldFromPos(TemplateFieldPar: Record "CDC Template Field"; var TempDocLineVar: Record "CDC Temp. Document Line" temporary; SearchHorizontalPosFromPar: Integer; SearchHorizontalPosToPar: Integer; LineVerticalPosPar: Integer; LineHeightPar: Integer; DirectionForwardPar: Boolean; var EndSearchVar: Boolean): Boolean
    var
        DCPageLoc: Record "CDC Document Page";
        CurrSearchHeightLoc: Integer;
        SearchVerticalPosFromLoc: Integer;
        SearchVerticalPosToLoc: Integer;
        NewBottomLoc: Integer;
    begin
        //Calculate vertical borders of search area
        DCPageLoc := CurrDCPage;

        if DirectionForwardPar then begin
            SearchVerticalPosFromLoc := LineVerticalPosPar;
            SearchVerticalPosToLoc := GetDocLineNeighborVerticalPosition(TempDocLineVar, true, EndSearchVar);
        end else begin
            SearchVerticalPosFromLoc := GetDocLineNeighborVerticalPosition(TempDocLineVar, false, EndSearchVar);
            SearchVerticalPosToLoc := LineVerticalPosPar;
        end;

        CurrDCPage := DCPageLoc;
        BufferWordsForPage(CurrDCPage);

        //Search Line per Line
        if DirectionForwardPar then begin //search downwards
            CurrSearchHeightLoc := SearchVerticalPosFromLoc;
            NewBottomLoc := CurrSearchHeightLoc;
            while (CurrSearchHeightLoc <= SearchVerticalPosToLoc) do begin
                if CaptureValue(TemplateFieldPar, TempDocLineVar."Line No.", CurrSearchHeightLoc, SearchHorizontalPosFromPar, CurrSearchHeightLoc + LineHeightPar, SearchHorizontalPosToPar) then
                    exit(true); //Found a value

                GetNextBottom(CurrDCPage, NewBottomLoc, LineHeightPar, SearchHorizontalPosFromPar, SearchHorizontalPosToPar);
                CurrSearchHeightLoc := NewBottomLoc - LineHeightPar;
            end;
        end else begin //search upwards
            CurrSearchHeightLoc := SearchVerticalPosToLoc - LineHeightPar;
            while (CurrSearchHeightLoc >= SearchVerticalPosFromLoc) do begin
                if CaptureValue(TemplateFieldPar, TempDocLineVar."Line No.", CurrSearchHeightLoc, SearchHorizontalPosFromPar, CurrSearchHeightLoc + LineHeightPar, SearchHorizontalPosToPar) then
                    exit(true); //Found a value

                GetNextTop(CurrDCPage, CurrSearchHeightLoc, LineHeightPar, SearchHorizontalPosFromPar, SearchHorizontalPosToPar);
            end;
        end;

        exit(false);
    end;

    local procedure GetDocLineNeighborVerticalPosition(var TempDocLineVar: Record "CDC Temp. Document Line" temporary; SearchForwardPar: Boolean; var EndSearchVar: Boolean): Integer
    var
        LineVerticalPosLoc: Integer;
        LineHeightLoc: Integer;
        CurrTempDocLineLoc: Record "CDC Temp. Document Line" temporary;
    begin
        CurrTempDocLineLoc := TempDocLineVar;

        if SearchForwardPar then begin
            if TempDocLineVar.Next(1) = 0 then begin // last line in the whole document -> search till the end of the page
                GetDCPage(TempDocLineVar."Page No.");
                EndSearchVar := CurrDCDoc."No. of Pages" = CurrDCPage."Page No.";
                exit(CurrDCPage.Height);
            end else begin //there's another line
                TempDocLineVar := CurrTempDocLineLoc;
                GetDocLineVerticalPosition(TempDocLineVar."Template No.", TempDocLineVar."Document No.", TempDocLineVar."Line No." + 1, TempDocLineVar."Page No.", LineVerticalPosLoc, LineHeightLoc, true);
                if LineVerticalPosLoc = 0 then begin //last line on the page
                    GetDCPage(TempDocLineVar."Page No.");
                    EndSearchVar := false; //Should continue search on next page
                    exit(CurrDCPage.Height);
                end else begin // next line is the border
                    EndSearchVar := true;
                    exit(LineVerticalPosLoc);
                end;
            end;
        end else begin //Backwards
            if TempDocLineVar.Next(-1) = 0 then begin // first line in the whole document -> search from the start of the page
                EndSearchVar := TempDocLineVar."Page No." = 1;
                exit(0);
            end else begin //there's another line
                TempDocLineVar := CurrTempDocLineLoc;
                GetDocLineVerticalPosition(TempDocLineVar."Template No.", TempDocLineVar."Document No.", TempDocLineVar."Line No." - 1, TempDocLineVar."Page No.", LineVerticalPosLoc, LineHeightLoc, false);
                if LineVerticalPosLoc = 0 then begin //first line on the page
                    EndSearchVar := false; //Should continue search on previous page
                    exit(0);
                end else begin // previous line is the border
                    EndSearchVar := true;
                    exit(LineVerticalPosLoc + LineHeightLoc);
                end;
            end;
        end;
    end;

    local procedure ProcessFixedHeightField(TemplateFieldPar: Record "CDC Template Field"; var TempDocLineVar: Record "CDC Temp. Document Line" temporary): Boolean
    var
        ReferenceFieldLoc: Record "CDC Template Field";
        DocValueLoc: Record "CDC Document Value";
    begin
        ReferenceFieldLoc.Get(CurrDCDoc."Template No.", ReferenceFieldLoc.Type::Line, TemplateFieldPar."HISMultiline Reference Field");
        GetDCPage(TempDocLineVar."Page No.");
        CaptureManagement.GetFieldValue(CurrDCDoc, ReferenceFieldLoc, TempDocLineVar."Line No.", DocValueLoc);

        if (TemplateFieldPar."HISMultiline Variable Height" <> TemplateFieldPar."HISMultiline Variable Height"::" ") and
          TemplateFieldPar."HISMultiline has separate Caption"
        then begin
            DocValueLoc.Top += TemplateFieldPar."HISMultiline Caption Offset Top";
            DocValueLoc.Bottom += TemplateFieldPar."HISMultiline Caption Offset Botm.";
            DocValueLoc.Left += TemplateFieldPar."HISMultiline Caption Offset Left";
            DocValueLoc.Right += TemplateFieldPar."HISMultiline Caption Offset Right";
        end;

        exit(CaptureValue(TemplateFieldPar, TempDocLineVar."Line No.",
          DocValueLoc.Top + TemplateFieldPar."HISMultiline Offset Top",
          DocValueLoc.Left + TemplateFieldPar."HISMultiline Offset Left",
          DocValueLoc.Top + TemplateFieldPar."HISMultiline Offset Bottom",
          DocValueLoc.Left + TemplateFieldPar."HISMultiline Offset Right"));
    end;

    local procedure CaptureValue(MultiLineFieldPar: Record "CDC Template Field"; LineNoPar: Integer; TopPar: Integer; LeftPar: Integer; BottomPar: Integer; RightPar: Integer): Boolean
    var
        ValueLoc: Record "CDC Document Value";
        FoundCaptionStringLoc: Text;
    begin
        //If we use separate captions, then find caption first and take caption-offset from there
        if MultiLineFieldPar."HISMultiline has separate Caption" then begin
            FoundCaptionStringLoc := CaptureManagement.CaptureFromPos2(CurrDCPage, MultiLineFieldPar, false, true, true, false,
              TopPar, LeftPar, BottomPar, RightPar);
            if not IsValidCaption(MultiLineFieldPar.Code, FoundCaptionStringLoc) then
                exit(false);

            TopPar := BottomPar + MultiLineFieldPar."HISMultiline Caption Offset Top"; // Offset is calced by the bottom-right corner of the caption
            BottomPar := BottomPar + MultiLineFieldPar."HISMultiline Caption Offset Botm.";
            LeftPar := RightPar + MultiLineFieldPar."HISMultiline Caption Offset Left";
            RightPar := RightPar + MultiLineFieldPar."HISMultiline Caption Offset Right";
        end;

        //Try to capture value and check if it is valid
        if CaptureManagement.CaptureFromPos(CurrDCPage, MultiLineFieldPar, LineNoPar, true, TopPar, LeftPar, BottomPar, RightPar, ValueLoc) <> '' then begin
            if ValueLoc.Find('=') then begin
                //Valid Value found
                if ValueLoc."Is Valid" then
                    exit(true);

                //No valid Value found, so clean up and cancel
                ValueLoc.Delete(true);
                exit(false);
            end;

            exit(false); // No value found at all
        end;

        //No valid Value found, so clean up and cancel
        if ValueLoc.Find('=') then begin
            ValueLoc.Delete(true);
        end;
        exit(false);
    end;

    local procedure RemoveLineIfInvalid(LineNoPar: Integer; var RenumberingLinesIsNecessaryVar: Boolean): Boolean
    var
        ValueLoc: Record "CDC Document Value";
        PurchSalesLineCaptureLoc: Codeunit "CDC Purch./Sales - Line Capt.";
    begin
        if not IsLineFieldsValid(CurrDCDoc, LineNoPar) then begin
            ValueLoc.SetRange("Document No.", CurrDCDoc."No.");
            ValueLoc.SetRange("Line No.", LineNoPar);
            ValueLoc.DeleteAll(true);
            RenumberingLinesIsNecessaryVar := true;
        end;
    end;

    local procedure RenumberLines()
    var
        ValueLoc: Record "CDC Document Value";
        Value2Loc: Record "CDC Document Value";
        PrevValueLoc: Record "CDC Document Value";
        iLoc: Integer;
    begin
        ValueLoc.SetCurrentKey("Document No.", "Is Value", Type, "Line No.");

        ValueLoc.SetRange("Document No.", CurrDCDoc."No.");
        ValueLoc.SetRange("Is Value", true);
        ValueLoc.SetRange(Type, ValueLoc.Type::Line);

        if ValueLoc.FINDSET(TRUE) then begin
            repeat
                if ValueLoc."Line No." <> PrevValueLoc."Line No." then
                    iLoc := iLoc + 1;

                if (ValueLoc."Line No." <> iLoc) then begin
                    Value2Loc := ValueLoc;
                    Value2Loc."Line No." := iLoc;
                    Value2Loc.Insert(false);
                    ValueLoc.Delete(false);
                end;
                PrevValueLoc := ValueLoc;
            until ValueLoc.Next = 0;
        end;
    end;

    local procedure GetDCPage(PageNoPar: Integer)
    begin
        if CurrDCPage."Page No." <> PageNoPar then begin
            CurrDCPage.Get(CurrDCDoc."No.", PageNoPar);
        end;
    end;

    local procedure BufferCaptions(TemplateCodePar: Code[20])
    var
        CaptionLoc: Record "CDC Template Field Caption";
    begin
        CaptionLoc.SetRange("Template No.", TemplateCodePar);
        CaptionLoc.SetRange(Type, CaptionLoc.Type::Line);
        if CaptionLoc.FINDSET(FALSE) then begin
            repeat
                CaptionBuffer := CaptionLoc;
                CaptionBuffer.Insert(false);
            until CaptionLoc.Next = 0;
        end;
    end;

    local procedure IsValidCaption(TemplateFieldCodePar: Code[20]; TextPar: Text): Boolean
    begin
        if TextPar = '' then
            exit(false);

        TextPar := CopyStr(TextPar, 1, MaxStrLen(CaptionBuffer.Caption));

        // Check if Textpar is a valid caption or a part of one
        CaptionBuffer.SetRange(Code, TemplateFieldCodePar);
        CaptionBuffer.SetFilter(Caption, '%1', '@*' + TextPar + '*');
        if not CaptionBuffer.IsEmpty then
            exit(true);

        // Check if TextPar contains the caption
        CaptionBuffer.SetRange(Caption);
        if not CaptionBuffer.FINDSET(FALSE) then
            exit(false);

        TextPar := UpperCase(TextPar);
        repeat
            if StrPos(TextPar, UpperCase(CaptionBuffer.Caption)) > 0 then
                exit(true);
        until CaptionBuffer.Next = 0;

        exit(false);
    end;

    local procedure CalcLineHeight()
    var
        DocValueLoc: Record "CDC Document Value";
        DocWordLoc: Record "CDC Document Word";
    begin
        LineHeight := 0;
        DocValueLoc.SetRange("Document No.", CurrDCDoc."No.");
        DocValueLoc.SetRange("Is Value", true);
        DocValueLoc.SetFilter("Line No.", '<>%1', 0);
        if not DocValueLoc.Find('-') then
            exit;

        DocWordLoc.SetCurrentKey("Document No.", "Page No.", Top, Left);
        DocWordLoc.SetRange("Document No.", CurrDCDoc."No.");

        repeat
            DocWordLoc.SetRange("Page No.", DocValueLoc."Page No.");
            DocWordLoc.SetFilter(Top, '>%1', DocValueLoc.Top);
            DocWordLoc.SetFilter(Left, '>%1', DocValueLoc.Left);

            if DocWordLoc.FindFirst then begin
                LineHeight := DocWordLoc.Bottom - DocWordLoc.Top;
                if LineHeight < 0 then begin
                    LineHeight := 0;
                end;
                exit;
            end;
        until DocValueLoc.Next = 0;
    end;

    local procedure HideMultiLineFieldsFromRecognition(TemplateNoPar: Code[20]; var TempSavedMultiLineFieldsVar: Record "CDC Template Field" temporary)
    var
        TemplateFieldLoc: Record "CDC Template Field";
    begin
        // We don't want DC to consider multiline fields within the regular line capturing.
        // This would lead to two problems:
        // - DC would try to capture values for multi line fields with the "normal" form of line recognition. This could severly interfere with the non-multiline fields and therefore leading to lines not being captured correctly
        // - Required multiline fields would already be checked for values after the normal line recognition. This would of course always fail
        // In order to avoid these problems without having to make code changes to the DC-Standard we "hide" the multiline fields here by changing the relevant table fields and restoring their values after the
        // normal line recognition was exectued.
        // Yes, that's not the most beautiful way to achive this, but it's the way with the least code customizations within DC objects ;-)
        TemplateFieldLoc.SetRange("Template No.", TemplateNoPar);
        TemplateFieldLoc.SetRange(Type, TemplateFieldLoc.Type::Line);
        TemplateFieldLoc.SetRange("HISMultiline Field", true);
        if not TemplateFieldLoc.FINDSET(FALSE) then
            exit;

        repeat
            TempSavedMultiLineFieldsVar := TemplateFieldLoc;
            TempSavedMultiLineFieldsVar.Insert(false);
        until TemplateFieldLoc.Next = 0;

        TemplateFieldLoc.ModifyAll("Search for Value", false, false);
        TemplateFieldLoc.ModifyAll(Required, false, false);
    end;

    local procedure RestoreMultiLineFields(TemplateNoPar: Code[20]; var TempSavedMultiLineFieldsVar: Record "CDC Template Field" temporary)
    var
        TemplateFieldLoc: Record "CDC Template Field";
    begin
        if not TempSavedMultiLineFieldsVar.FINDSET(FALSE) then
            exit;

        repeat
            TemplateFieldLoc := TempSavedMultiLineFieldsVar;
            TemplateFieldLoc.Find('=');

            if (TemplateFieldLoc."Search for Value" <> TempSavedMultiLineFieldsVar."Search for Value") or
              (TemplateFieldLoc.Required <> TempSavedMultiLineFieldsVar.Required)
            then begin
                TemplateFieldLoc."Search for Value" := TempSavedMultiLineFieldsVar."Search for Value";
                TemplateFieldLoc.Required := TempSavedMultiLineFieldsVar.Required;
                TemplateFieldLoc.Modify(false);
            end;
        until TempSavedMultiLineFieldsVar.Next = 0;
    end;

    local procedure AssignAllAcrossPositionFieldValueByOtherPositions(var TempDocLineVar: Record "CDC Temp. Document Line" temporary; var MissingAcrossPositionFieldValueBufferVar: Record "CDC Document Value" temporary; var RenumberingLinesIsNecessaryVar: Boolean)
    begin
        if not MissingAcrossPositionFieldValueBufferVar.FINDSET(FALSE) then
            exit;

        TempDocLineVar.ClearMarks;
        repeat
            AssignSingleAcrossPositionFieldValueByOtherPositions(MissingAcrossPositionFieldValueBufferVar."Line No.", MissingAcrossPositionFieldValueBufferVar.Code, MissingAcrossPositionFieldValueBufferVar."Is Valid");

            // Mark Temp Doc Line to look afterwards if all required fields are filled
            TempDocLineVar.Get(CurrDCDoc."No.", MissingAcrossPositionFieldValueBufferVar."Line No.");
            TempDocLineVar.Mark(true);
        until MissingAcrossPositionFieldValueBufferVar.Next = 0;

        // Now check if all modified temp doc lines now have their required fields
        TempDocLineVar.MarkedOnly(true);
        TempDocLineVar.FINDSET(FALSE);
        repeat
            RemoveLineIfInvalid(TempDocLineVar."Line No.", RenumberingLinesIsNecessaryVar);
        until TempDocLineVar.Next = 0;
    end;

    local procedure AssignSingleAcrossPositionFieldValueByOtherPositions(LineNoPar: Integer; TemplateFieldCodePar: Code[20]; SearchUpwardsPar: Boolean)
    var
        DocumentValueLoc: Record "CDC Document Value";
    begin
        if (LineNoPar = 1) and SearchUpwardsPar then
            exit;

        // Search within other positions for a fitting value
        DocumentValueLoc.SetCurrentKey("Document No.", "Is Value", Code, "Line No.");
        DocumentValueLoc.SetRange("Document No.", CurrDCDoc."No.");
        DocumentValueLoc.SetRange("Is Value", true);
        DocumentValueLoc.SetRange(Code, TemplateFieldCodePar);
        DocumentValueLoc.SetRange("Is Valid", true);

        if SearchUpwardsPar then begin
            DocumentValueLoc.SetRange("Line No.", 1, LineNoPar - 1);
            if not DocumentValueLoc.FindLast then
                exit;
        end else begin
            DocumentValueLoc.SetFilter("Line No.", '>%1', LineNoPar);
            if not DocumentValueLoc.FindFirst then
                exit;
        end;

        // Found fitting value, so assign a copy of it to the current line
        DocumentValueLoc."Line No." := LineNoPar;
        DocumentValueLoc."Updated By User" := false;
        DocumentValueLoc.Insert(true);
    end;

    local procedure StoreMissingAcrossPositionFieldValue(LineNoPar: Integer; TemplateFieldCodePar: Code[20]; SearchUpwardsPar: Boolean; var MissingAcrossPositionFieldValueBufferVar: Record "CDC Document Value" temporary)
    begin
        MissingAcrossPositionFieldValueBufferVar.Init;
        MissingAcrossPositionFieldValueBufferVar."Line No." := LineNoPar;
        MissingAcrossPositionFieldValueBufferVar.Type := MissingAcrossPositionFieldValueBufferVar.Type::Line;
        MissingAcrossPositionFieldValueBufferVar.Code := TemplateFieldCodePar;
        // "Abuse" the field "Is Valid" to store whether to later search this field value before/after the current line
        MissingAcrossPositionFieldValueBufferVar."Is Valid" := SearchUpwardsPar;
        MissingAcrossPositionFieldValueBufferVar.Insert(false);
    end;

    local procedure BufferWordsForPage(var "Page": Record "CDC Document Page")
    var
        WordsLoc: Record "CDC Document Word";
    begin
        WordsBuffer.Reset;
        WordsBuffer.SetRange("Document No.", Page."Document No.");
        WordsBuffer.SetRange("Page No.", Page."Page No.");
        if not WordsBuffer.IsEmpty then
            exit;

        WordsLoc.SetRange("Document No.", Page."Document No.");
        WordsLoc.SetRange("Page No.", Page."Page No.");
        if not WordsLoc.FINDSET(FALSE) then
            exit;

        repeat
            WordsBuffer := WordsLoc;
            WordsBuffer.Insert(false);
        until WordsLoc.Next = 0;
    end;

    local procedure GetNextBottom(var "Page": Record "CDC Document Page"; var Bottom: Integer; var Height: Integer; var MinLeft: Integer; var MaxRight: Integer): Boolean
    begin
        // This function is based on the codeunit::"CDC Capture Engine", Function "GetNextBottom".
        // We use our own function since we also need a "GetNextTop"-Function which doesn't exist in DC-Standard.
        // As we need to buffer the words for GetNextTop in our own codeunit here it would be bad for performance if we would use the Codeunit "CDC Capture Engine"
        // for it's function GetNextBottom as this would lead to buffering the words in both codeunits.
        WordsBuffer.Reset;
        WordsBuffer.SetCurrentKey("Document No.", "Page No.", Bottom);
        WordsBuffer.SetRange("Document No.", Page."Document No.");
        WordsBuffer.SetRange("Page No.", Page."Page No.");
        WordsBuffer.SetFilter(Bottom, '>%1', Bottom);
        WordsBuffer.SetFilter(Left, '>=%1', MinLeft);
        WordsBuffer.SetFilter(Right, '<=%1', MaxRight);
        if WordsBuffer.FindFirst then begin
            Bottom := WordsBuffer.Bottom;
            Height := Round(WordsBuffer.Bottom - WordsBuffer.Top, 1);
            exit(true);
        end else begin
            Bottom := 99999;
            exit(false);
        end;
    end;

    local procedure GetNextTop(var "Page": Record "CDC Document Page"; var Top: Integer; var Height: Integer; var MinLeft: Integer; var MaxRight: Integer): Boolean
    begin
        WordsBuffer.Reset;
        WordsBuffer.SetCurrentKey("Document No.", "Page No.", Top, Left);
        WordsBuffer.SetRange("Document No.", Page."Document No.");
        WordsBuffer.SetRange("Page No.", Page."Page No.");
        WordsBuffer.SetFilter(Top, '<%1', Top);
        WordsBuffer.SetFilter(Left, '>=%1', MinLeft);
        WordsBuffer.SetFilter(Right, '<=%1', MaxRight);
        if WordsBuffer.FindLast then begin
            Top := WordsBuffer.Top;
            Height := Round(WordsBuffer.Bottom - WordsBuffer.Top, 1);
            exit(true);
        end else begin
            Top := -1;
            exit(false);
        end;
    end;

    internal procedure IsLineFieldsValid(Document: Record "CDC Document"; LineNo: Integer): Boolean
    var
        "Field": Record "CDC Template Field";
        Value: Record "CDC Document Value";
        CDCCaptureManagement: Codeunit "CDC Capture Management";
    begin
        Field.SetRange("Template No.", Document."Template No.");
        Field.SetRange(Type, Field.Type::Line);
        if Field.Find('-') then
            repeat
                if not CDCCaptureManagement.IsValidValue(Field, Document."No.", LineNo) then begin
                    if (Field."Data Type" = Field."Data Type"::Number) and (not Field.Required) then begin
                        if Value.Get(Document."No.", true, Field.Code, LineNo) then
                            if CDCCaptureManagement.ParseNumber(Field, Value."Value (Text)", Value."Value (Decimal)") then
                                exit(false);
                    end else
                        exit(false);
                end;
            until Field.Next = 0;

        exit(true);
    end;
}

