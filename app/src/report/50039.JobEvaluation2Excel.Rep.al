report 50039 "HISJob Evaluation 2 Excel"
{
    ApplicationArea = All;
    Caption = 'Job Evaluation 2 Excel';
    // ToDo : Check if Object still needed    ApplicationArea = All;

    /*
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS086  2020-XX-XX  DAKO    HIS086       New Object
    //
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2020-06-15  stw     1223         HIS 001 Created

    Caption = 'Job Evaluation To Excel';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Job Evaluation Template Header"; "Job Evaluation Template Header")
        {
            DataItemTableView = SORTING ("Job No.", "Evaluation Book Code", "Posting Period") ORDER(Ascending);
            RequestFilterFields = "Evaluation Book Code", "Job No.";

            trigger OnAfterGetRecord()
            begin
                Row += 1;
                NextColumn := 1;
                "Job Evaluation Template Header".CalcFields("Job Description");
                EnterCell(Row, NextColumn, Format("Job Evaluation Template Header"."Job No."), false, false, false, 1);
                EnterCell(Row, NextColumn, Format("Job Evaluation Template Header"."Job Description"), false, false, false, 1);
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
        ExcelBuf.CreateBookAndOpenExcel('', 'Projektauswertung', '', CompanyName, UserId);
    end;

    trigger OnPreReport()
    begin
        GetEvalBook;
        Row := 1;
        NextColumn := 1;
        SetHeadlines;
    end;

    var
        ColumnValuesDisplayed: array[10, 10] of Decimal;
        ColumnTextDisplayed: array[10, 10] of Text;
        EvalTemplateCode: Code[20];
        i: Integer;
        j: Integer;
        EvalTemplate: Record "Evaluation Template";
        ExcelBuf: Record "Excel Buffer" temporary;
        Row: Integer;
        NextColumn: Integer;
        C_KVS_ValuePercTxt: Label '%1%';

    local procedure GetEvalBook()
    begin
        EvalTemplate.SetRange("Show in Job Evaluation", true);
        if EvalTemplate.FindFirst then
            EvalTemplateCode := EvalTemplate."Evaluation Book Code";
    end;

    local procedure SetHeadlines()
    var
        k: Integer;
        JobEvalTemplLine: Record "Job Evaluation Template Line";
    begin
        EvalTemplate.SetRange("Evaluation Book Code", EvalTemplateCode);
        EvalTemplate.SetRange("Show in Job Evaluation", true);
        EnterCell(Row, NextColumn, "Job Evaluation Template Header".FieldCaption("Job No."), true, false, false, 1);
        EnterCell(Row, NextColumn, "Job Evaluation Template Header".FieldCaption("Job Description"), true, false, false, 1);
        EnterCell(Row, NextColumn, "Job Evaluation Template Header".FieldCaption("Evaluation Book Code"), true, false, false, 1);

        if EvalTemplate.FindSet then begin
            i := 1;
            j := 1;
            JobEvalTemplLine.FindFirst;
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
            until EvalTemplate.Next = 0;
        end;
    end;

    local procedure CalcJobEvalFields(pJobEvalHeader: Record "Job Evaluation Template Header")
    var
        k: Integer;
        JobEvalTemplLine: Record "Job Evaluation Template Line";
    begin
        EvalTemplate.Reset;
        EvalTemplate.SetRange("Evaluation Book Code", EvalTemplateCode);
        EvalTemplate.SetRange("Show in Job Evaluation", true);

        if EvalTemplate.FindSet then begin
            i := 1;
            j := 1;

            repeat
                JobEvalTemplLine.SetRange("Job No.", pJobEvalHeader."Job No.");
                JobEvalTemplLine.SetRange("Evaluation Book Code", EvalTemplateCode);
                JobEvalTemplLine.SetRange("Row No.", EvalTemplate."Row No.");
                for k := 1 to 4 do begin
                    if k = 1 then
                        if JobEvalTemplLine.FindFirst then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Input Amount"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 2 then
                        if JobEvalTemplLine.FindFirst then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Evaluation Amount"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 3 then
                        if JobEvalTemplLine.FindFirst then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Amount to Post"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 4 then
                        if JobEvalTemplLine.FindFirst then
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
            until EvalTemplate.Next = 0;
        end;
    end;

    local procedure EnterCell(RowNo: Integer; var ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; Itallic: Boolean; UnderLine: Boolean; CellType: Option Number,Text,Date,Time)
    begin
        ExcelBuf.Init;
        ExcelBuf.Validate("Row No.", RowNo);
        ExcelBuf.Validate("Column No.", ColumnNo);
        ExcelBuf."Cell Value as Text" := CellValue;
        ExcelBuf.Formula := '';
        ExcelBuf.Bold := Bold;
        ExcelBuf.Underline := UnderLine;
        ExcelBuf.Italic := Itallic;
        if CellType = CellType::Number then
            ExcelBuf.NumberFormat := '#,##0.00';
        ExcelBuf."Cell Type" := CellType;
        ExcelBuf.Insert;
        ColumnNo += 1;
    end;
    */
}
