tableextension 50300 "50300.ExcelBuffer.TableExt.al" extends "Excel Buffer"
{
    procedure AddNewSheet(SheetName: Text[250])
    begin
        ERROR('Multiple Sheet-Names not supported');
        IF SheetName = '' THEN
            ERROR(Text002);

        // IF ISNULL(XlWrkBkWriter) THEN BEGIN
        //     Rec.CreateBook('', SheetName);
        //     Rec.ActiveSheetName := SheetName; //first sheet activated
        // END ELSE BEGIN
        //     WHILE XlWrkBkWriter.HasWorksheet(SheetName) DO BEGIN
        //         IF NOT FirstIncrement THEN BEGIN
        //             SheetName := SheetName + '-01';
        //             FirstIncrement := TRUE;
        //         END ELSE BEGIN
        //             SheetName := INCSTR(SheetName);
        //         END;
        //     END;
        //     XlWrkShtWriter := XlWrkBkWriter.AddWorksheet(SheetName);
        //     FirstIncrement := FALSE;
        //     //ActiveSheetName := SheetName; //last sheet activated
        // END;

        // WriteSheet('', COMPANYNAME, USERID);
        // DELETEALL;
        // ClearNewRow;

    end;

    var
        Text002: Label 'You must enter an Excel worksheet name.';
        FirstIncrement: Boolean;
    //     XlWrkBkWriter: DotNet 'Microsoft.Dynamics.Nav.OpenXml.Spreadsheet.WorkbookWriter.Microsoft.Dynamics.Nav.OpenXml, Version=14.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35';
    // XlWrkShtWriter: DotNet 'Microsoft.Dynamics.Nav.OpenXml.Spreadsheet.WorksheetWriter.Microsoft.Dynamics.Nav.OpenXml, Version=14.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35';
}
