report 50039 "HISJob Evaluation 2 Excel"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Job Evaluation To Excel';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Job Evaluation Template Header"; KVSPSAJobEvaluationTemplateHdr)
        {
            DataItemTableView = SORTING("Job No.", "Evaluation Book Code", "Posting Period") ORDER(Ascending);
            RequestFilterFields = "Evaluation Book Code", "Job No.";

            trigger OnAfterGetRecord()
            begin
                Row += 1;
                NextColumn := 1;
                "Job Evaluation Template Header".CalcFields("HISJob Description");
                EnterCell(Row, NextColumn, Format("Job Evaluation Template Header"."Job No."), false, false, false, 1);
                EnterCell(Row, NextColumn, Format("Job Evaluation Template Header"."HISJob Description"), false, false, false, 1);
                EnterCell(Row, NextColumn, Format("Job Evaluation Template Header"."Evaluation Book Code"), false, false, false, 1);

                CalcJobEvalFields("Job Evaluation Template Header");

            end;
        }
    }

    requestpage
    {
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

    trigger OnPostReport()
    begin
        // TODO HIS CreateBookandOpenInExcel
        // ExcelBuf.CreateBookAndOpenExcel('', 'Projektauswertung', '', CompanyName, UserId);
        DownloadAndOpenExcel(TempExcelBuf, 'Projektauswertung');
    end;

    trigger OnPreReport()
    begin
        GetEvalBook();
        Row := 1;
        NextColumn := 1;
        SetHeadlines();
    end;

    var
        EvalTemplate: Record "KVSPSAEvaluation Template";
        TempExcelBuf: Record "Excel Buffer" temporary;
        ColumnValuesDisplayed: array[10, 10] of Decimal;
        ColumnTextDisplayed: array[10, 10] of Text;
        EvalTemplateCode: Code[20];
        i: Integer;
        j: Integer;
        Row: Integer;
        NextColumn: Integer;

    local procedure GetEvalBook()
    begin
        EvalTemplate.SetRange("HISShow in Job Evaluation", true);
        if EvalTemplate.FindFirst() then
            EvalTemplateCode := EvalTemplate."Evaluation Book Code";
    end;

    local procedure SetHeadlines()
    var
        JobEvalTemplLine: Record KVSPSAJobEvaluationTemplateLi;
        k: Integer;
    begin
        EvalTemplate.SetRange("Evaluation Book Code", EvalTemplateCode);
        EvalTemplate.SetRange("HISShow in Job Evaluation", true);
        EnterCell(Row, NextColumn, "Job Evaluation Template Header".FieldCaption("Job No."), true, false, false, 1);
        EnterCell(Row, NextColumn, "Job Evaluation Template Header".FieldCaption("HISJob Description"), true, false, false, 1);
        EnterCell(Row, NextColumn, "Job Evaluation Template Header".FieldCaption("Evaluation Book Code"), true, false, false, 1);

        if EvalTemplate.FindSet() then begin
            i := 1;
            j := 1;
            JobEvalTemplLine.FindFirst();
            repeat
                for k := 1 to 4 do begin
                    if k = 1 then
                        ColumnTextDisplayed[i, j] := JobEvalTemplLine.FieldCaption("Input Amount") + ' ' + EvalTemplate.Description;
                    if k = 2 then
                        ColumnTextDisplayed[i, j] := JobEvalTemplLine.FieldCaption("Evaluation Amount") + ' ' + EvalTemplate.Description;
                    if k = 3 then
                        ColumnTextDisplayed[i, j] := JobEvalTemplLine.FieldCaption("Amount to Post") + ' ' + EvalTemplate.Description;
                    if k = 4 then
                        ColumnTextDisplayed[i, j] := JobEvalTemplLine.FieldCaption("Amount Posted Previous") + ' ' + EvalTemplate.Description;
                    EnterCell(Row, NextColumn, ColumnTextDisplayed[i, j], true, false, false, 1);

                    if i = 10 then begin
                        i := 1;
                        j += 1;
                    end else
                        i += 1;
                end;
            until EvalTemplate.Next() = 0;
        end;
    end;

    local procedure CalcJobEvalFields(pJobEvalHeader: Record KVSPSAJobEvaluationTemplateHdr)
    var
        JobEvalTemplLine: Record KVSPSAJobEvaluationTemplateLi;
        k: Integer;
    begin
        EvalTemplate.Reset();
        EvalTemplate.SetRange("Evaluation Book Code", EvalTemplateCode);
        EvalTemplate.SetRange("HISShow in Job Evaluation", true);

        if EvalTemplate.FindSet() then begin
            i := 1;
            j := 1;

            repeat
                JobEvalTemplLine.SetRange("Job No.", pJobEvalHeader."Job No.");
                JobEvalTemplLine.SetRange("Evaluation Book Code", EvalTemplateCode);
                JobEvalTemplLine.SetRange("Row No.", EvalTemplate."Row No.");
                for k := 1 to 4 do begin
                    if k = 1 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Input Amount"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 2 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Evaluation Amount"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 3 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Amount to Post"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 4 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Amount Posted Previous"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    EnterCell(Row, NextColumn, Format(ColumnValuesDisplayed[i, j]), false, false, false, 0);
                    if i = 10 then begin
                        i := 1;
                        j += 1;
                    end else
                        i += 1;
                end;
            until EvalTemplate.Next() = 0;
        end;
    end;

    local procedure EnterCell(RowNo: Integer; var ColumnNo: Integer; CellValue: Text; Bold: Boolean; Itallic: Boolean; UnderLine: Boolean; CellType: Option Number,Text,Date,Time)
    begin
        TempExcelBuf.Init();
        TempExcelBuf.Validate("Row No.", RowNo);
        TempExcelBuf.Validate("Column No.", ColumnNo);
        TempExcelBuf."Cell Value as Text" := CopyStr(CellValue, 1, Strlen(TempExcelBuf."Cell Value as Text"));
        TempExcelBuf.Formula := '';
        TempExcelBuf.Bold := Bold;
        TempExcelBuf.Underline := UnderLine;
        TempExcelBuf.Italic := Itallic;
        if CellType = CellType::Number then
            TempExcelBuf.NumberFormat := '#,##0.00';
        TempExcelBuf."Cell Type" := CellType;
        TempExcelBuf.Insert();
        ColumnNo += 1;
    end;

    local procedure DownloadAndOpenExcel(var TempExcelBufPar: Record "Excel Buffer" temporary; ExcelFilename: Text)
    begin
        TempExcelBufPar.SetFriendlyFilename(ExcelFilename);
        TempExcelBufPar.OpenExcel();
    end;
}
