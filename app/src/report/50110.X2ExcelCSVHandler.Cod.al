codeunit 50110 "X2Excel CSV Handler"
{
    internal procedure ImportCSVToExcelBuffer(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: record "Excel Buffer" temporary)
    var
        TempCSVBuffer: Record "CSV Buffer" temporary;
        Filename: Text;
        InS: InStream;
        lblDelimiterError: Label 'Please specify csv delimiter in Field "View Formula"';
    begin
        if (ExMapHeader."View Formula" <> ';') and (ExMapHeader."View Formula" <> ',') then
            Error(lblDelimiterError);
        if UploadIntoStream('CSV File', '', '', Filename, InS) then begin
            TempCSVBuffer.LoadDataFromStream(InS, COPYSTR(ExMapHeader."View Formula", 1, 1));
            if TempCSVBuffer.FindSet() then
                repeat
                    ExcelBuffer.INIT();
                    ExcelBuffer.VALIDATE("Row No.", TempCSVBuffer."Line No.");
                    ExcelBuffer.VALIDATE("Column No.", TempCSVBuffer."Field No.");
                    ExcelBuffer.VALIDATE("Cell Value as Text", TempCSVBuffer.Value);
                    ExcelBuffer.Insert(true);
                until TempCSVBuffer.Next() = 0;
        end;

    end;
}
