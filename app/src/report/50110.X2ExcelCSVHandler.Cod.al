codeunit 50110 "X2Excel CSV Handler"
{
    trigger OnRun()
    begin
        CollectAdditionData();
    end;

    internal procedure ImportCSVToExcelBuffer(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: record "Excel Buffer" temporary)
    var
        TempCSVBuffer: Record "CSV Buffer" temporary;
        Filename: Text;
        InS: InStream;
        lblDelimiterError: Label 'Please specify csv delimiter in Field "View Formula"';
    begin
        if (ExMapHeader."CSV Delimiter" <> ';') and (ExMapHeader."CSV Delimiter" <> ',') and (ExMapHeader."CSV Delimiter" <> '|') then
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

    internal procedure ExportCSVFromExcelBuffer(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: record "Excel Buffer" temporary)
    var
        TempCSVBuffer: Record "CSV Buffer" temporary;
        lblDelimiterError: Label 'Please specify csv delimiter in Field "View Formula"';
        Delimiter: Char;
        Filename: Text;
    begin
        if (ExMapHeader."CSV Delimiter" <> ';') and (ExMapHeader."CSV Delimiter" <> ',') and (ExMapHeader."CSV Delimiter" <> '|') then
            Error(lblDelimiterError);

        if ExcelBuffer.FindSet() then begin
            repeat
                TempCSVBuffer.InsertEntry(ExcelBuffer."Row No.", ExcelBuffer."Column No.", ExcelBuffer."Cell Value as Text");
            until ExcelBuffer.Next() = 0;
            evaluate(Delimiter, ExMapHeader."CSV Delimiter");
            Filename := DelChr(ExMapHeader.Description, '=', '') + '.csv';
            ExportCSVFile(TempCSVBuffer, Delimiter, Filename);
        end;

    end;

    internal procedure CollectAdditionData()
    var
        TempCsvBuffer: Record "CSV Buffer" temporary;
        comp: Record Company;
        AdditionSetup: record HISAdditionSetup;
        AdditionRate: Record HISAdditionRate;
        Addition: Record HISAddition;
        AdditionEntry: Record HISJobLedgerEntryAdd;

        LineNo: Integer;
        FieldNo: Integer;
        bFalseTrue: Boolean;
    begin
        LineNo := 10000;
        FieldNo := 1;
        TempCsvBuffer.InsertEntry(LineNo, FieldNo, 'Company');
        FieldNo += 1;
        TempCsvBuffer.InsertEntry(LineNo, FieldNo, 'Addition Level 1 not in Unit Cost');
        FieldNo += 1;
        TempCsvBuffer.InsertEntry(LineNo, FieldNo, 'Percentage Level 1 exists');
        FieldNo += 1;
        TempCsvBuffer.InsertEntry(LineNo, FieldNo, 'Addition Entry exists');
        LineNo += 10000;
        FieldNo := 1;
        if comp.FindSet() then
            repeat
                AdditionSetup.ChangeCompany(comp.Name);
                AdditionRate.ChangeCompany(comp.Name);
                Addition.ChangeCompany(comp.name);
                AdditionEntry.ChangeCompany(comp.Name);
                TempCsvBuffer.InsertEntry(LineNo, FieldNo, comp.Name);
                FieldNo += 1;
                if AdditionSetup.Get() then
                    TempCsvBuffer.InsertEntry(LineNo, FieldNo, Format(AdditionSetup.OverheadLevel1NotInUnitCost));
                FieldNo += 1;
                bFalseTrue := false;
                Addition.SetRange(Level, enum::HISAdditionLevel::LevelOne);
                if Addition.FindSet() then
                    repeat
                        AdditionRate.SetRange(AdditionCode, Addition.Code);
                        if AdditionRate.FindSet() then
                            repeat
                                if AdditionRate.AdditionPercentage <> 0 then
                                    bFalseTrue := true;
                            until AdditionRate.next() = 0;

                    until Addition.Next() = 0;
                TempCsvBuffer.InsertEntry(LineNo, FieldNo, Format(bFalseTrue));
                FieldNo += 1;
                if AdditionEntry.FindFirst() then
                    bFalseTrue := true
                else
                    bFalseTrue := false;
                TempCsvBuffer.InsertEntry(LineNo, FieldNo, Format(bFalseTrue));
                LineNo += 10000;
                FieldNo := 1;
            until comp.Next() = 0;
        ExportCSVFile(TempCsvBuffer, ';', 'Addition.csv');

    end;

    internal procedure ExportCSVFile(var csvBuffer: Record "CSV Buffer" temporary; Delimiter: Char; Filename: Text)
    var
        TempBlob: Codeunit "Temp Blob";
        InStr: InStream;
        lblDelimiterError: Label 'Please specify csv delimiter in Field "View Formula"';
    begin
        if (Delimiter <> ';') and (Delimiter <> ',') then
            Error(lblDelimiterError);
        csvBuffer.SaveDataToBlob(TempBlob, Delimiter);
        TempBlob.CreateInStream(InStr, TextEncoding::Windows);
        DownloadFromStream(InStr, '', 'C:\', '', Filename);


    end;
    /*
    procedure CreateTextFile1()  
   var  
     InStr: InStream;  
     OutStr: OutStream;  
     tmpBlob: Codeunit "Temp Blob";  
     FileName: Text;  
     StartTime: Time;  
     EndTime: Time;  
     ElapsedTime: Integer;  
     //HowLong: Duration;  
     CRLF: Text[2];  
     Counter: Integer;  
   begin  
     StartTime := System.Time;  
     CRLF[1] := 13;  
     CRLF[2] := 10;  
     FileName := 'TestFile.txt';  
     tmpBlob.CreateOutStream(OutStr, TextEncoding::Windows);  
     OutStr.WriteText('Start time: ' + Format(StartTime) + CRLF);  
     //OutStr.WriteText();  
     for Counter := 1 to 5000000 do begin  
       OutStr.WriteText(Format(Counter) + ': This is a line in the text file' + CRLF);  
       //OutStr.WriteText();  
     end;  
     EndTime := System.Time;  
     OutStr.WriteText('End time: ' + Format(StartTime) + CRLF);  
     // OutStr.WriteText();  
     ElapsedTime := EndTime - StartTime;  
     OutStr.WriteText('Elapsed time: ' + Format(ElapsedTime));  
     tmpBlob.CreateInStream(InStr, TextEncoding::Windows);  
     DownloadFromStream(InStr, '', '', '', FileName);  
   end;  
   procedure CreateTextFile2()  
   var  
     InStr: InStream;  
     OutStr: OutStream;  
     tmpBlob: Codeunit "Temp Blob";  
     FileName: Text;  
     StartTime: Time;  
     EndTime: Time;  
     ElapsedTime: Integer;  
     HowLong: Duration;  
     CRLF: Text[2];  
     Counter: Integer;  
     MyNotification: Notification;  
     ElapsedTimeText: Text;  
     HowLongText: Text;  
   begin  
     StartTime := System.Time;  
     CRLF[1] := 13;  
     CRLF[2] := 10;  
     FileName := 'TestFile.txt';  
     tmpBlob.CreateOutStream(OutStr, TextEncoding::Windows);  
     OutStr.WriteText('Start time: ' + Format(StartTime) + CRLF);  
     //OutStr.WriteText();  
     for Counter := 1 to 1000 do begin  
       OutStr.WriteText(Format(Counter) + ': This is a line in the text file' + CRLF);  
       //OutStr.WriteText();  
     end;  
     EndTime := System.Time;  
     OutStr.WriteText('End time: ' + Format(StartTime) + CRLF);  
     // OutStr.WriteText();  
     ElapsedTime := EndTime - StartTime;  
     HowLong := EndTime - StartTime;  
     ElapsedTimeText := 'Elapsed time: ' + Format(ElapsedTime) + 'ms';  
     HowLongText := 'Duration: ' + Format(HowLong);  
     OutStr.WriteText(ElapsedTimeText);  
     OutStr.WriteText(HowLongText);  
     tmpBlob.CreateInStream(InStr, TextEncoding::Windows);  
     DownloadFromStream(InStr, '', 'D:\Temp', '', FileName);  
     MyNotification.Message := ElapsedTimeText + ' . . . . ' + HowLongText;  
     MyNotification.Scope := NotificationScope::LocalScope;  
     MyNotification.AddAction('Thank you!', Codeunit::ExportExample, 'ThankYou');  
     MyNotification.AddAction('Thank you very much!', Codeunit::ExportExample, 'ThankYouVeryMuch');  
     MyNotification.Send();  
   end;  
   */
}
