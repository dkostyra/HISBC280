codeunit 50079 "HISExt. Excel Buffer"
{

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 370, 'OnBeforeParseCellValue', '', false, false)]
    local procedure ParseCellValueForX2Excel(var ExcelBuffer: Record "Excel Buffer"; var Value: Text; var FormatString: Text; var IsHandled: Boolean)
    var
        Decimal: Decimal;
    begin
        ExcelBuffer.NumberFormat := CopyStr(FormatString, 1, 30);

        if FormatString = '@' then begin
            ExcelBuffer."Cell Type" := ExcelBuffer."Cell Type"::Text;
            ExcelBuffer."Cell Value as Text" := CopyStr(Value, 1, 250);
            IsHandled := true;
            exit;
        end;

        Evaluate(Decimal, Value);

        if StrPos(FormatString, ':') <> 0 then begin
            // Excel Time is stored in OADate format
            ExcelBuffer."Cell Type" := ExcelBuffer."Cell Type"::Time;
            ExcelBuffer."Cell Value as Text" := Format(DT2Time(ExcelBuffer.ConvertDateTimeDecimalToDateTime(Decimal)));
            IsHandled := true;
            exit;
        end;

        if ((StrPos(FormatString, 'y') <> 0) or
            (StrPos(FormatString, 'm') <> 0) or
            (StrPos(FormatString, 'd') <> 0)) and
           (StrPos(FormatString, 'Red') = 0)
        then begin
            ExcelBuffer."Cell Type" := ExcelBuffer."Cell Type"::Date;
            ExcelBuffer."Cell Value as Text" := Format(DT2Date(ExcelBuffer.ConvertDateTimeDecimalToDateTime(Decimal)));
            IsHandled := true;
            exit;
        end;

        ExcelBuffer."Cell Type" := ExcelBuffer."Cell Type"::Number;
        ExcelBuffer."Cell Value as Text" := Format(Round(Decimal, 0.000001), 0, 1);
        IsHandled := true;
    end;
}

