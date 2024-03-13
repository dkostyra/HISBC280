report 50110 "Job Eval. Input - Period Comp."
{
    ApplicationArea = All;
    Caption = 'Job Eval. Input - Period Comp.';
    // ToDo : Check if Object still needed
    /*
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Job Evaluation
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // dde  Daniel Detzel
    // mr   Michael Romano
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 00  2008-07-25  stw  3128         created
    // 01  2012-04-23  mr   BugFix       PreviewVariable: Use [2] to Test if User has marked in ReqPage
    // 02  2012-04-27  dde  37           RDLC created
    // 004 2016-02-24  stw  QA           Delete Unused Variables
    // 005 2016-06-14  stw  1122         RDLC, IDs
    // 006 2018-08-21  stw  2016         Add Toolstips, Apply Guidelines
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/JobEvalInputPeriodComp.rdlc';

    ApplicationArea = KVSPSAEval;
    Caption = 'Job Evaluation - Period Comp.';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Job Dim Value Report Buffer"; "Job Dim Value Report Buffer")
        {
            DataItemTableView = SORTING("Dimension Value", "Job No.");
            RequestFilterFields = Dimension, "Dimension Value", "Job No.";
            UseTemporary = true;
            column(CompRow; CompRow)
            {
                DecimalPlaces = 0 : 0;
            }
            column(DimName; DimName)
            {
                DecimalPlaces = 0 : 0;
            }
            column(DimValue; "Dimension Value")
            {
            }
            column(Heading; HeaderText)
            {
                DecimalPlaces = 0 : 0;
            }
            column(EvalTmplHeading; EvalTmplHeaderText)
            {
            }
            column(TextDate; TextDate)
            {
            }
            column(TextCompDate; TextCompDate)
            {
            }
            column(Desc_Job; Job.Description)
            {
            }
            column(No_Job; Job."No.")
            {
            }
            column(Amt; EvalAmount[1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(CompAmt; EvalAmount[2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(InputAmt; InputAmount)
            {
            }

            trigger OnAfterGetRecord()
            var
                i: Integer;
            begin
                Clear(Job);
                Clear(EvalAmount);

                Job.Get("Job No.");

                for i := 1 to 2 do begin
                    if Preview and (i = 2) then begin
                        EvalAmount[i] := GetPreviewValues(i);
                    end else begin
                        EvalAmount[i] := GetPostedValues(i);
                    end;
                    EvalAmount[i] := Round(EvalAmount[i], 1);
                end;

                if (EvalAmount[2] - EvalAmount[1] = 0) and not PrintZero then begin
                    CurrReport.Skip;
                end;
                // HIS.DAKO++
                //InputAmount := GetInputValues;
            end;

            trigger OnPreDataItem()
            begin
                DimName := FillTempTable(ConsiderClosInv, GetFilter(Dimension));
                TextDate := Format(ReportingDate, 0, '<Month>/<Year4>');
                TextCompDate := Format(ComparisonDate, 0, '<Month>/<Year4>');
                if Preview then begin
                    HeaderText := StrSubstNo(C_PSA_ReportCaption_PreviewTxt, CompanyName, TextDate, TextCompDate);
                end else begin
                    HeaderText := StrSubstNo(C_PSA_ReportCaptionTxt, CompanyName, TextDate, TextCompDate);
                end;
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
                group(Optionen)
                {
                    Caption = 'Options';
                    field(ReportingDate; ReportingDate)
                    {
                        ApplicationArea = KVSPSAEval;
                        Caption = 'Date';
                        ShowMandatory = true;
                        ToolTip = 'Specifies the date.';
                    }
                    field(ComparisonDate; ComparisonDate)
                    {
                        ApplicationArea = KVSPSAEval;
                        Caption = 'Comparison Date';
                        ToolTip = 'Specifies the comparison date.';
                    }
                    field(Preview; Preview)
                    {
                        ApplicationArea = KVSPSAEval;
                        Caption = 'Preview';
                        ToolTip = 'Specifies if the preview is activated. In preview, unposted values will be taken into account.';
                    }
                    field(EvalBook; EvalBook)
                    {
                        ApplicationArea = KVSPSAEval;
                        Caption = 'Evaluation Book Code';
                        ShowMandatory = true;
                        TableRelation = "Evaluation Book";
                        ToolTip = 'Specifies the evaluation book to use.';
                    }
                    field(CompRow; CompRow)
                    {
                        ApplicationArea = KVSPSAEval;
                        Caption = 'Row No.';
                        ShowMandatory = true;
                        ToolTip = 'Specifies the number of the row which will be compared.';
                    }
                    field(PrintZero; PrintZero)
                    {
                        ApplicationArea = KVSPSAEval;
                        Caption = 'Print lines without difference';
                        ToolTip = 'Specifies if lines without a difference shall be printed.';
                    }
                    field(ConsiderClosInv; ConsiderClosInv)
                    {
                        ApplicationArea = KVSPSAEval;
                        Caption = 'Consider jobs with closing invoice';
                        ToolTip = 'Specifies if jobs which are marked as closing invoice, should be regard.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if ReportingDate = 0D then begin
                ReportingDate := WorkDate;
            end;
            if ComparisonDate = 0D then begin
                ComparisonDate := WorkDate;
            end;
            Preview := false;
            PrintZero := false;
        end;
    }

    labels
    {
        DeviationLbl = 'Deviation';
        PageCapLbl = 'Page';
        DescriptionLbl = 'Description';
        ValueInLCYLbl = 'Values in EUR';
        RowNoLbl = 'Row No.';
        TotalForLbl = 'Total for:';
        TotalSumLbl = 'Total Sum';
    }

    trigger OnPreReport()
    var
        EvaluationTmplateLoc: Record "Evaluation Template";
    begin
        if EvalBook = '' then
            Error(C_PSA_EvalBookMissingErr);

        EvaluationTmplateLoc.SetRange("Evaluation Book Code", EvalBook);
        EvaluationTmplateLoc.SetRange("Row No.", CompRow);
        if not EvaluationTmplateLoc.FindFirst then begin
            Error(C_PSA_RowMissingErr, CompRow, EvalBook);
        end;

        if EvaluationTmplateLoc."Print Description" <> '' then begin
            EvalTmplHeaderText := EvaluationTmplateLoc."Print Description";
        end else begin
            EvalTmplHeaderText := EvaluationTmplateLoc.Description;
        end;
    end;

    var
        Job: Record Job;
        DimName: Text;
        EvalBook: Code[10];
        HeaderText: Text[150];
        EvalTmplHeaderText: Text;
        EvalAmount: array[2] of Decimal;
        ReportingDate: Date;
        ComparisonDate: Date;
        Preview: Boolean;
        C_PSA_ReportCaptionTxt: Label '%1 - Period Comparison %2 - %3';
        C_PSA_ReportCaption_PreviewTxt: Label '%1 - Periodenvergleich %2 - %3 - Preview';
        C_PSA_EvalBookMissingErr: Label 'You have to enter an evaluation book.';
        CompRow: Code[20];
        TextDate: Text[30];
        TextCompDate: Text[30];
        C_PSA_RowMissingErr: Label 'Row %1 is not defined for Evaluation Book %2.';
        PrintZero: Boolean;
        ConsiderClosInv: Boolean;
        InputAmount: Decimal;

    local procedure GetPostedValues(i: Integer): Decimal
    var
        PostedJobEvalTemplLineLoc: Record "Posted Job Eval. Template Line";
    begin
        with PostedJobEvalTemplLineLoc do begin
            Reset;
            SetCurrentKey("Job No.", "Evaluation Book Code", "Posting Period", "Row No.");
            SetRange("Job No.", Job."No.");
            SetRange("Evaluation Book Code", EvalBook);
            if i = 1 then begin
                SetFilter("Posting Period", Format(CalcDate('<-CM>', ReportingDate)));
            end else begin
                SetFilter("Posting Period", Format(CalcDate('<-CM>', ComparisonDate)));
            end;
            SetRange("Row No.", CompRow);
            CalcSums("Input Amount");
            exit("Input Amount");
        end;
    end;

    local procedure GetPreviewValues(i: Integer): Decimal
    var
        JobEvalTemplLineLoc: Record "Job Evaluation Template Line";
    begin
        with JobEvalTemplLineLoc do begin
            Reset;
            SetCurrentKey("Job No.", "Evaluation Book Code", "Posting Period", "Row No.");
            SetRange("Job No.", Job."No.");
            SetRange("Evaluation Book Code", EvalBook);
            if i = 1 then begin
                SetFilter("Posting Period", Format(CalcDate('<-CM>', ReportingDate)));
            end else begin
                SetFilter("Posting Period", Format(CalcDate('<-CM>', ComparisonDate)));
            end;
            SetRange("Row No.", CompRow);
            CalcSums("Input Amount");
            exit("Input Amount");
        end;
    end;

    local procedure GetInputValues(): Decimal
    var
        PostedJobEvalTemplLineLoc: Record "Posted Job Eval. Template Line";
    begin
        // HIS.DAKO++
        with PostedJobEvalTemplLineLoc do begin
            Reset;
            SetCurrentKey("Job No.", "Evaluation Book Code", "Posting Period", "Row No.");
            SetRange("Job No.", Job."No.");
            SetRange("Evaluation Book Code", EvalBook);
            SetFilter("Posting Period", Format(CalcDate('<-CM>', ReportingDate)));
            SetRange("Row No.", CompRow);
            CalcSums("Input Amount");
            exit("Input Amount");
        end;
        // HIS.DAKO--
    end;
    */
}
