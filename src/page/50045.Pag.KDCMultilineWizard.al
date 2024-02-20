page 50045 "HISKDC Multiline Wizard"
{/*
// ToDo : Check if Object still needed
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw                  MultiLine Recognition:
    //                                      Object created

    Caption = 'Assistant for multiline Fields';
    PageType = NavigatePage;

    layout
    {
        area(content)
        {
            group(Step1)
            {
                Visible = CurrentStep = 1;
                group(Control50003)
                {
                    InstructionalText = 'This assistent helps with setting up mulitline fields.';
                    ShowCaption = false;
                }
                group(Control50002)
                {
                    InstructionalText = 'First assign the type of the multiline field:';
                    ShowCaption = false;
                }
                group(Control50004)
                {
                    InstructionalText = 'Is the field located always on the same spot within a position of the document? E.g. always in the second line of each position?';
                    ShowCaption = false;
                    field(FixedHeight; FixedHeight)
                    {
                        Caption = 'Fixed position:';
                    }
                    field(ShowExampleStep1; C_ShowExampleLbl)
                    {
                        Editable = false;
                        ShowCaption = false;

                        trigger OnDrillDown()
                        var
                            MultilineRecognitionLibLoc: Codeunit "KDC Multiline Recognition Lib";
                        begin
                            MultilineRecognitionLibLoc.ShowWizardExamples(1);
                        end;
                    }
                }
            }
            group(Step2)
            {
                Visible = CurrentStep = 2;
                group(Control1000000016)
                {
                    InstructionalText = 'If the searched value is not always located on the same spot NAV searches the document systematically for this value. In order to prevent assigning wrong values rules are necessary to identify the correct ones.';
                    ShowCaption = false;
                }
                group(Control1000000019)
                {
                    InstructionalText = ' ';
                    ShowCaption = false;
                }
                group(Control1000000017)
                {
                    InstructionalText = 'Do the values contain a caption with witch they can be identified e.g. "Shipment Date: ..."?';
                    ShowCaption = false;
                }
                field(ContainsCaption; ContainsCaption)
                {
                    Caption = 'Contains caption';
                }
                field(NewCaption; NewCaption)
                {
                    Caption = 'Caption';
                    Editable = ContainsCaption;
                }
                field(ShowExampleStep2; C_ShowExampleLbl)
                {
                    Editable = false;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    var
                        MultilineRecognitionLibLoc: Codeunit "KDC Multiline Recognition Lib";
                    begin
                        MultilineRecognitionLibLoc.ShowWizardExamples(2);
                    end;
                }
            }
            group(Step3)
            {
                InstructionalText = 'Can the correct values be identified by their format?';
                Visible = CurrentStep = 3;
                field(ContainsRule; ContainsRule)
                {
                    Caption = 'Certain format exists';
                }
                field(NewRule; NewRule)
                {
                    Caption = 'Rule';
                    Editable = ContainsRule;
                }
                field(ShowExampleStep3; C_ShowExampleLbl)
                {
                    Editable = false;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    var
                        MultilineRecognitionLibLoc: Codeunit "KDC Multiline Recognition Lib";
                    begin
                        MultilineRecognitionLibLoc.ShowWizardExamples(3);
                    end;
                }
            }
            group(Step4)
            {
                InstructionalText = 'Is the field located on each single position of the document or across multiple positions e.g. a common order no. for multiple positions of a collective invoice?';
                Visible = CurrentStep = 4;
                field(AcrossPositions; AcrossPositions)
                {
                    Caption = 'Across positions:';
                }
                field(ShowExampleStep4; C_ShowExampleLbl)
                {
                    Editable = false;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    var
                        MultilineRecognitionLibLoc: Codeunit "KDC Multiline Recognition Lib";
                    begin
                        MultilineRecognitionLibLoc.ShowWizardExamples(4);
                    end;
                }
            }
            group("Step5 - Finished")
            {
                Caption = 'Finished';
                InstructionalText = 'All necessary Information has been assigned. Select Finish to assign the field with the given data as multiline.';
                Visible = CurrentStep = 5;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Back)
            {
                Caption = 'Back';
                Enabled = CurrentStep > 1;
                Image = PreviousRecord;
                InFooterBar = true;

                trigger OnAction()
                begin
                    TakeStep(false);
                end;
            }
            action("Next")
            {
                Caption = 'Next';
                Enabled = CurrentStep < 5;
                Image = NextRecord;
                InFooterBar = true;

                trigger OnAction()
                begin
                    TakeStep(true);
                end;
            }
            action(Finished)
            {
                Caption = 'Finish';
                Enabled = CurrentStep > 4;
                Image = Approve;
                InFooterBar = true;

                trigger OnAction()
                begin
                    Save;
                    CurrPage.Close;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        InitPage;
    end;

    var
        TemplateField: Record "CDC Template Field";
        DocValue: Record "CDC Document Value";
        SeparateCaptionDocValue: Record "CDC Document Value";
        SeparateCaptionExists: Boolean;
        CurrentStep: Integer;
        ContainsCaption: Boolean;
        NewCaption: Text[249];
        ContainsRule: Boolean;
        NewRule: Text[250];
        FixedHeight: Boolean;
        IsBelowMainLine: Boolean;
        AcrossPositions: Boolean;
        C_ShowExampleLbl: Label 'Show Examples';

    internal procedure SetParameter(TemplateFieldPar: Record "CDC Template Field"; DocValuePar: Record "CDC Document Value"; IsBelowMainLinePar: Boolean)
    begin
        TemplateField := TemplateFieldPar;
        DocValue := DocValuePar;
        IsBelowMainLine := IsBelowMainLinePar;
    end;

    local procedure InitPage()
    var
        MultilineRecognitionMgtLoc: Codeunit "KDC Multiline Recognition Mgt";
        RegExManagementLoc: Codeunit "CDC RegEx Management";
    begin
        SetCurrentStep(1);
        SeparateCaptionExists := MultilineRecognitionMgtLoc.TryGetSeparateCaptionDocValueForMultilineField(DocValue, SeparateCaptionDocValue);

        if SeparateCaptionExists then begin
            NewCaption := CopyStr(TryFindCaptionFromCaptionRecord, 1, MaxStrLen(NewCaption));
        end;

        if TemplateField."Data Type" = TemplateField."Data Type"::Text then begin
            NewRule := RegExManagementLoc.BuildPattern(DocValue."Value (Text)");
        end;

        ContainsCaption := NewCaption <> '';
    end;

    local procedure TakeStep(ForwardPar: Boolean)
    begin
        if ForwardPar then begin
            case true of
                CurrentStep = 1:
                    begin
                        if FixedHeight then begin //other steps are not necessary in this case
                            SetCurrentStep(5);
                        end else begin
                            if SeparateCaptionExists or (TemplateField."Data Type" = TemplateField."Data Type"::Text) then begin //Can have Caption
                                SetCurrentStep(2);
                            end else begin
                                SetCurrentStep(3);
                            end;
                        end;
                    end;
                CurrentStep = 2:
                    begin
                        if (ContainsCaption and (NewCaption <> '')) then begin //Then we don't need step3
                            SetCurrentStep(4);
                        end else begin
                            SetCurrentStep(3);
                        end;
                    end;
                CurrentStep = 3:
                    begin
                        SetCurrentStep(4);
                    end;
                CurrentStep = 4:
                    begin
                        SetCurrentStep(5);
                    end;
            end;
        end else begin //backward
            case true of
                CurrentStep = 1:
                    begin
                        exit;
                    end;
                CurrentStep = 4:
                    begin
                        if (not ContainsRule or (NewRule = '')) and (ContainsCaption and (NewCaption <> '')) then begin
                            SetCurrentStep(2);
                        end else begin
                            SetCurrentStep(3);
                        end;
                    end;
                CurrentStep = 3:
                    begin
                        if SeparateCaptionExists or (TemplateField."Data Type" = TemplateField."Data Type"::Text) then begin //Can have caption
                            SetCurrentStep(2);
                        end else begin
                            SetCurrentStep(1);
                        end;
                    end;
                CurrentStep > 4:
                    begin
                        if FixedHeight then begin
                            SetCurrentStep(1);
                        end else begin
                            SetCurrentStep(4);
                        end;
                    end;
                else begin
                    SetCurrentStep(CurrentStep - 1);
                end;
            end;
        end;
    end;

    local procedure SetCurrentStep(NewStepPar: Integer)
    begin
        CurrentStep := NewStepPar;
    end;

    local procedure _CaptionSearch_()
    begin
    end;

    local procedure TryFindCaptionFromText(TextPar: Text): Text
    var
        SplitPosLoc: Integer;
    begin
        if TextPar = '' then
            exit('');

        //Try to split via ':'
        if StrPos(TextPar, ':') > 0 then begin
            exit(CopyStr(TextPar, 1, StrPos(TextPar, ':')));
        end;

        //Try to split by separator and see if left side contains no numbers while the right side does
        SplitPosLoc := FindSplitPosition(TextPar, true, false);
        if SplitPosLoc = FindSplitPosition(TextPar, false, false) then begin
            exit(CopyStr(TextPar, 1, SplitPosLoc - 1));
        end;

        //Try to split without separator and see if left side contains no numbers while the right side does
        SplitPosLoc := FindSplitPosition(TextPar, true, true);
        if SplitPosLoc = FindSplitPosition(TextPar, false, true) - 1 then begin
            exit(CopyStr(TextPar, 1, SplitPosLoc));
        end;

        exit('');
    end;

    local procedure TryFindCaptionFromCaptionRecord(): Text
    var
        CaptionLoc: Record "CDC Template Field Caption";
    begin
        CaptionLoc.SetRange("Template No.", TemplateField."Template No.");
        CaptionLoc.SetRange(Type, CaptionLoc.Type::Line);
        CaptionLoc.SetRange(Code, TemplateField.Code);
        if CaptionLoc.FindFirst then
            exit(CaptionLoc.Caption);
        exit('');
    end;

    local procedure CharIsNumber(CharPar: Char): Boolean
    begin
        exit(CharPar in ['0', '1' .. '9']);
    end;

    local procedure CharIsLetter(CharPar: Char): Boolean
    begin
        exit(CharPar in ['a' .. 'z', 'A' .. 'Z']);
    end;

    local procedure CharIsSplittable(CharPar: Char): Boolean
    begin
        exit(CharPar in [' ']);
    end;

    local procedure FindSplitPosition(TextPar: Text; ForwardPar: Boolean; AllowSplitEverywherePar: Boolean) LastSplitPosRet: Integer
    var
        CounterLoc: Integer;
    begin
        if ForwardPar then begin
            LastSplitPosRet := 1;
            for CounterLoc := 1 to StrLen(TextPar) do begin
                if CharIsNumber(TextPar[CounterLoc]) then
                    exit(LastSplitPosRet);
                if AllowSplitEverywherePar or CharIsSplittable(TextPar[CounterLoc]) then begin
                    LastSplitPosRet := CounterLoc;
                end;
            end;
        end else begin
            LastSplitPosRet := StrLen(TextPar);
            for CounterLoc := StrLen(TextPar) downto 1 do begin
                if CharIsLetter(TextPar[CounterLoc]) then
                    exit(LastSplitPosRet);
                if AllowSplitEverywherePar or CharIsSplittable(TextPar[CounterLoc]) then begin
                    LastSplitPosRet := CounterLoc;
                end;
            end;
        end;
    end;

    local procedure _Finish_()
    begin
    end;

    local procedure Save()
    var
        MultilineRecognitionMgtLoc: Codeunit "KDC Multiline Recognition Mgt";
    begin
        if not FixedHeight then begin
            if ContainsCaption and (NewCaption <> '') then begin
                CreateCaption(NewCaption);
            end;

            if ContainsRule and (NewRule <> '') then begin
                CreateRule(NewRule);
            end;
        end;

        TemplateField.Find('=');
        TemplateField.Validate("hisMultiline Field", true);
        TemplateField.Validate("HISMultilineHasSeparateCaption", (not FixedHeight) and ContainsCaption and (NewCaption <> ''));
        MultilineRecognitionMgtLoc.AutoAssignReferenceFieldByDocValue(TemplateField, DocValue, true, true);

        if not FixedHeight then begin
            if IsBelowMainLine then begin
                TemplateField.Validate("HISMultiline Variable Height", TemplateField."HISMultiline Variable Height"::"Below Main Line");
            end else begin
                TemplateField.Validate("HISMultiline Variable Height", TemplateField."HISMultiline Variable Height"::"Above Main Line");
            end;
            TemplateField.Validate("HISMultiline across Positions", AcrossPositions);
        end else begin
            TemplateField.Validate("HISMultiline Variable Height", TemplateField."HISMultiline Variable Height"::" ");
            TemplateField.Validate("HISMultiline across Positions", false);
        end;

        TemplateField.Modify(true);
    end;

    local procedure CreateRule(RuleTextPar: Text[250])
    var
        FieldRuleLoc: Record "CDC Template Field Rule";
        NewEntryNoLoc: Integer;
        C_CreatedByMLLoc: Label 'Created by Mulitline Recognition';
    begin
        FieldRuleLoc.SetRange(FieldRuleLoc."Template No.", TemplateField."Template No.");
        FieldRuleLoc.SetRange(FieldRuleLoc.Type, FieldRuleLoc.Type::Line);
        FieldRuleLoc.SetRange(FieldRuleLoc.Code, TemplateField.Code);
        if FieldRuleLoc.FindLast then begin
            NewEntryNoLoc := FieldRuleLoc."Entry No.";
        end;
        NewEntryNoLoc += 1;

        FieldRuleLoc.Init;
        FieldRuleLoc."Template No." := TemplateField."Template No.";
        FieldRuleLoc.Type := FieldRuleLoc.Type::Line;
        FieldRuleLoc.Code := TemplateField.Code;
        FieldRuleLoc."Entry No." := NewEntryNoLoc;
        FieldRuleLoc.Validate(FieldRuleLoc.Rule, RuleTextPar);
        FieldRuleLoc.Validate(FieldRuleLoc.Description, C_CreatedByMLLoc);
        FieldRuleLoc.Validate(FieldRuleLoc."Created from Master Template", false);
        FieldRuleLoc.Insert(true);
    end;

    local procedure CreateCaptionTranslation(CaptionPar: Text[250])
    var
        TranslationLoc: Record "CDC Template Field Transl.";
        NewEntryNoLoc: Integer;
    begin
        TranslationLoc.SetRange(TranslationLoc."Template No.", TemplateField."Template No.");
        TranslationLoc.SetRange(TranslationLoc.Type, TranslationLoc.Type::Line);
        TranslationLoc.SetRange(TranslationLoc.Code, TemplateField.Code);
        if TranslationLoc.FindLast then begin
            NewEntryNoLoc := TranslationLoc."Entry No.";
        end;
        NewEntryNoLoc += 1;

        TranslationLoc.Init;
        TranslationLoc."Template No." := TemplateField."Template No.";
        TranslationLoc.Type := TranslationLoc.Type::Line;
        TranslationLoc.Code := TemplateField.Code;
        TranslationLoc."Entry No." := NewEntryNoLoc;
        TranslationLoc.Validate(TranslationLoc."Translate From", CaptionPar);
        TranslationLoc.Validate(TranslationLoc."Case-sensitive", false);
        TranslationLoc.Insert(true);
    end;

    local procedure CreateCaption(CaptionPar: Text[250])
    var
        CaptionLoc: Record "CDC Template Field Caption";
        DocPageLoc: Record "CDC Document Page";
        LastNoLoc: Integer;
    begin
        CaptionLoc.SetRange("Template No.", TemplateField."Template No.");
        CaptionLoc.SetRange(Type, CaptionLoc.Type::Line);
        CaptionLoc.SetRange(Code, TemplateField.Code);
        CaptionLoc.SetRange(Caption, CaptionPar);
        if not CaptionLoc.IsEmpty then
            exit;

        CaptionLoc.SetRange(Caption);
        if CaptionLoc.FindLast then begin
            LastNoLoc := CaptionLoc."Line No.";
        end;

        DocPageLoc.Get(SeparateCaptionDocValue."Document No.", SeparateCaptionDocValue."Page No.");

        CaptionLoc.Init;
        CaptionLoc."Template No." := TemplateField."Template No.";
        CaptionLoc.Type := TemplateField.Type::Line;
        CaptionLoc.Code := TemplateField.Code;
        CaptionLoc."Line No." := LastNoLoc + 1;
        CaptionLoc.Caption := CaptionPar;
        CaptionLoc."Page No." := SeparateCaptionDocValue."Page No.";
        CaptionLoc.Top := SeparateCaptionDocValue.Top;
        CaptionLoc.Left := SeparateCaptionDocValue.Left;
        CaptionLoc.DPI := DocPageLoc."TIFF Image Resolution";
        CaptionLoc.Insert(true);
    end;
    */
    ApplicationArea = All;
    Caption = 'HISKDC Multiline Wizard';
}
