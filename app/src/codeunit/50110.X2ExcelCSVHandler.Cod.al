codeunit 50110 HISX2ExcelCSVHandler
{
    trigger OnRun()
    begin
        CollectAdditionData();
    end;

    procedure ImportCSVWithBlob(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        TempCSVBuffer: Record "CSV Buffer" temporary;
        Blob: Codeunit "Temp Blob";
        InS: InStream;
        lblDelimiterError: Label 'Please specify csv delimiter in Field Delimiter';
        Filename: Text;
        TextEncoding: TextEncoding;
    begin
        if (ExMapHeader."CSV Delimiter" <> ';') and (ExMapHeader."CSV Delimiter" <> ',') and (ExMapHeader."CSV Delimiter" <> '|') then
            Error(lblDelimiterError);
        case UpperCase(SelectStr(2, ExMapHeader."View Formula")) of
            'WINDOWS':
                Blob.CreateInStream(InS, TextEncoding::Windows);
            'UTF8':
                Blob.CreateInStream(InS, TextEncoding::UTF8);
            'MSDOS':
                Blob.CreateInStream(InS, TextEncoding::MSDos);
            'UTF16':
                Blob.CreateInStream(InS, TextEncoding::UTF16);
            else
                Blob.CreateInStream(InS);
        end;

        if UploadIntoStream('CSV File', '', '', Filename, InS) then begin

            //CSVBuffer.InitializeReaderFromStream(InS, ExMapHeader."CSV Delimiter", '\"');
            TempCSVBuffer.LoadDataFromStream(InS, ExMapHeader."CSV Delimiter", '\"');
            if TempCSVBuffer.FindSet() then
                repeat
                    ExcelBuffer.Init();
                    ExcelBuffer.Validate("Row No.", TempCSVBuffer."Line No.");
                    ExcelBuffer.Validate("Column No.", TempCSVBuffer."Field No.");
                    ExcelBuffer.Validate("Cell Value as Text", TempCSVBuffer.Value);
                    ExcelBuffer.Insert(true);
                until TempCSVBuffer.Next() = 0;
        end;
    end;

    internal procedure CollectAdditionData()
    var
        comp: Record Company;
        TempCsvBuffer: Record "CSV Buffer" temporary;
        AdditionSetup: Record HISAdditionSetup;
        bFalseTrue: Boolean;
        FieldNo, LineNo : Integer;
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
                TempCsvBuffer.InsertEntry(LineNo, FieldNo, comp.Name);
                FieldNo += 1;
                if AdditionSetup.Get() then
                    TempCsvBuffer.InsertEntry(LineNo, FieldNo, Format(AdditionSetup.OverheadLevel1NotInUnitCost))
                else
                    TempCsvBuffer.InsertEntry(LineNo, FieldNo, Format(false));
                FieldNo += 1;
                bFalseTrue := AdditionSetupExists(comp.Name);
                TempCsvBuffer.InsertEntry(LineNo, FieldNo, Format(bFalseTrue));
                FieldNo += 1;
                bFalseTrue := AdditionEntryExists(comp.Name);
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
        lblDelimiterError: Label 'Please specify csv delimiter in Field Delimiter';
    begin
        if (Delimiter <> ';') and (Delimiter <> ',') then
            Error(lblDelimiterError);
        csvBuffer.SaveDataToBlob(TempBlob, Delimiter);
        TempBlob.CreateInStream(InStr, TextEncoding::Windows);
        DownloadFromStream(InStr, '', 'C:\', '', Filename);
    end;

    internal procedure ExportCSVFromExcelBuffer(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        TempCSVBuffer: Record "CSV Buffer" temporary;
        Delimiter: Char;
        lblDelimiterError: Label 'Please specify csv delimiter in Field Delimiter';
        Filename: Text;
    begin
        if (ExMapHeader."CSV Delimiter" <> ';') and (ExMapHeader."CSV Delimiter" <> ',') and (ExMapHeader."CSV Delimiter" <> '|') then
            Error(lblDelimiterError);

        if ExcelBuffer.FindSet() then begin
            repeat
                TempCSVBuffer.InsertEntry(ExcelBuffer."Row No.", ExcelBuffer."Column No.", ExcelBuffer."Cell Value as Text");
            until ExcelBuffer.Next() = 0;
            Evaluate(Delimiter, ExMapHeader."CSV Delimiter");
            Filename := DelChr(ExMapHeader.Description, '=', '') + '.csv';
            ExportCSVFile(TempCSVBuffer, Delimiter, Filename);
        end;
    end;

    internal procedure ImportCSVToExcelBuffer(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        TempCSVBuffer: Record "CSV Buffer" temporary;
        TempBlob: Codeunit "Temp Blob";
        InS: InStream;
        lblDelimiterError: Label 'Please specify csv delimiter in Field Delimiter';
        //InStream: InStream;
        OutS: OutStream;
        Filename: Text;

    begin
        GlobalLanguage(1031);
        if (ExMapHeader."CSV Delimiter" <> ';') and (ExMapHeader."CSV Delimiter" <> ',') and (ExMapHeader."CSV Delimiter" <> '|') then
            Error(lblDelimiterError);
        if UploadIntoStream('CSV File', '', '', Filename, InS) then begin
            case ExMapHeader."File Encoding" of
                ExMapHeader."File Encoding"::WINDOWS:
                    TempBlob.CreateOutStream(OutS, TextEncoding::Windows);
                ExMapHeader."File Encoding"::"UTF-8":
                    TempBlob.CreateOutStream(OutS, TextEncoding::UTF8);
                ExMapHeader."File Encoding"::"MS-DOS":
                    TempBlob.CreateOutStream(OutS, TextEncoding::MSDos);
                ExMapHeader."File Encoding"::"UTF-16":
                    TempBlob.CreateOutStream(OutS, TextEncoding::UTF16);
            end;
            CopyStream(OutS, InS);

            case ExMapHeader."File Encoding" of
                ExMapHeader."File Encoding"::WINDOWS:
                    TempBlob.CreateInStream(InS, TextEncoding::Windows);
                ExMapHeader."File Encoding"::"UTF-8":
                    TempBlob.CreateInStream(InS, TextEncoding::UTF8);
                ExMapHeader."File Encoding"::"MS-DOS":
                    TempBlob.CreateInStream(InS, TextEncoding::MSDos);
                ExMapHeader."File Encoding"::"UTF-16":
                    TempBlob.CreateInStream(InS, TextEncoding::UTF16);
            end;

            TempCSVBuffer.LoadDataFromStream(InS, CopyStr(ExMapHeader."CSV Delimiter", 1, 1), '"');

            if TempCSVBuffer.FindSet() then
                repeat
                    ExcelBuffer.Init();
                    ExcelBuffer.Validate("Row No.", TempCSVBuffer."Line No.");
                    ExcelBuffer.Validate("Column No.", TempCSVBuffer."Field No.");
                    ExcelBuffer.Validate("Cell Value as Text", TempCSVBuffer.Value);
                    ExcelBuffer.Insert(true);
                until TempCSVBuffer.Next() = 0;
        end;
    end;

    local procedure AdditionEntryExists(CompanyNameToCheck: Text[30]): Boolean
    var
        AdditionEntry: Record HISJobLedgerEntryAdd;
    begin
        AdditionEntry.ChangeCompany(CompanyNameToCheck);
        exit(not AdditionEntry.IsEmpty());
    end;

    local procedure AdditionSetupExists(CompanyNameToCheck: Text[30]): Boolean
    var
        Addition: Record HISAddition;
        AdditionRate: Record HISAdditionRate;
    begin
        AdditionRate.ChangeCompany(CompanyNameToCheck);
        Addition.ChangeCompany(CompanyNameToCheck);
        Addition.SetRange(Level, Enum::HISAdditionLevel::LevelOne);
        if Addition.FindSet() then
            repeat
                AdditionRate.SetRange(AdditionCode, Addition.Code);
                if AdditionRate.FindSet() then
                    repeat
                        if AdditionRate.AdditionPercentage <> 0 then
                            exit(true);
                    until AdditionRate.Next() = 0;
            until Addition.Next() = 0;

        exit(false);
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
