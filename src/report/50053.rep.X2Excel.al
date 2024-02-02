Report 50053 X2Excel
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-07-01  DAKO                 New Object.

    Caption = 'X2Excel';
    ProcessingOnly = true;
    UseRequestPage = true;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));

            trigger OnAfterGetRecord()
            var
                RecRef: RecordRef;
                FieldRef1: FieldRef;
                FieldRef2: FieldRef;
                FieldRef3: FieldRef;
                FieldRef4: FieldRef;
                FieldRef5: FieldRef;
                FieldRef6: FieldRef;
                FieldRef7: FieldRef;
                FieldRefText1: Text[50];
                FieldRefText2: Text[50];
                FieldRefText3: Text[50];
                FieldRefText4: Text[50];
                FieldRefText5: Text[50];
                FieldRefText6: Text[50];
                FieldRefText7: Text[50];
                f: Dialog;
                CurrFieldRefText1: Text[50];
                CurrFieldRefTextOld: Text[50];
                MainRow: Integer;
                txtSubStr: Label '''';
            begin
                if not bImport then begin
                    GlobalLanguage(1033);

                    RecRef.Open(ExMapHeader."Main Table No.");
                    if CompName <> '' then
                        RecRef.ChangeCompany(CompName);
                    //MESSAGE(STRSUBSTNO(ExMapHeader."View Formula",ParameterValue,'','','','',DateFilterText,PeriodFilterText));
                    RecRef.SetView(StrSubstNo(ExMapHeader."View Formula", ParameterValue, '', '', '', '', DateFilterText, PeriodFilterText));
                    if ExMapHeader."Key Index" <> 0 then
                        RecRef.CurrentKeyIndex(ExMapHeader."Key Index");
                    GlobalLanguage(1031);
                    if RecRef.FindSet then begin

                        GlobalLanguage(1033);
                        if ExMapHeader."Main Field No." <> 0 then begin
                            FieldRef1 := RecRef.Field(ExMapHeader."Main Field No.");
                            FieldRefText1 := Format(FieldRef1.Value);
                        end;
                        if ExMapHeader."Main Field 2 No." <> 0 then begin
                            FieldRef2 := RecRef.Field(ExMapHeader."Main Field 2 No.");
                            FieldRefText2 := Format(FieldRef2.Value);
                        end;
                        if ExMapHeader."Main Field 3 No." <> 0 then begin
                            FieldRef3 := RecRef.Field(ExMapHeader."Main Field 3 No.");
                            FieldRefText3 := Format(FieldRef3.Value);
                        end;
                        if ExMapHeader."Main Field 4 No." <> 0 then begin
                            FieldRef4 := RecRef.Field(ExMapHeader."Main Field 4 No.");
                            FieldRefText4 := Format(FieldRef4.Value);
                        end;
                        if ExMapHeader."Main Field 5 No." <> 0 then begin
                            FieldRef5 := RecRef.Field(ExMapHeader."Main Field 5 No.");
                            FieldRefText5 := Format(FieldRef5.Value);
                        end;
                        if ExMapHeader."Main Field 6 No." <> 0 then begin
                            FieldRef6 := RecRef.Field(ExMapHeader."Main Field 6 No.");
                            FieldRefText6 := Format(FieldRef6.Value);
                        end;
                        if ExMapHeader."Main Field 7 No." <> 0 then begin
                            FieldRef7 := RecRef.Field(ExMapHeader."Main Field 7 No.");
                            FieldRefText7 := Format(FieldRef7.Value);
                        end;
                        GlobalLanguage(1031);
                        if ExMapHeader."New Tab Main Field Ref." <> 0 then begin
                            if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field No." then
                                CurrFieldRefTextOld := FieldRefText1;
                            if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 2 No." then
                                CurrFieldRefTextOld := FieldRefText2;
                            if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 3 No." then
                                CurrFieldRefTextOld := FieldRefText3;
                            if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 4 No." then
                                CurrFieldRefTextOld := FieldRefText4;
                            if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 5 No." then
                                CurrFieldRefTextOld := FieldRefText5;
                            if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 6 No." then
                                CurrFieldRefTextOld := FieldRefText6;
                            if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 7 No." then
                                CurrFieldRefTextOld := FieldRefText7;
                            CurrFieldRefText1 := CurrFieldRefTextOld;
                        end else begin
                            CurrFieldRefText1 := FieldRefText1;
                            CurrFieldRefTextOld := FieldRefText1;
                        end;
                        f.Open('Daten werden exportiert: Zeile #######1# Spalte #######2#');
                        if not ExMapHeader."No Header Info" then begin
                            InsertHeader;
                            Row := 6;
                        end else
                            Row := 1;
                        Row := 6;
                        repeat
                            Row += 1;
                            MainRow := Row;
                            NextColumn := 1;
                            GlobalLanguage(1033);
                            if ExMapHeader."Main Field No." <> 0 then begin
                                FieldRef1 := RecRef.Field(ExMapHeader."Main Field No.");
                                FieldRefText1 := Format(FieldRef1.Value);
                                if Format(FieldRef1.Type) in ['Integer', 'Decimal'] then begin
                                    if (FieldRefText1 = '') then
                                        FieldRefText1 := '0';
                                end else
                                    if StrPos(FieldRefText1, txtSubStr) <> 0 then
                                        FieldRefText1 := DelChr(FieldRefText1, '<', txtSubStr);
                            end;
                            if ExMapHeader."Main Field 2 No." <> 0 then begin
                                FieldRef2 := RecRef.Field(ExMapHeader."Main Field 2 No.");
                                FieldRefText2 := Format(FieldRef2.Value);
                                if Format(FieldRef2.Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText2 = '') then
                                        FieldRefText2 := '0';
                            end;
                            if ExMapHeader."Main Field 3 No." <> 0 then begin
                                FieldRef3 := RecRef.Field(ExMapHeader."Main Field 3 No.");
                                FieldRefText3 := Format(FieldRef3.Value);
                                if Format(FieldRef3.Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText3 = '') then
                                        FieldRefText3 := '0';
                            end;
                            if ExMapHeader."Main Field 4 No." <> 0 then begin
                                FieldRef4 := RecRef.Field(ExMapHeader."Main Field 4 No.");
                                FieldRefText4 := Format(FieldRef4.Value);
                                if Format(FieldRef4.Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText4 = '') then
                                        FieldRefText4 := '0';
                            end;
                            if ExMapHeader."Main Field 5 No." <> 0 then begin
                                FieldRef5 := RecRef.Field(ExMapHeader."Main Field 5 No.");
                                FieldRefText5 := Format(FieldRef5.Value);
                                if Format(FieldRef5.Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText5 = '') then
                                        FieldRefText5 := '0';
                            end;
                            if ExMapHeader."Main Field 6 No." <> 0 then begin
                                FieldRef6 := RecRef.Field(ExMapHeader."Main Field 6 No.");
                                FieldRefText6 := Format(FieldRef6.Value);
                                if Format(FieldRef6.Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText6 = '') then
                                        FieldRefText6 := '0';
                            end;
                            if ExMapHeader."Main Field 7 No." <> 0 then begin
                                FieldRef7 := RecRef.Field(ExMapHeader."Main Field 7 No.");
                                FieldRefText7 := Format(FieldRef7.Value);
                                if Format(FieldRef7.Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText7 = '') then
                                        FieldRefText7 := '0';
                            end;
                            GlobalLanguage(1031);


                            if ExMapHeader."New Tab Main Field Ref." <> 0 then begin
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field No." then
                                    CurrFieldRefTextOld := FieldRefText1;
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 2 No." then
                                    CurrFieldRefTextOld := FieldRefText2;
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 3 No." then
                                    CurrFieldRefTextOld := FieldRefText3;
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 4 No." then
                                    CurrFieldRefTextOld := FieldRefText4;
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 5 No." then
                                    CurrFieldRefTextOld := FieldRefText5;
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 6 No." then
                                    CurrFieldRefTextOld := FieldRefText6;
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 7 No." then
                                    CurrFieldRefTextOld := FieldRefText7;
                            end else begin
                                CurrFieldRefTextOld := FieldRefText1;
                            end;

                            if CurrFieldRefText1 <> CurrFieldRefTextOld then begin
                                if ExMapHeader."New Tab per Record" then begin
                                    AddTotals;
                                    ExcelBuf.AddNewSheet(CurrFieldRefText1);
                                    CurrFieldRefText1 := CurrFieldRefTextOld;
                                    ExcelBuf.DeleteAll;
                                    Row := 6;
                                    InsertHeader;
                                    bHeadline := true;
                                    EnterCellMapped(Row, NextColumn, FieldRefText1, FieldRefText2, FieldRefText3, FieldRefText4, FieldRefText5, FieldRefText6, FieldRefText7, true, false, false, 0);
                                    bHeadline := false;
                                    Row += 1;
                                    MainRow := Row;
                                end;
                            end;
                            EnterCellMapped(Row, NextColumn, FieldRefText1, FieldRefText2, FieldRefText3, FieldRefText4, FieldRefText5, FieldRefText6, FieldRefText7, false, false, false, 0);
                            WriteKeys(Row, RecRef.RecordId);
                            f.Update(1, Row);
                            f.Update(2, NextColumn);
                            if ExMapHeader."Detail Table No." <> 0 then begin
                                Row += 1;
                                if InsertMappedDetails(NextColumn, Row, false, FieldRefText1, FieldRefText2, FieldRefText3, FieldRefText4, FieldRefText5, FieldRefText6, FieldRefText7, ExMapHeader."Detail Table No.", MainRow) then
                                    Row += 1;
                            end;
                        until RecRef.Next = 0;
                        RowRangeEnd := Row;
                        AddTotals;
                        if ExMapHeader."New Tab per Record" then
                            ExcelBuf.AddNewSheet(CurrFieldRefText1)
                        else
                            ExcelBuf.AddNewSheet(ExMapHeader.Description);
                        f.Close;
                    end else
                        Error(TextErr04, RecRef.GetFilters);
                end;
            end;

            trigger OnPreDataItem()
            var
                ImportReportNo: Integer;
                SelectedFileName: Text[250];
                MoreSheets: Boolean;
                StartImport: Boolean;
                lInS: InStream;
            begin
                RecIDCol := GetRecIDCol;
                if bImport then begin
                    // SelectedFileName := OpenFile('Excel Import', '', 2, '*.*', 0);
                    // if SelectedFileName = '' then
                    //     CurrReport.Quit;
                    Clear(ExcelBuf);
                    ExcelBuf.DeleteAll;
                    IF ExMapHeader."Import Sheet Name" <> '' then begin
                        ;
                        MyFileName := UploadFileIntoExcelBuffer(SelectedFileName, ExMapHeader."Import Sheet Name");
                        if MyFileName = '' then
                            CurrReport.Quit;
                    END ELSE BEGIN
                        ;
                        //MyFileName := FileMgt.UploadFileSilentToServerPath(SelectedFileName, '');
                        //(GetSheetsNames(MyFileName);
                        GetSheetNamesFromExcelBuffer(ExcelBuf, lInS, TempNameValueBuffer);
                        MoreSheets := TempNameValueBuffer.Count > 1;
                        IF MoreSheets then
                            if TempNameValueBuffer.FindSet then
                                repeat
                                    StartImport := Confirm('Import Sheet %1?', true, TempNameValueBuffer.Value);
                                    if StartImport then begin
                                        Clear(ExcelBuf);
                                        ExcelBuf.DeleteAll;
                                        MyFileName := UploadFileIntoExcelBuffer(SelectedFileName, TempNameValueBuffer.Value);
                                        if MyFileName = '' then
                                            CurrReport.Quit;

                                        if not ExMapHeader."Import Only" then begin
                                            if not ExMapHeader."No Header Info" then begin
                                                ExcelBuf.Get(1, 2);
                                                Evaluate(ImportReportNo, ExcelBuf."Cell Value as Text");
                                                if ImportReportNo <> ReportNo then
                                                    Error(TextErr03, ImportReportNo, ReportNo);
                                            end;
                                            ImportFields;
                                        end else
                                            ImportOnlyFields;
                                        ExcelBuf.CloseBook;
                                    end;
                                until TempNameValueBuffer.Next = 0;
                        // if not FileMgt.DeleteServerFile(MyFileName) then
                        //     Message('Server File %1 could not be deleted', MyFileName);
                    end;
                end else begin
                    if ExMapHeader."No Header Info" then
                        Row := 1
                    else
                        Row := 6;
                    NextColumn := 1;
                    SetHeadlines;
                    RowRangeSTart := 1
                end;
                if ((StrPos(ExMapHeader."View Formula", '%1') <> 0) and (ParameterValue = '')) then
                    Error('Bitte Parameterwert angeben');
                if ((StrPos(ExMapHeader."View Formula", '%6') <> 0) and (DateFilterText = '')) then
                    Error('Bitte Datumsfilter angeben');
                PeriodFilterText := GetPeriodFilterText;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Parameters)
                {
                    Caption = 'Parameters';
                    Visible = true;
                    field("Parameter Value"; ParameterValue)
                    {
                        CaptionClass = '1,5,,' + ParameterValueCaption;
                        Caption = 'Parameter Value';
                        Visible = bShowParameter;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            RecRef: RecordRef;
                            VarRecRef: Variant;
                            FldRef: FieldRef;
                        begin
                            RecRef.Open(ExMapHeader."Main Table No.");
                            VarRecRef := RecRef;

                            if PAGE.RunModal(0, VarRecRef) = ACTION::LookupOK then begin
                                GlobalLanguage(1033);
                                RecRef := VarRecRef;
                                FldRef := RecRef.Field(ExMapHeader."Parameter Field No.");
                                ParameterValue := Format(FldRef.Value);
                                GlobalLanguage(1031);
                            end;
                        end;
                    }
                    field("Date Filter Text"; DateFilterText)
                    {
                        CaptionClass = '1,5,,' + DateFilterValueCaption;
                        Caption = 'Date Filter Text';
                        Visible = bShowDateFilter;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            bShowDateFilter := true;
            bShowParameter := false;
            //IF ExMapHeader."Date Filter Field No." <> 0 THEN
            //  bShowDateFilter := TRUE;
            DateFilterValueCaption := txtDateFilter;
            if ExMapHeader."Parameter Field No." <> 0 then
                bShowParameter := true;
        end;
    }

    labels
    {
    }

    trigger OnPostReport()
    var
        ExMap: Record "HISExcel Mapping";
    begin
        if not bImport then begin
            //
            ExcelBuf.CloseBook;

            ExcelBuf.OpenExcel;
            //ExcelBuf.HideColumn(GetxColID(RecIDCol));
            HideColumns;
            //ExcelBuf.ProtectColumn('A');
            //ExcelBuf.
            /*
            ExcelBuf.UpdateBookStream(;

            ExMap.SETRANGE("Report No.",ReportNo);
            ExMap.SETRANGE("Field Type",ExMap."Field Type"::Input);
              IF ExMap.FINDSET THEN REPEAT
                ExcelBuf.BorderAround(STRSUBSTNO('%1%2:%3%4',GetxColID(ExMap.Position),RowRangeSTart,GetxColID(ExMap.Position),RowRangeEnd));
              UNTIL ExMap.NEXT = 0;
            ExcelBuf.GiveUserControl;
            //
            */
        end;// ELSE BEGIN
        if ExMapHeader."Post-Processing Codeunit" <> 0 then
            CODEUNIT.Run(ExMapHeader."Post-Processing Codeunit");
        //END;

    end;

    trigger OnPreReport()
    begin
        if ExMapHeader."Pre-Processing Codeunit" <> 0 then
            CODEUNIT.Run(ExMapHeader."Pre-Processing Codeunit");
        CompName := CompanyName;
        if ExMapHeader.Company <> '' then
            if CompanyName <> ExMapHeader.Company then
                if not Confirm('Achtung, es werden Daten eines anderen Mandanten exportiert: %1', false, ExMapHeader.Company) then
                    CurrReport.Break
                else
                    CompName := ExMapHeader.Company;
    end;

    var
        ColumnValuesDisplayed: array[10, 10] of Decimal;
        ColumnTextDisplayed: array[10, 10] of Text;
        EvalTemplateCode: Code[20];
        i: Integer;
        j: Integer;
        EvalTemplate: Record "KVSPSAEvaluation Template";
        ExcelBuf: Record "Excel Buffer" temporary;
        Row: Integer;
        NextColumn: Integer;
        C_KVS_ValuePercTxt: Label '%1%';
        tNumFormat: Label '#,##0.00';
        NextLineNo: Integer;
        bHeadline: Boolean;
        MainTableNo: Integer;
        MainFieldNo: Integer;
        ReportNo: Integer;
        ExMapHeader: Record "HISExcel Mapping Header";
        RowRangeSTart: Integer;
        RowRangeEnd: Integer;
        bImport: Boolean;
        MyFileName: Text[250];
        tIntFormat: Label '#0';
        Text003: Label 'Text Files (*.txt)|*.txt|All Files (*.*)|*.*';
        Text004: Label 'Microsoft Excel Files (*.xl*)|*.xl*|All Files (*.*)|*.*';
        Text005: Label 'Word Documents (*.doc)|*.doc|All Files (*.*)|*.*';
        Text006: Label 'XML files (*.xml)|*.xml|All Files (*.*)|*.*';
        Text007: Label 'HTM files (*.htm)|*.htm|All Files (*.*)|*.*';
        Text008: Label 'XML Schema Files (*.xsd)|*.xsd|All Files (*.*)|*.*';
        Text009: Label 'XSL Transform Files(*.xslt)|*.xslt|All Files (*.*)|*.*';
        TextErr01: Label 'Main Field %1 was not found in Excel Sheet.';
        ParameterValue: Text[50];
        ParameterValueCaption: Text[100];
        DateFilterText: Text[50];
        DateFilterValueCaption: Text[100];
        TextErr02: Label 'Import Reference Error: There are multiple records found in view %1 of Table %2';
        PeriodFilterText: Text[30];

        bShowParameter: Boolean;

        bShowDateFilter: Boolean;
        TextMes01: Label 'Warning: There are multiple Records for Input Field of Table %2 in View %1';
        TempNameValueBuffer: Record "Name/Value Buffer" temporary;
        TextErr03: Label 'The File you want to import is assigned to Report %1. It is not possible to import with Report %2';
        NoOfChangedFields: Integer;
        TextErr04: Label 'No records found in Filter %1';
        Text010: Label '%1 imported Values changed.';
        RecIDCol: Integer;
        txtDateFilter: Label 'Date Filter';
        FieldClass: Text[30];
        FileMgt: Codeunit "File Management";
        NoOfDeletedrecords: Integer;
        CompName: Text[50];

    local procedure UploadFileIntoExcelBuffer(pFileName: Text[250]; pSheetName: Text[50]): Text[250]
    var
        InS: InStream;
    begin
        IF UploadIntoStream('Excel File', '', '', pFileName, InS) THEN BEGIN
            ExcelBuf.DELETEALL;
            ExcelBuf.OpenBookStream(InS, pSheetName);
            ExcelBuf.ReadSheet();
            Exit(pFileName);
        END ELSE
            EXIT('');

    end;

    local procedure GetSheetNamesFromExcelBuffer(var pExcelBuf: Record "Excel Buffer"; var pInS: InStream; var pValueBuffer: Record "Name/Value Buffer")
    begin
        pExcelBuf.GetSheetsNameListFromStream(pInS, pValueBuffer);
    end;


    local procedure SetHeadlines()
    var
    begin
        if not bImport then begin
            bHeadline := true;
            EnterCellMapped(Row, NextColumn, '', '', '', '', '', '', '', true, false, false, 1);
            bHeadline := false;
        end;
    end;

    local procedure EnterCell(RowNo: Integer; var ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; Itallic: Boolean; UnderLine: Boolean; CellType: Option Number,Text,Date,Time; NumberFormat: Text[30])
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
            ExcelBuf.NumberFormat := NumberFormat;
        ExcelBuf."Cell Type" := CellType;
        ExcelBuf.Insert;
        ColumnNo += 1;
    end;

    local procedure EnterCellMapped(RowNo: Integer; var ColumnNo: Integer; pKey1: Text[250]; pKey2: Text[250]; pKey3: Text[250]; pKey4: Text[250]; pKey5: Text[250]; pKey6: Text[250]; pKey7: Text[250]; Bold: Boolean; Itallic: Boolean; UnderLine: Boolean; CellType: Option Number,Text,Date,Time)
    begin
        if bHeadline then
            InsertMappedField(ColumnNo, Row, true, pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7)
        else
            InsertMappedField(ColumnNo, Row, false, pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7);
    end;

    local procedure EnterFormula(RowNo: Integer; var ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; UnderLine: Boolean; NumberFormat: Text[30])
    begin
        ExcelBuf.Init;
        ExcelBuf.Validate("Row No.", RowNo);
        ExcelBuf.Validate("Column No.", ColumnNo);
        ExcelBuf."Cell Value as Text" := '';
        ExcelBuf.Formula := CellValue; // is converted to formula later.
        ExcelBuf.Bold := Bold;
        ExcelBuf.Underline := UnderLine;
        ExcelBuf.NumberFormat := NumberFormat;
        ExcelBuf.Insert;
        ColumnNo += 1;
    end;

    local procedure EnterFormulaMapped(RowNo: Integer; var ColumnNo: Integer; pKey1: Text[250]; pKey2: Text[250]; pKey3: Text[250]; pKey4: Text[250]; pKey5: Text[250]; pKey6: Text[250]; pKey7: Text[250]; Bold: Boolean; UnderLine: Boolean; NumberFormat: Text[30])
    begin
        if bHeadline then
            InsertMappedField(ColumnNo, Row, true, pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7)
        else
            InsertMappedField(ColumnNo, Row, false, pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7);
    end;

    local procedure GetxColID(pColumn: Integer) pXColID: Text[10]
    var
        x: Integer;
        i: Integer;
        y: Integer;
        c: Char;
        t: Text[30];
    begin
        pXColID := '';
        x := pColumn;
        while x > 26 do begin
            y := x mod 26;
            if y = 0 then
                y := 26;
            c := 64 + y;
            i := i + 1;
            t[i] := c;
            x := (x - y) div 26;
        end;
        if x > 0 then begin
            c := 64 + x;
            i := i + 1;
            t[i] := c;
        end;
        for x := 1 to i do
            pXColID[x] := t[1 + i - x];
    end;

    local procedure InsertMappedField(var pColumnNo: Integer; pRowNo: Integer; bHeadline: Boolean; pKey1: Text[250]; pKey2: Text[250]; pKey3: Text[250]; pKey4: Text[250]; pKey5: Text[250]; pKey6: Text[250]; pKey7: Text[250]): Boolean
    var
        ExMap: Record "HISExcel Mapping";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        FieldType: Text[30];
        OldPos: Integer;
        Dif: Integer;
        SwitchLanguage: Boolean;
        RefRecRef: RecordRef;
        RefFieldRef1: FieldRef;
        RefFieldRef2: FieldRef;
        RefFieldRef3: FieldRef;
        RefFieldRef4: FieldRef;
        RefFieldRef5: FieldRef;
        RefFieldRef6: FieldRef;
        RefFieldRef7: FieldRef;
        RefExMap: Record "HISExcel Mapping";
        TempExMap: Record "HISExcel Mapping";
        tKey1: Text[250];
        tKey2: Text[250];
        tKey3: Text[250];
        tKey4: Text[250];
        tKey5: Text[250];
        tKey6: Text[250];
        tKey7: Text[250];
        lDec: Decimal;
        lInt: Integer;
        lBool: Boolean;
        KeyWritten: Boolean;
        RelatedToDetail: Boolean;
    begin
        ExMap.Reset;
        ExMap.SetRange("Report No.", ReportNo);
        if ExMap.FindSet then begin
            repeat
                SwitchLanguage := false;
                if (ExMap."Source Table No." = ExMapHeader."Main Table No.") and
                   ((ExMap."Source Field No." = ExMapHeader."Main Field No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 2 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 3 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 4 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 5 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 6 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 7 No.")) then
                    SwitchLanguage := true;

                if SwitchLanguage then
                    GlobalLanguage(1033)
                else
                    GlobalLanguage(1031);
                pColumnNo := ExMap.Position;

                if bHeadline then begin
                    EnterCell(pRowNo, pColumnNo, ExMap.Headline, true, false, false, 1, '');
                end else begin
                    if ExMapHeader."Detail Table No." <> ExMap."Source Table No." then begin
                        case ExMap."Field Type" of
                            ExMap."Field Type"::Export:
                                begin
                                    RelatedToDetail := IsRelatedToDetail(ExMap);
                                    if not RelatedToDetail then
                                        if ExMap."Related to Position" <> 0 then begin
                                            TempExMap := ExMap;
                                            tKey1 := pKey1;
                                            tKey2 := pKey2;
                                            tKey3 := pKey3;
                                            tKey4 := pKey4;
                                            tKey5 := pKey5;
                                            tKey6 := pKey6;
                                            tKey7 := pKey7;
                                            GetKeysForRefRec(tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, TempExMap);
                                            RecRef.Open(ExMap."Source Table No.");
                                            if CompName <> '' then
                                                RecRef.ChangeCompany(CompName);
                                            RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, DateFilterText, PeriodFilterText));
                                        end else begin
                                            RecRef.Open(ExMap."Source Table No.");
                                            if CompName <> '' then
                                                RecRef.ChangeCompany(CompName);
                                            RecRef.SetView(StrSubstNo(ExMap."View Formula", pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7, '', DateFilterText, PeriodFilterText));
                                        end;
                                    if not RelatedToDetail then
                                        if not RecRef.IsEmpty then begin
                                            if ExMap."Find last Record" then
                                                RecRef.FindLast
                                            else
                                                RecRef.FindFirst;
                                            if ExMap.Count then
                                                EnterCell(pRowNo, pColumnNo, Format(RecRef.Count), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tIntFormat)
                                            else begin
                                                FieldRef := RecRef.Field(ExMap."Source Field No.");
                                                FieldType := Format(FieldRef.Type);
                                                FieldClass := Format(FieldRef.Class);
                                                if FieldClass = 'FlowField' then begin
                                                    FieldRef.SetFilter(DateFilterText);
                                                    FieldRef.CalcField;
                                                end;
                                                if FieldType = 'Integer' then begin
                                                    if ExMap."Source Table No." <> ExMapHeader."Detail Table No." then
                                                        if ExMapHeader."Detail Table No." <> 0 then
                                                            FieldRef.CalcSum;
                                                    if ExMap."Change Sign" then begin
                                                        lInt := FieldRef.Value;
                                                        lInt := lInt * (-1);
                                                        EnterCell(pRowNo, pColumnNo, Format(lInt), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tIntFormat);
                                                    end else
                                                        EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tIntFormat);
                                                end;
                                                if FieldType = 'Decimal' then begin
                                                    if ExMap."Source Table No." <> ExMapHeader."Detail Table No." then
                                                        if FieldClass <> 'FlowField' then  // DAKO++
                                                            FieldRef.CalcSum;
                                                    if ExMap."Change Sign" then begin
                                                        lDec := FieldRef.Value;
                                                        lDec := lDec * (-1);
                                                        EnterCell(pRowNo, pColumnNo, Format(lDec), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tNumFormat)
                                                    end else
                                                        EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tNumFormat);
                                                end;
                                                if FieldType in ['Code', 'Text', 'Option'] then
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                                if FieldType in ['Date', 'DateTime'] then
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 2, '');
                                                if FieldType = 'Boolean' then begin
                                                    lBool := FieldRef.Value;
                                                    if ExMap."Change Sign" then
                                                        lBool := not lBool;
                                                    EnterCell(pRowNo, pColumnNo, Format(lBool), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                                end;
                                            end;
                                        end else
                                            pColumnNo += 1;
                                    RecRef.Close;
                                end;
                            ExMap."Field Type"::Input:
                                begin
                                    if ExMap."Source Field No." <> 0 then begin
                                        if ExMap."Related to Position" <> 0 then begin
                                            TempExMap := ExMap;
                                            tKey1 := pKey1;
                                            tKey2 := pKey2;
                                            tKey3 := pKey3;
                                            tKey4 := pKey4;
                                            tKey5 := pKey5;
                                            tKey6 := pKey6;
                                            tKey7 := pKey7;
                                            GetKeysForRefRec(tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, TempExMap);
                                            RecRef.Open(ExMap."Source Table No.");
                                            if CompName <> '' then
                                                RecRef.ChangeCompany(CompName);
                                            RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, DateFilterText, PeriodFilterText));
                                        end else begin
                                            RecRef.Open(ExMap."Source Table No.");
                                            if CompName <> '' then
                                                RecRef.ChangeCompany(CompName);
                                            RecRef.SetView(StrSubstNo(ExMap."View Formula", pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7, '', DateFilterText, PeriodFilterText));
                                        end;
                                        if not RecRef.IsEmpty then begin
                                            if ExMap."Find last Record" then
                                                RecRef.FindLast
                                            else
                                                RecRef.FindFirst;
                                            FieldRef := RecRef.Field(ExMap."Source Field No.");
                                            FieldType := Format(FieldRef.Type);
                                            FieldClass := Format(FieldRef.Class);
                                            if FieldClass = 'FlowField' then
                                                FieldRef.CalcField;
                                            if FieldType = 'Integer' then begin
                                                if ExMap."Source Table No." <> ExMapHeader."Detail Table No." then
                                                    FieldRef.CalcSum;
                                                if ExMap."Change Sign" then begin
                                                    lInt := FieldRef.Value;
                                                    lInt := lInt * (-1);
                                                    EnterCell(pRowNo, pColumnNo, Format(lInt), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tIntFormat);
                                                end else
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tIntFormat);
                                            end;
                                            if FieldType = 'Decimal' then begin
                                                if ExMap."Source Table No." <> ExMapHeader."Detail Table No." then
                                                    FieldRef.CalcSum;
                                                if ExMap."Change Sign" then begin
                                                    lDec := FieldRef.Value;
                                                    lDec := lDec * (-1);
                                                    EnterCell(pRowNo, pColumnNo, Format(lDec), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tNumFormat)
                                                end else
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tNumFormat);
                                            end;
                                            if FieldType in ['Code', 'Text', 'Option'] then
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                            if FieldType in ['Date', 'DateTime'] then
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 2, '');
                                            if FieldType = 'Boolean' then begin
                                                lBool := FieldRef.Value;
                                                if ExMap."Change Sign" then
                                                    lBool := not lBool;
                                                EnterCell(pRowNo, pColumnNo, Format(lBool), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                            end;
                                        end else
                                            pColumnNo += 1;
                                        RecRef.Close;
                                    end else
                                        EnterCell(pRowNo, pColumnNo, '', ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, '');
                                end;

                            ExMap."Field Type"::Formula:
                                begin
                                    EnterFormula(pRowNo, pColumnNo, Format(StrSubstNo(ExMap.Formula, pRowNo)), ExMap.Bold, ExMap.Underline, tNumFormat);
                                end;
                        end; //CASE
                    end;
                end;
            until (ExMap.Next = 0);
            exit(true);
        end;
        exit(false);
    end;

    local procedure InsertMappedDetails(var pColumnNo: Integer; var pRowNo: Integer; bHeadline: Boolean; pKey1: Text[250]; pKey2: Text[250]; pKey3: Text[250]; pKey4: Text[250]; pKey5: Text[250]; pKey6: Text[250]; pKey7: Text[250]; pSourceTable: Integer; MainRowNo: Integer): Boolean
    var
        ExMap: Record "HISExcel Mapping";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        FieldType: Text[30];
        OldPos: Integer;
        Dif: Integer;
        SwitchLanguage: Boolean;
        RefRecRef: RecordRef;
        RefFieldRef1: FieldRef;
        RefFieldRef2: FieldRef;
        RefFieldRef3: FieldRef;
        RefFieldRef4: FieldRef;
        RefFieldRef5: FieldRef;
        RefFieldRef6: FieldRef;
        RefFieldRef7: FieldRef;
        RefExMap: Record "HISExcel Mapping";
        TempExMap: Record "HISExcel Mapping";
        tKey1: Text[250];
        tKey2: Text[250];
        tKey3: Text[250];
        tKey4: Text[250];
        tKey5: Text[250];
        tKey6: Text[250];
        tKey7: Text[250];
        lDec: Decimal;
        lInt: Integer;
        BeginRowNo: Integer;
        WrittenKeyRow: Integer;
        bKeysWritten: Boolean;
        bFormulaWritten: Boolean;
        bDetailsWritten: Boolean;
        lBool: Boolean;
    begin
        BeginRowNo := pRowNo;
        ExMap.Reset;
        ExMap.SetRange("Report No.", ReportNo);
        ExMap.SetRange("Source Table No.", pSourceTable);
        ExMap.SetFilter("Field Type", '<>%1', ExMap."Field Type"::Formula);
        bDetailsWritten := false;
        if ExMap.FindSet then begin
            repeat
                if (ExMap."Source Table No." = pSourceTable) then begin  //
                    SwitchLanguage := false;
                    if (ExMap."Source Table No." = ExMapHeader."Main Table No.") and
                       ((ExMap."Source Field No." = ExMapHeader."Main Field No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 2 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 3 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 4 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 5 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 6 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 7 No.")) then
                        SwitchLanguage := true;

                    if SwitchLanguage then
                        GlobalLanguage(1033)
                    else
                        GlobalLanguage(1031);
                    pColumnNo := ExMap.Position;

                    if bHeadline then begin
                        EnterCell(pRowNo, pColumnNo, ExMap.Headline, true, false, false, 1, '');
                    end else begin
                        case ExMap."Field Type" of
                            ExMap."Field Type"::Export:
                                begin
                                    if ExMap."Related to Position" <> 0 then begin
                                        TempExMap := ExMap;
                                        tKey1 := pKey1;
                                        tKey2 := pKey2;
                                        tKey3 := pKey3;
                                        tKey4 := pKey4;
                                        tKey5 := pKey5;
                                        tKey6 := pKey6;
                                        tKey7 := pKey7;
                                        GetKeysForRefRec(tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, TempExMap);
                                        RecRef.Open(ExMap."Source Table No.");
                                        if CompName <> '' then
                                            RecRef.ChangeCompany(CompName);
                                        RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, DateFilterText, PeriodFilterText));
                                    end else begin
                                        RecRef.Open(ExMap."Source Table No.");
                                        if CompName <> '' then
                                            RecRef.ChangeCompany(CompName);
                                        RecRef.SetView(StrSubstNo(ExMap."View Formula", pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7, '', DateFilterText, PeriodFilterText));
                                    end;
                                    if not RecRef.IsEmpty then begin
                                        RecRef.FindSet;
                                        repeat
                                            if (bKeysWritten = false) then begin
                                                WriteKeys(pRowNo, RecRef.RecordId);
                                                WriteFormula(ExMap, pRowNo, MainRowNo, MainRowNo + 1, MainRowNo + RecRef.Count);
                                                WriteFieldsRelatedToDetail(RecRef, ExMap, pRowNo);
                                                WrittenKeyRow := pRowNo;
                                            end;
                                            FieldRef := RecRef.Field(ExMap."Source Field No.");
                                            FieldType := Format(FieldRef.Type);
                                            FieldClass := Format(FieldRef.Class);
                                            if FieldClass = 'FlowField' then
                                                FieldRef.CalcField;

                                            if FieldType = 'Integer' then begin
                                                if ExMap."Change Sign" then begin
                                                    lInt := FieldRef.Value;
                                                    lInt := lInt * (-1);
                                                    EnterCell(pRowNo, pColumnNo, Format(lInt), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tIntFormat);
                                                end else
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tIntFormat);
                                            end;
                                            if FieldType = 'Decimal' then begin
                                                if ExMap."Change Sign" then begin
                                                    lDec := FieldRef.Value;
                                                    lDec := lDec * (-1);
                                                    EnterCell(pRowNo, pColumnNo, Format(lDec), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tNumFormat)
                                                end else
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tNumFormat);
                                            end;
                                            if FieldType in ['Code', 'Text', 'Option'] then
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                            if FieldType in ['Date', 'DateTime'] then
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 2, '');
                                            if FieldType = 'Boolean' then begin
                                                lBool := FieldRef.Value;
                                                if ExMap."Change Sign" then
                                                    lBool := not lBool;
                                                EnterCell(pRowNo, pColumnNo, Format(lBool), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                            end;
                                            pRowNo += 1;
                                            pColumnNo -= 1;
                                        until RecRef.Next = 0;
                                        if ExMap."Add Totals" then begin
                                            EnterFormula(MainRowNo, pColumnNo, StrSubstNo('SUM(%1%2:%3%4)', GetxColID(pColumnNo), BeginRowNo, GetxColID(pColumnNo), pRowNo - 1), true, false, tNumFormat);
                                        end;
                                        bKeysWritten := true;
                                        if ExMap.Next <> 0 then begin
                                            pRowNo := BeginRowNo;
                                            ExMap.Next(-1);
                                        end;
                                    end else
                                        pColumnNo += 1;

                                    RecRef.Close;
                                end;
                            ExMap."Field Type"::Input:
                                begin
                                    if ExMap."Source Field No." <> 0 then begin
                                        if ExMap."Related to Position" <> 0 then begin
                                            TempExMap := ExMap;
                                            tKey1 := pKey1;
                                            tKey2 := pKey2;
                                            tKey3 := pKey3;
                                            tKey4 := pKey4;
                                            tKey5 := pKey5;
                                            tKey6 := pKey6;
                                            tKey7 := pKey7;
                                            GetKeysForRefRec(tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, TempExMap);
                                            RecRef.Open(ExMap."Source Table No.");
                                            if CompName <> '' then
                                                RecRef.ChangeCompany(CompName);
                                            RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, DateFilterText, PeriodFilterText));
                                        end else begin
                                            RecRef.Open(ExMap."Source Table No.");
                                            if CompName <> '' then
                                                RecRef.ChangeCompany(CompName);
                                            RecRef.SetView(StrSubstNo(ExMap."View Formula", pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7, '', DateFilterText, PeriodFilterText));
                                        end;
                                        if not RecRef.IsEmpty then begin
                                            RecRef.FindSet;
                                            bDetailsWritten := true;
                                            repeat
                                                if (bKeysWritten = false) then begin
                                                    WriteKeys(pRowNo, RecRef.RecordId);
                                                    WriteFormula(ExMap, pRowNo, MainRowNo, MainRowNo + 1, MainRowNo + RecRef.Count);
                                                    WriteFieldsRelatedToDetail(RecRef, ExMap, pRowNo);
                                                    WrittenKeyRow := pRowNo;
                                                end;
                                                FieldRef := RecRef.Field(ExMap."Source Field No.");
                                                FieldType := Format(FieldRef.Type);
                                                FieldClass := Format(FieldRef.Class);
                                                if FieldClass = 'FlowField' then
                                                    FieldRef.CalcField;
                                                if FieldType = 'Integer' then begin
                                                    if ExMap."Change Sign" then begin
                                                        lInt := FieldRef.Value;
                                                        lInt := lInt * (-1);
                                                        EnterCell(pRowNo, pColumnNo, Format(lInt), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tIntFormat);
                                                    end else
                                                        EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tIntFormat);
                                                end;
                                                if FieldType = 'Decimal' then begin
                                                    if ExMap."Change Sign" then begin
                                                        lDec := FieldRef.Value;
                                                        lDec := lDec * (-1);
                                                        EnterCell(pRowNo, pColumnNo, Format(lDec), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tNumFormat)
                                                    end else
                                                        EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, tNumFormat);
                                                end;
                                                if FieldType in ['Code', 'Text', 'Option'] then
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                                if FieldType in ['Date', 'DateTime'] then
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 2, '');
                                                if FieldType = 'Boolean' then begin
                                                    lBool := FieldRef.Value;
                                                    if ExMap."Change Sign" then
                                                        lBool := not lBool;
                                                    EnterCell(pRowNo, pColumnNo, Format(lBool), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                                end;
                                                pRowNo += 1;
                                                pColumnNo -= 1;
                                            until RecRef.Next = 0;
                                            if ExMap."Add Totals" then begin
                                                EnterFormula(MainRowNo, pColumnNo, StrSubstNo('SUM(%1%2:%3%4)', GetxColID(pColumnNo), BeginRowNo, GetxColID(pColumnNo), pRowNo - 1), true, false, tNumFormat);
                                            end;
                                        end else
                                            pColumnNo += 1;
                                        RecRef.Close;
                                        bKeysWritten := true;
                                        bFormulaWritten := true;
                                        if ExMap.Next <> 0 then begin
                                            pRowNo := BeginRowNo;
                                            ExMap.Next(-1);
                                        end;
                                    end else
                                        EnterCell(pRowNo, pColumnNo, '', ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, '');
                                end;

                            ExMap."Field Type"::Formula:
                                begin
                                    EnterFormula(pRowNo, pColumnNo, Format(StrSubstNo(ExMap.Formula, pRowNo)), ExMap.Bold, ExMap.Underline, tNumFormat);
                                    if ExMap.Next <> 0 then begin
                                        pRowNo := BeginRowNo;
                                        ExMap.Next(-1);
                                    end;
                                end;
                        end; //CASE
                    end;
                end;
            until (ExMap.Next = 0);
            pRowNo -= 1;
            exit(bDetailsWritten);

        end;
        exit(bDetailsWritten);
    end;

    local procedure InsertHeader()
    begin
        NextColumn := 1;
        EnterCell(1, NextColumn, 'Report Nr.', true, false, false, 1, '');
        EnterCell(1, NextColumn, Format(ExMapHeader."Nr."), false, false, false, 1, '');
        NextColumn := 1;
        EnterCell(2, NextColumn, 'Name', true, false, false, 1, '');
        EnterCell(2, NextColumn, Format(ExMapHeader.Description), false, false, false, 1, '');
        NextColumn := 1;
        EnterCell(3, NextColumn, 'Datum', true, false, false, 1, '');
        EnterCell(3, NextColumn, Format(Today), false, false, false, 2, '');
        NextColumn := 1;
        EnterCell(4, NextColumn, 'UserID', true, false, false, 1, '');
        EnterCell(4, NextColumn, Format(UserId), false, false, false, 1, '');
        NextColumn := 1;
    end;

    procedure SetMainTable(pTableNo: Integer; pFieldNo: Integer; pReportNo: Integer; pImport: Boolean; pParameter: Text[50]; pParameterCaption: Text[100])
    begin
        ExMapHeader.Get(pReportNo);
        ExMapHeader.CalcFields("Parameter Field Name", "Date Filter Field Name");
        ReportNo := pReportNo;
        bImport := pImport;
        ParameterValue := pParameter;
        ParameterValueCaption := ExMapHeader."Parameter Field Name";
        DateFilterText := ExMapHeader."Date Filter";
        DateFilterValueCaption := ExMapHeader."Date Filter Field Name";
        if (bImport) and (ExMapHeader."Parameter Field No." = 0) then
            CurrReport.UseRequestPage(false);
    end;

    local procedure ImportFields()
    var
        ExMap: Record "HISExcel Mapping";
        TempExMap: Record "HISExcel Mapping";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        FieldType: Text[30];
        OldPos: Integer;
        Dif: Integer;
        tKey: Text[250];
        ValueVariant: Variant;
        DateValue: Date;
        OldDateValue: Date;
        tKey1: Text[50];
        tKey2: Text[50];
        tKey3: Text[50];
        tKey4: Text[50];
        tKey5: Text[50];
        tKey6: Text[50];
        tKey7: Text[50];
        f: Dialog;
        lInt: Integer;
        lOldInt: Integer;
        lDec: Decimal;
        lOldDec: Decimal;
        lOldTxt: Text[250];
        lRecID: RecordID;
        IsRelatedToMainTable: Boolean;
        lBool: Boolean;
        lOldBool: Boolean;
        OptionString: Text[250];
        OptionValue: Text[100];
        lNewTxt: Text[250];
        OptionPos: Integer;
        j: Integer;
        k: Integer;
        l: Integer;
        RecIDText: Text[100];
        IdFromImport: Boolean;
        KeyRef: KeyRef;
    begin

        if ExMapHeader."First Data Row" = 0 then begin
            if ExMapHeader."View Formula" <> '' then begin
                if CopyStr(ExMapHeader."View Formula", 1, 1) <> 'W' then begin
                    Evaluate(lInt, CopyStr(ExMapHeader."View Formula", 1, 1));
                    ExcelBuf.SetFilter("Row No.", '>%1', lInt);
                end else
                    ExcelBuf.SetFilter("Row No.", '>%1', 6);
            end else
                ExcelBuf.SetFilter("Row No.", '>%1', 6);
        end else begin
            ExcelBuf.SetFilter("Row No.", '>=%1', ExMapHeader."First Data Row");
        end;
        f.Open('Daten werden importiert: Zeile #######1# Spalte #######2#');
        if ExcelBuf.FindSet then
            repeat
                if ExMap.Get(ReportNo, ExcelBuf."Column No.") then begin
                    f.Update(1, ExcelBuf."Row No.");
                    f.Update(2, ExcelBuf."Column No.");
                    ExMap.CalcFields("Source Table Name");
                    if ExMap."Field Type" = ExMap."Field Type"::Input then begin
                        IdFromImport := false;
                        IsRelatedToMainTable := false;
                        if (ExMapHeader."Main Table No." <> ExMap."Source Table No.") and (ExMapHeader."Detail Table No." <> ExMap."Source Table No.") then begin
                            IsRelatedToMainTable := true;
                            if ExMap."Source Field No." <> 0 then begin
                                Evaluate(lRecID, Format(GetRecRef(ExMap, ExcelBuf)));
                                GetKeyValuesForRecRef(lRecID, tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7);
                                if ExMap."Related to Position" <> 0 then begin
                                    TempExMap := ExMap;
                                    GetKeysForRefRec(tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, TempExMap);
                                end;

                                RecRef.Open(ExMap."Source Table No.");
                                if CompName <> '' then
                                    RecRef.ChangeCompany(CompName);
                                RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, DateFilterText, PeriodFilterText));
                            end;
                        end else begin
                            RecIDText := '';
                            if ExMapHeader."Import Reference Column No." = 0 then
                                RecIDText := GetRecRef(ExMap, ExcelBuf);
                            if RecIDText <> '' then begin
                                Evaluate(lRecID, Format(RecIDText));
                                RecRef.Get(lRecID);
                                RecRef.SetRecFilter;
                            end else begin
                                // Get RecID from Import Fields
                                IdFromImport := true;
                                GetKeyValues(tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, ExcelBuf);
                                RecRef.Open(ExMap."Source Table No.");
                                if CompName <> '' then
                                    RecRef.ChangeCompany(CompName);
                                if ExMap."Source Table No." = ExMapHeader."Main Table No." then begin
                                    RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, DateFilterText, PeriodFilterText));
                                end else begin
                                    KeyRef := RecRef.KeyIndex(1);
                                    for l := 1 to KeyRef.FieldCount do begin
                                        FieldRef := KeyRef.FieldIndex(l);
                                        case l of
                                            1:
                                                FieldRef.Value := tKey1;
                                            2:
                                                FieldRef.Value := tKey2;
                                            3:
                                                FieldRef.Value := tKey3;
                                            4:
                                                FieldRef.Value := tKey4;
                                            5:
                                                FieldRef.Value := tKey5;
                                            6:
                                                FieldRef.Value := tKey6;
                                            7:
                                                FieldRef.Value := tKey7;
                                        end; //CASE
                                    end;
                                    if RecRef.IsEmpty then begin
                                        RecRef.Init;
                                        AssignKeyValuesToRecRef(RecRef, ExcelBuf."Row No.");  // Includes only Main Field No's, need to be Part of ExMap for Value Assignment to Primary Key, Integer by +10000
                                        RecRef.Insert(ExMapHeader."Run Insert Trigger");
                                    end;
                                end;
                            end;
                        end;
                        if (StrPos(GetRecRef(ExMap, ExcelBuf), ExMap."Source Table Name") <> 0) or (IsRelatedToMainTable) or (IdFromImport) then begin
                            if not RecRef.IsEmpty then begin
                                if RecRef.Count <> 1 then begin
                                    ExMap.CalcFields("Destination Table Name");
                                    Message('%1....%2', RecRef.GetFilters, lRecID);
                                    Error(TextErr02, RecRef.GetFilters, ExMap."Destination Table Name");
                                end;
                                if ExMap."Find last Record" then
                                    RecRef.FindLast
                                else
                                    RecRef.FindFirst;
                                if ExMap."Import Deletion" = ExMap."Import Deletion"::Record then begin
                                    RecRef.Delete(ExMap.Validation);
                                    NoOfDeletedrecords += 1;
                                end else begin
                                    FieldRef := RecRef.Field(ExMap."Destination Field No.");
                                    FieldType := Format(FieldRef.Type);
                                    FieldClass := Format(FieldRef.Class);
                                    if FieldClass = 'FlowField' then
                                        FieldRef.CalcField;

                                    case FieldType of
                                        'Date':
                                            begin
                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    DateValue := 0D;
                                                    ;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(DateValue)
                                                    else
                                                        FieldRef.Value := DateValue;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    ValueVariant := ExcelBuf."Cell Value as Text";
                                                    Evaluate(DateValue, ExcelBuf."Cell Value as Text");
                                                    ValueVariant := FieldRef.Value;
                                                    OldDateValue := ValueVariant;
                                                    if DateValue <> OldDateValue then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(DateValue)
                                                        else
                                                            FieldRef.Value := DateValue;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            end;
                                        'Integer':
                                            begin
                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    lInt := 0;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lInt)
                                                    else
                                                        FieldRef.Value := lInt;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    Evaluate(lInt, ExcelBuf."Cell Value as Text");
                                                    ValueVariant := FieldRef.Value;
                                                    lOldInt := ValueVariant;
                                                    if ExMap."Change Sign" then
                                                        lInt := lInt * (-1);
                                                    if lInt <> lOldInt then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(lInt)
                                                        else
                                                            FieldRef.Value := lInt;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            end;
                                        'Decimal':
                                            begin
                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    lDec := 0;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lDec)
                                                    else
                                                        FieldRef.Value := lDec;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    Evaluate(lDec, ExcelBuf."Cell Value as Text");
                                                    ValueVariant := FieldRef.Value;
                                                    lOldDec := ValueVariant;
                                                    if ExMap."Change Sign" then
                                                        lDec := lDec * (-1);
                                                    if lDec <> lOldDec then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(lDec)
                                                        else
                                                            FieldRef.Value := lDec;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            end;
                                        'Boolean':
                                            begin
                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    lBool := false;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lBool)
                                                    else
                                                        FieldRef.Value := lBool;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    ValueVariant := FieldRef.Value;
                                                    lOldBool := ValueVariant;
                                                    lBool := false;
                                                    case UpperCase(ExcelBuf."Cell Value as Text") of
                                                        'JA', 'YES', 'TRUE', '1':
                                                            lBool := true;

                                                    end;//CASE
                                                    if lBool <> lOldBool then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(lBool)
                                                        else
                                                            FieldRef.Value := lBool;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            end;
                                        'Option':
                                            begin
                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    lInt := 0;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lInt)
                                                    else
                                                        FieldRef.Value := lInt;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    ValueVariant := FieldRef.Value;
                                                    //EVALUATE(lOldTxt,ValueVariant);
                                                    lOldTxt := Format(ValueVariant);
                                                    OptionString := FieldRef.OptionCaption;
                                                    Evaluate(lNewTxt, ExcelBuf."Cell Value as Text");
                                                    if StrPos(OptionString, lNewTxt) <> 0 then begin
                                                        j := 1;
                                                        for k := 1 to StrLen(OptionString) do begin
                                                            if OptionString[k] = ',' then
                                                                j += 1;
                                                        end;
                                                        for k := 1 to j do begin
                                                            OptionValue := SelectStr(k, OptionString);
                                                            if OptionValue = lNewTxt then
                                                                OptionPos := k;
                                                        end;
                                                        if lOldTxt <> lNewTxt then begin
                                                            if ExMap.Validation then
                                                                FieldRef.Validate(OptionPos - 1)
                                                            else
                                                                FieldRef.Value := OptionPos - 1;
                                                            NoOfChangedFields += 1;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else begin
                                            if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                lOldTxt := '';
                                                if ExMap.Validation then
                                                    FieldRef.Validate(lOldTxt)
                                                else
                                                    FieldRef.Value := lOldTxt;
                                                NoOfChangedFields += 1;
                                            end else begin
                                                ValueVariant := FieldRef.Value;
                                                lOldTxt := ValueVariant;
                                                if ExcelBuf."Cell Value as Text" <> lOldTxt then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(CopyStr(ExcelBuf."Cell Value as Text", 1, FieldRef.Length))
                                                    else
                                                        FieldRef.Value := Format(CopyStr(ExcelBuf."Cell Value as Text", 1, FieldRef.Length));
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        end;
                                    end;//CASE
                                    RecRef.Modify;
                                end;
                            end;
                            //RecRef.CLOSE;
                        end;
                        RecRef.Close;
                    end;
                end;
            until ExcelBuf.Next = 0;
        f.Close;
        Message(Text010, NoOfChangedFields);
        if NoOfDeletedrecords <> 0 then
            Message('%1 Records deleted.', NoOfDeletedrecords);
    end;

    local procedure ImportOnlyFields()
    var
        BeginInt: Integer;
        DataColumn: Integer;
        OptStr: Text[30];
        ExMap: Record "HISExcel Mapping";
        ExMap2: Record "HISExcel Mapping";
        TempExMap: Record "HISExcel Mapping";
        NoOfRec: Integer;
        RecRefIsOpen: Boolean;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        FieldType: Text[30];
        OldPos: Integer;
        Dif: Integer;
        tKey: Text[250];
        ValueVariant: Variant;
        DateValue: Date;
        OldDateValue: Date;
        TimeValue: Time;
        OldTimeValue: Time;
        BoolValue: Boolean;
        OldBoolValue: Boolean;
        tKey1: Text[50];
        tKey2: Text[50];
        tKey3: Text[50];
        tKey4: Text[50];
        tKey5: Text[50];
        f: Dialog;
        lInt: Integer;
        lOldInt: Integer;
        lDec: Decimal;
        lOldDec: Decimal;
        lOldTxt: Text[250];
        lRecID: RecordID;
        IsRelatedToMainTable: Boolean;
        TempExcelBuf: Record "Excel Buffer" temporary;
        CurrCellValueText: Text[250];
        FixColID: Text[10];
        FixRowID: Text[10];
        OptionString: Text[250];
        OptionValue: Text[100];
        OptionPos: Integer;
        j: Integer;
        k: Integer;
        l: Integer;
        lNewTxt: Text[250];
        DateTimeValue: DateTime;
        OldDateTimeValue: DateTime;
        SkipRecord: Boolean;
    begin
        // DAKO++ Define Import Range
        //ExcelBuf.SETRANGE("Column No.",1);
        ExMapHeader.Get(ReportNo);
        if (ExMapHeader."View Formula" <> '') and (StrPos(ExMapHeader."View Formula", 'WHERE') = 0) then begin
            OptStr := SelectStr(1, ExMapHeader."View Formula");
            if OptStr <> '' then begin
                Evaluate(Dif, OptStr);
                ExcelBuf.SetFilter("Row No.", '>%1', Dif);
                BeginInt := Dif;
            end;

            //EVALUATE(Dif,COPYSTR(ExMapHeader."View Formula",1,1));  // 1st Char = No. of Header Lines to skip
            //ExcelBuf.SETFILTER("Row No.",'>%1',Dif);
            //BeginInt := Dif;
            OptStr := SelectStr(2, ExMapHeader."View Formula");
            if OptStr <> '' then begin
                if OptStr = '<' then
                    ExcelBuf.SetFilter("Cell Value as Text", '<>%1', '');     // --> Calculation of Import End via Count of Results in Filter
                                                                              // '<' means to involve Lines only which contain data in first row
            end;
            OptStr := SelectStr(3, ExMapHeader."View Formula");
            if OptStr <> '' then begin
                Evaluate(DataColumn, OptStr);
                ExcelBuf.SetRange("Column No.", DataColumn);
            end else
                ExcelBuf.SetRange("Column No.", 1);
        end else
            if ExMapHeader."First Data Row" <> 0 then
                ExcelBuf.SetFilter("Row No.", '>=%1', ExMapHeader."First Data Row")
            else
                ExcelBuf.SetRange("Row No.", 1);

        if not ExcelBuf.FindSet then begin
            Message('No Excel Data found in Filter %1', ExcelBuf.GetFilters);
            exit;
        end;

        RecRefIsOpen := false;
        if ExcelBuf.FindFirst then
            NoOfRec := ExcelBuf.Count;
        ExcelBuf.FindFirst;
        BeginInt := ExcelBuf."Row No.";
        ExcelBuf.FindLast;
        NoOfRec := ExcelBuf."Row No.";
        ExcelBuf.SetRange("Column No.");
        // DAKO-- Define Import Range

        f.Open('Daten werden importiert: Zeile #######1# Spalte #######2#');
        for i := BeginInt to NoOfRec do begin
            // DAKO++ Add new Line
            if RecRefIsOpen then begin
                RecRef.Modify;
                RecRef.Close;
            end;
            RecRef.Open(ExMapHeader."Main Table No.");
            if CompName <> '' then
                RecRef.ChangeCompany(CompName);
            RecRefIsOpen := true;
            RecRef.Init;
            SkipRecord := AssignKeyValuesToRecRef(RecRef, i);  // Includes only Main Field No's, need to be Part of ExMap for Value Assignment to Primary Key, Integer by +10000
            if not SkipRecord then
                if not ExMapHeader."Delayed Insert" then
                    if not RecRef.Insert(ExMapHeader."Run Insert Trigger") then
                        if not ExMapHeader."Run Insert Trigger" then
                            RecRef.Modify;

            /*
                IF NOT RecRef.INSERT(ExMapHeader."Run Insert Trigger") THEN
                  IF NOT ExMapHeader."Run Insert Trigger" THEN
                    RecRef.MODIFY;
            */
            // DAKO-- Add new Line

            // DAKO++ Find all Input Fields sorted by Import Order
            if not SkipRecord then begin
                ExMap.Reset;
                ExMap.SetCurrentKey("Import Order");
                ExMap.SetRange("Report No.", ReportNo);
                ExMap.SetFilter("Destination Field No.", '<>%1', 0);
                if ExMap.FindSet then
                    repeat
                        CurrCellValueText := '';

                        if (ExMap."Source Field No." <> ExMapHeader."Main Field No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 2 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 3 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 4 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 5 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 6 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 7 No.")
                        then begin


                            if ExMap."Field Type" = ExMap."Field Type"::Input then begin  // Field to be Imported from Sheet
                                ExcelBuf.Reset;
                                ExcelBuf.SetRange("Row No.", i);
                                ExcelBuf.SetRange("Column No.", ExMap.Position);
                                if ExMap.Formula = '>0' then
                                    ExcelBuf.SetFilter("Cell Value as Text", '<>%1', '');
                                if ExcelBuf.FindFirst then begin
                                    f.Update(1, ExcelBuf."Row No.");
                                    f.Update(2, ExcelBuf."Column No.");
                                    CurrCellValueText := ExcelBuf."Cell Value as Text";
                                    // Consider further Action based on related Info
                                    if ExMap."Related to Position" <> 0 then begin
                                        if ExMap2.Get(ReportNo, ExMap."Related to Position") then begin
                                            if ExMap2."Change Sign" then begin
                                                ExcelBuf.Reset;
                                                ExcelBuf.SetRange("Row No.", i);
                                                ExcelBuf.SetRange("Column No.", ExMap2.Position);
                                                if ExcelBuf.FindFirst then begin
                                                    ExMap."Change Sign" := ExcelBuf."Cell Value as Text" = ExMap.Formula;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                            if ExMap."Field Type" = ExMap."Field Type"::Export then begin
                                // Field to be set by constant
                                if CopyStr(ExMap.Formula, 1, 2) = '%6' then begin
                                    CurrCellValueText := DateFilterText;
                                    if CurrCellValueText = '' then
                                        CurrCellValueText := ExMapHeader."Date Filter";
                                end else
                                    if CopyStr(ExMap.Formula, 1, 2) = '%1' then
                                        CurrCellValueText := ParameterValue
                                    else
                                        CurrCellValueText := ExMap.Formula;
                                // Consider related Fields
                                if ExMap."Related to Position" <> 0 then begin
                                    if ExMap2.Get(ReportNo, ExMap."Related to Position") then begin
                                        if ExMap2."Change Sign" then begin
                                            ExMap."Change Sign" := ExcelBuf."Cell Value as Text" = ExMap2.Formula;
                                        end;
                                    end;
                                end;
                                // Formula: Get a specific Field Value from Sheet by Formula ($A$%1 or $A$%1/$B$%2)
                                if (ExMap.Formula <> '') and (StrPos(ExMap.Formula, '$') <> 0) then begin
                                    CurrCellValueText := '';
                                    ExMap.Formula := StrSubstNo(ExMap.Formula, i);
                                    // add multiple Fields
                                    if StrPos(ExMap.Formula, '/') <> 0 then begin
                                        repeat
                                            FixColID := ExtractColID(ExMap.Formula);
                                            FixRowID := ExtractRowID(ExMap.Formula);
                                            ExcelBuf.Reset;
                                            ExcelBuf.SetRange(xlColID, FixColID);
                                            ExcelBuf.SetRange(xlRowID, FixRowID);
                                            if ExcelBuf.FindFirst then
                                                if CurrCellValueText = '' then
                                                    CurrCellValueText := ExcelBuf."Cell Value as Text"
                                                else
                                                    CurrCellValueText := CurrCellValueText + '/' + ExcelBuf."Cell Value as Text";
                                            if StrPos(ExMap.Formula, '/') <> 0 then
                                                ExMap.Formula := CopyStr(ExMap.Formula, StrPos(ExMap.Formula, '/') + 1)
                                            else
                                                ExMap.Formula := '';
                                        until ExMap.Formula = '';
                                    end else begin
                                        FixColID := ExtractColID(ExMap.Formula);
                                        FixRowID := ExtractRowID(ExMap.Formula);
                                        ExcelBuf.Reset;
                                        ExcelBuf.SetRange(xlColID, FixColID);
                                        ExcelBuf.SetRange(xlRowID, FixRowID);
                                        if ExcelBuf.FindFirst then
                                            if CurrCellValueText = '' then
                                                CurrCellValueText := ExcelBuf."Cell Value as Text"
                                            else
                                                CurrCellValueText := CurrCellValueText + '/' + ExcelBuf."Cell Value as Text";
                                    end;
                                end;
                            end;
                            // Formula: Excel Field without Destination, but to be referred to (Change Sign)
                            if ExMap."Field Type" = ExMap."Field Type"::Formula then begin
                                CurrCellValueText := '';
                            end;
                            // Write CurrentCellValue to Destination
                            if SkipRecord = false then
                                SkipRecord := (CurrCellValueText = '') and (ExMap."Skip Record when empty");
                            if not SkipRecord then begin
                                if CurrCellValueText <> '' then begin
                                    FieldRef := RecRef.Field(ExMap."Destination Field No.");
                                    FieldType := Format(FieldRef.Type);
                                    case FieldType of
                                        'Date':
                                            begin
                                                if ExMap.Formula <> '' then begin
                                                    OldDateValue := ConvertDate(ExMap, CurrCellValueText);
                                                    CurrCellValueText := Format(OldDateValue);
                                                end;
                                                ValueVariant := CurrCellValueText;
                                                Evaluate(DateValue, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                OldDateValue := ValueVariant;
                                                if DateValue <> OldDateValue then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(DateValue)
                                                    else
                                                        FieldRef.Value := DateValue;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Time':
                                            begin
                                                ValueVariant := CurrCellValueText;
                                                Evaluate(TimeValue, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                OldTimeValue := ValueVariant;
                                                if TimeValue <> OldTimeValue then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(TimeValue)
                                                    else
                                                        FieldRef.Value := TimeValue;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'DateTime':
                                            begin
                                                ValueVariant := CurrCellValueText;
                                                Evaluate(TimeValue, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                OldDateTimeValue := ValueVariant;
                                                if DateTimeValue <> OldDateTimeValue then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(DateTimeValue)
                                                    else
                                                        FieldRef.Value := DateTimeValue;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Integer':
                                            begin
                                                Evaluate(lInt, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                lOldInt := ValueVariant;
                                                if ExMap."Change Sign" then
                                                    lInt := lInt * (-1);
                                                if lInt <> lOldInt then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lInt)
                                                    else
                                                        FieldRef.Value := lInt;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Boolean':
                                            begin
                                                if StrPos('Ja,JA,TRUE,1,Yes,YES', CurrCellValueText) <> 0 then
                                                    BoolValue := true
                                                else
                                                    BoolValue := false;
                                                //EVALUATE(BoolValue,CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                OldBoolValue := ValueVariant;
                                                if BoolValue <> OldBoolValue then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(BoolValue)
                                                    else
                                                        FieldRef.Value := BoolValue;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Decimal':
                                            begin
                                                Evaluate(lDec, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                lOldDec := ValueVariant;
                                                if ExMap."Change Sign" then
                                                    lDec := lDec * (-1);
                                                if lDec <> lOldDec then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lDec)
                                                    else
                                                        FieldRef.Value := lDec;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Option':
                                            begin
                                                ValueVariant := FieldRef.Value;
                                                lOldTxt := Format(ValueVariant);
                                                OptionString := FieldRef.OptionCaption;
                                                Evaluate(lNewTxt, CurrCellValueText);
                                                if StrPos(OptionString, lNewTxt) <> 0 then begin
                                                    j := 1;
                                                    for k := 1 to StrLen(OptionString) do begin
                                                        if OptionString[k] = ',' then
                                                            j += 1;
                                                    end;
                                                    for k := 1 to j do begin
                                                        OptionValue := SelectStr(k, OptionString);
                                                        if OptionValue = lNewTxt then
                                                            OptionPos := k;
                                                    end;
                                                    if lOldTxt <> lNewTxt then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(OptionPos - 1)
                                                        else
                                                            FieldRef.Value := OptionPos - 1;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            end;
                                        else begin
                                            //ValueVariant := FieldRef.VALUE;
                                            //lOldTxt := ValueVariant;
                                            //IF CurrCellValueText <> lOldTxt THEN BEGIN
                                            if StrLen(CurrCellValueText) > FieldRef.Length then
                                                CurrCellValueText := CopyStr(CurrCellValueText, 1, FieldRef.Length);

                                            if ExMap.Validation then
                                                FieldRef.Validate(CurrCellValueText)
                                            else
                                                FieldRef.Value := Format(CurrCellValueText);
                                            NoOfChangedFields += 1;
                                            //END;
                                        end;
                                    end;//CASE
                                end;
                            end;
                        end;
                    until ExMap.Next = 0;
                if SkipRecord then begin
                    RecRef.Delete;
                    RecRef.Close;
                    RecRefIsOpen := false;
                    SkipRecord := false;
                end;
                if RecRefIsOpen then begin
                    if ExMapHeader."Delayed Insert" then
                        RecRef.Insert
                    else
                        RecRef.Modify;
                    RecRef.Close;
                    RecRefIsOpen := false;
                end;
            end;
        end;

        f.Close;
        Message(Text010, NoOfChangedFields);

    end;

    local procedure CopyRowToTempBuffer(var pTempExBuf: Record "Excel Buffer" temporary; pExBuf: Record "Excel Buffer"; pRow: Integer)
    begin
    end;

    local procedure GetNextLineNo(pSteps: Text[10]; pRecRef: RecordRef; pFieldRef: FieldRef): Text[10]
    var
        GLLine: Record "Gen. Journal Line";
        LineSteps: Integer;
        lFieldRef: FieldRef;
    begin
        Evaluate(LineSteps, pSteps);
        if pRecRef.FindLast then begin
            lFieldRef := pRecRef.Field(pFieldRef.Number);
            NextLineNo := lFieldRef.Value;
        end;
        if NextLineNo = 0 then
            NextLineNo := LineSteps
        else
            NextLineNo := NextLineNo + LineSteps;
        exit(Format(NextLineNo));
    end;

    local procedure AssignKeyValuesToRecRef(var pRecRef: RecordRef; pCurrRow: Integer): Boolean
    var
        ExMap: Record "HISExcel Mapping";
        FieldRef: FieldRef;
        FieldType: Text[30];
        CurrValueText: Text[100];
        ValueVariant: Variant;
        DateValue: Date;
        OldDateValue: Date;
        lInt: Integer;
        lOldInt: Integer;
        lDec: Decimal;
        lOldDec: Decimal;
        NoSerMgt: Codeunit NoSeriesManagement;
        KeyValues: array[7] of Code[20];
        KeyNo: Integer;
        lRecRef: RecordRef;
        lOldTxt: Text[250];
        lNewTxt: Text[250];
        OptionString: Text[250];
        OptionValue: Text[250];
        k: Integer;
        OptionPos: Integer;
    begin
        ExMap.SetCurrentKey("Import Order");
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        //ExMap.SETRANGE("Field Type",ExMap."Field Type"::Export);
        //ExMap.SETRANGE("Destination Field No.",0);
        KeyNo := 1;
        if ExMap.FindSet then
            repeat
                CurrValueText := '';
                if (ExMap."Source Field No." = ExMapHeader."Main Field No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 2 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 3 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 4 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 5 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 6 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 7 No.") then begin
                    FieldRef := pRecRef.Field(ExMap."Source Field No.");
                    FieldType := Format(FieldRef.Type);
                    if ExMap."Field Type" = ExMap."Field Type"::Export then begin
                        if FieldType <> 'Integer' then begin
                            if ExMap."Import No. Series Code" <> '' then begin
                                CurrValueText := NoSerMgt.GetNextNo(ExMap."Import No. Series Code", WorkDate, true);
                            end else begin
                                if ExMap.Formula <> '' then begin
                                    if CopyStr(ExMap.Formula, 1, 2) = '%1' then
                                        //CurrValueText := ExMapHeader."Parameter Field Value"
                                        CurrValueText := ParameterValue
                                    else
                                        if CopyStr(ExMap.Formula, 1, 2) = '%6' then begin
                                            CurrValueText := DateFilterText;
                                            if CurrValueText = '' then
                                                CurrValueText := ExMapHeader."Date Filter";
                                        end else
                                            CurrValueText := ExMap.Formula;
                                    if ExMap.Formula = 'WORKDATE' then
                                        CurrValueText := Format(WorkDate);
                                    if ExMap.Formula = 'TODAY' then
                                        CurrValueText := Format(Today);
                                end else begin
                                    ExcelBuf.Reset;
                                    ExcelBuf.SetRange("Row No.", pCurrRow);
                                    ExcelBuf.SetRange("Column No.", ExMap.Position);
                                    if ExcelBuf.FindFirst then
                                        CurrValueText := ExcelBuf."Cell Value as Text";
                                end;
                            end;
                        end else begin
                            lRecRef := pRecRef;
                            if KeyValues[KeyNo] = '' then
                                KeyValues[KeyNo] := '0';
                            if KeyValues[1] <> '' then
                                lRecRef.SetView(StrSubstNo(ExMap."View Formula", KeyValues[1], KeyValues[2], KeyValues[3], KeyValues[4], KeyValues[5], KeyValues[6], KeyValues[7]));
                            if ExMap.Formula = '' then
                                CurrValueText := GetNextLineNo('10000', lRecRef, FieldRef)
                            else begin
                                if ExMap.Formula[1] = '#' then
                                    CurrValueText := CopyStr(ExMap.Formula, 2, StrLen(ExMap.Formula) - 1)
                                else
                                    CurrValueText := GetNextLineNo(ExMap.Formula, lRecRef, FieldRef);
                            end;
                        end;
                    end else
                        if ExMap."Field Type" = ExMap."Field Type"::Input then begin
                            ExcelBuf.Reset;
                            ExcelBuf.SetRange("Row No.", pCurrRow);
                            ExcelBuf.SetRange("Column No.", ExMap.Position);
                            if ExcelBuf.FindFirst then
                                CurrValueText := ExcelBuf."Cell Value as Text";
                        end;
                    if (CurrValueText = '') and (ExMap."Skip Record when empty") then
                        exit(true);
                    // Write CurrentCellValue to Destination
                    if CurrValueText <> '' then begin
                        FieldRef := pRecRef.Field(ExMap."Source Field No.");
                        FieldType := Format(FieldRef.Type);
                        case FieldType of
                            'Date':
                                begin
                                    ValueVariant := CurrValueText;
                                    Evaluate(DateValue, CurrValueText);
                                    ValueVariant := FieldRef.Value;
                                    OldDateValue := ValueVariant;
                                    if DateValue <> OldDateValue then begin
                                        if ExMap.Validation then
                                            FieldRef.Validate(DateValue)
                                        else
                                            FieldRef.Value := DateValue;
                                        NoOfChangedFields += 1;
                                    end;
                                end;
                            'Integer':
                                begin
                                    Evaluate(lInt, CurrValueText);
                                    ValueVariant := FieldRef.Value;
                                    lOldInt := ValueVariant;
                                    if ExMap."Change Sign" then
                                        lInt := lInt * (-1);
                                    if lInt <> lOldInt then begin
                                        if ExMap.Validation then
                                            FieldRef.Validate(lInt)
                                        else
                                            FieldRef.Value := lInt;
                                        NoOfChangedFields += 1;
                                    end;
                                end;
                            'Decimal':
                                begin
                                    Evaluate(lDec, CurrValueText);
                                    ValueVariant := FieldRef.Value;
                                    lOldDec := ValueVariant;
                                    if ExMap."Change Sign" then
                                        lDec := lDec * (-1);
                                    if lDec <> lOldDec then begin
                                        if ExMap.Validation then
                                            FieldRef.Validate(lDec)
                                        else
                                            FieldRef.Value := lDec;
                                        NoOfChangedFields += 1;
                                    end;
                                end;
                            'Option':
                                begin
                                    ValueVariant := FieldRef.Value;
                                    //EVALUATE(lOldTxt,ValueVariant);
                                    lOldTxt := Format(ValueVariant);
                                    OptionString := FieldRef.OptionCaption;
                                    Evaluate(lNewTxt, ExcelBuf."Cell Value as Text");
                                    if StrPos(OptionString, lNewTxt) <> 0 then begin
                                        j := 1;
                                        for k := 1 to StrLen(OptionString) do begin
                                            if OptionString[k] = ',' then
                                                j += 1;
                                        end;
                                        for k := 1 to j do begin
                                            OptionValue := SelectStr(k, OptionString);
                                            if OptionValue = lNewTxt then
                                                OptionPos := k;
                                        end;
                                        if lOldTxt <> lNewTxt then begin
                                            if ExMap.Validation then
                                                FieldRef.Validate(OptionPos - 1)
                                            else
                                                FieldRef.Value := OptionPos - 1;
                                            NoOfChangedFields += 1;
                                        end;
                                    end;
                                end;
                            else begin
                                if StrLen(CurrValueText) > FieldRef.Length then
                                    CurrValueText := CopyStr(CurrValueText, 1, FieldRef.Length);

                                if ExMap.Validation then
                                    FieldRef.Validate(CurrValueText)
                                else
                                    FieldRef.Value := Format(CurrValueText);
                                NoOfChangedFields += 1;
                                KeyValues[KeyNo] := CurrValueText;
                                //END;
                            end;
                        end;//CASE
                        KeyNo += 1;
                    end;
                end;
            until ExMap.Next = 0;
        exit(false);
    end;

    local procedure GetKeyValues(var pKey1: Text[100]; var pKey2: Text[100]; var pKey3: Text[100]; var pKey4: Text[100]; var pKey5: Text[100]; var pKey6: Text[100]; var pKey7: Text[100]; var pExcelBuf: Record "Excel Buffer"): Boolean
    var
        ExMap: Record "HISExcel Mapping";
        rExcelBuf: Record "Excel Buffer" temporary;
        ColumnFilter: Text[50];
        FieldFilter: Text[50];
        CurrRow: Integer;
        CurrCol: Integer;
    begin
        CurrRow := pExcelBuf."Row No.";
        CurrCol := pExcelBuf."Column No.";
        if pExcelBuf.FindSet then
            repeat
                rExcelBuf := pExcelBuf;
                rExcelBuf.Insert;
            until pExcelBuf.Next = 0;
        pExcelBuf.Get(CurrRow, CurrCol);
        if ExMapHeader."Main Field No." <> 0 then begin
            ExMapHeader.CalcFields("Main Field Name");
            ExMap.Reset;
            ExMap.SetRange("Report No.", ExMapHeader."Nr.");
            ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
            ExMap.SetRange("Source Field No.", ExMapHeader."Main Field No.");
            if ExMap.FindFirst then begin
                rExcelBuf.Reset;
                rExcelBuf.SetRange("Row No.", pExcelBuf."Row No.");
                rExcelBuf.SetRange("Column No.", ExMap.Position);
                if rExcelBuf.FindFirst then
                    pKey1 := Format(rExcelBuf."Cell Value as Text");
            end;
        end;

        if ExMapHeader."Main Field 2 No." <> 0 then begin
            ExMapHeader.CalcFields("Main Field 2 Name");
            ExMap.Reset;
            ExMap.SetRange("Report No.", ExMapHeader."Nr.");
            ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
            ExMap.SetRange("Source Field No.", ExMapHeader."Main Field 2 No.");
            if ExMap.FindFirst then begin
                rExcelBuf.Reset;
                rExcelBuf.SetRange("Row No.", pExcelBuf."Row No.");
                rExcelBuf.SetRange("Column No.", ExMap.Position);
                if rExcelBuf.FindFirst then
                    pKey2 := Format(rExcelBuf."Cell Value as Text");
            end;
        end;

        if ExMapHeader."Main Field 3 No." <> 0 then begin
            ExMapHeader.CalcFields("Main Field 3 Name");
            ExMap.Reset;
            ExMap.SetRange("Report No.", ExMapHeader."Nr.");
            ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
            ExMap.SetRange("Source Field No.", ExMapHeader."Main Field 3 No.");
            if ExMap.FindFirst then begin
                rExcelBuf.Reset;
                rExcelBuf.SetRange("Row No.", pExcelBuf."Row No.");
                rExcelBuf.SetRange("Column No.", ExMap.Position);
                if rExcelBuf.FindFirst then
                    pKey3 := Format(rExcelBuf."Cell Value as Text");
            end;
        end;

        if ExMapHeader."Main Field 4 No." <> 0 then begin
            ExMapHeader.CalcFields("Main Field 4 Name");
            ExMap.Reset;
            ExMap.SetRange("Report No.", ExMapHeader."Nr.");
            ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
            ExMap.SetRange("Source Field No.", ExMapHeader."Main Field 4 No.");
            if ExMap.FindFirst then begin
                rExcelBuf.Reset;
                rExcelBuf.SetRange("Row No.", pExcelBuf."Row No.");
                rExcelBuf.SetRange("Column No.", ExMap.Position);
                if rExcelBuf.FindFirst then
                    pKey4 := Format(rExcelBuf."Cell Value as Text");
            end;
        end;

        if ExMapHeader."Main Field 5 No." <> 0 then begin
            ExMapHeader.CalcFields("Main Field 5 Name");
            ExMap.Reset;
            ExMap.SetRange("Report No.", ExMapHeader."Nr.");
            ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
            ExMap.SetRange("Source Field No.", ExMapHeader."Main Field 5 No.");
            if ExMap.FindFirst then begin
                rExcelBuf.Reset;
                rExcelBuf.SetRange("Row No.", pExcelBuf."Row No.");
                rExcelBuf.SetRange("Column No.", ExMap.Position);
                if rExcelBuf.FindFirst then
                    pKey5 := Format(rExcelBuf."Cell Value as Text");
            end;
        end;

        if ExMapHeader."Main Field 6 No." <> 0 then begin
            ExMapHeader.CalcFields("Main Field 6 Name");
            ExMap.Reset;
            ExMap.SetRange("Report No.", ExMapHeader."Nr.");
            ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
            ExMap.SetRange("Source Field No.", ExMapHeader."Main Field 6 No.");
            if ExMap.FindFirst then begin
                rExcelBuf.Reset;
                rExcelBuf.SetRange("Row No.", pExcelBuf."Row No.");
                rExcelBuf.SetRange("Column No.", ExMap.Position);
                if rExcelBuf.FindFirst then
                    pKey6 := Format(rExcelBuf."Cell Value as Text");
            end;
        end;

        if ExMapHeader."Main Field 7 No." <> 0 then begin
            ExMapHeader.CalcFields("Main Field 7 Name");
            ExMap.Reset;
            ExMap.SetRange("Report No.", ExMapHeader."Nr.");
            ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
            ExMap.SetRange("Source Field No.", ExMapHeader."Main Field 7 No.");
            if ExMap.FindFirst then begin
                rExcelBuf.Reset;
                rExcelBuf.SetRange("Row No.", pExcelBuf."Row No.");
                rExcelBuf.SetRange("Column No.", ExMap.Position);
                if rExcelBuf.FindFirst then
                    pKey7 := Format(rExcelBuf."Cell Value as Text");
            end;
        end;
        exit(pKey1 <> '');
    end;

    local procedure GetKeysForRefRec(var pKey1: Text[250]; var pKey2: Text[250]; var pKey3: Text[250]; var pKey4: Text[250]; var pKey5: Text[250]; var pKey6: Text[250]; var pKey7: Text[250]; var pExMap: Record "HISExcel Mapping") RefRecFound: Boolean
    var
        RefRecRef: RecordRef;
        RefFieldRef1: FieldRef;
        RefFieldRef2: FieldRef;
        RefFieldRef3: FieldRef;
        RefFieldRef4: FieldRef;
        RefFieldRef5: FieldRef;
        RefFieldRef6: FieldRef;
        RefFieldRef7: FieldRef;
        tKey1: Text[250];
        tKey2: Text[250];
        tKey3: Text[250];
        tKey4: Text[250];
        tKey5: Text[250];
        pRefExMap: Record "HISExcel Mapping";
    begin
        if pExMap."Related to Position" <> 0 then begin

            pRefExMap.Get(ExMapHeader."Nr.", pExMap."Related to Position");
            if pRefExMap."Related to Position" <> 0 then
                RefRecFound := GetKeysForRefRec(pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7, pRefExMap);
            if RefRecFound then
                exit(RefRecFound);
            RefRecRef.Open(pRefExMap."Source Table No.");
            if CompName <> '' then
                RefRecRef.ChangeCompany(CompName);
            RefRecRef.SetView(StrSubstNo(pRefExMap."View Formula", pKey1, pKey2, pKey3, pKey4, pKey5, pKey6, pKey7, DateFilterText, PeriodFilterText));
            if not RefRecRef.IsEmpty then begin
                if pRefExMap."Find last Record" then
                    RefRecRef.FindLast
                else
                    RefRecRef.FindFirst;
                pKey1 := '';
                pKey2 := '';
                pKey3 := '';
                pKey4 := '';
                pKey5 := '';
                pKey6 := '';
                pKey7 := '';
                RefFieldRef1 := RefRecRef.Field(pExMap."Related to Field No.");
                pKey1 := Format(RefFieldRef1.Value);
                if pExMap."Related to Field No. 2" <> 0 then begin
                    RefFieldRef2 := RefRecRef.Field(pExMap."Related to Field No. 2");
                    pKey2 := Format(RefFieldRef2.Value);
                end;
                if pExMap."Related to Field No. 3" <> 0 then begin
                    RefFieldRef3 := RefRecRef.Field(pExMap."Related to Field No. 3");
                    pKey3 := Format(RefFieldRef3.Value);
                end;
                if pExMap."Related to Field No. 4" <> 0 then begin
                    RefFieldRef4 := RefRecRef.Field(pExMap."Related to Field No. 4");
                    pKey4 := Format(RefFieldRef4.Value);
                end;
                if pExMap."Related to Field No. 5" <> 0 then begin
                    RefFieldRef5 := RefRecRef.Field(pExMap."Related to Field No. 5");
                    pKey5 := Format(RefFieldRef5.Value);
                end;
                if pExMap."Related to Field No. 6" <> 0 then begin
                    RefFieldRef6 := RefRecRef.Field(pExMap."Related to Field No. 6");
                    pKey6 := Format(RefFieldRef6.Value);
                end;
                if pExMap."Related to Field No. 7" <> 0 then begin
                    RefFieldRef7 := RefRecRef.Field(pExMap."Related to Field No. 7");
                    pKey7 := Format(RefFieldRef7.Value);
                end;
            end;
            RefRecRef.Close;
        end;
        if pRefExMap."Related to Position" = 0 then
            RefRecFound := true;
        exit(RefRecFound);
    end;

    local procedure GetKeyValuesForRecRef(pRecID: RecordID; var pKey1: Text[50]; var pKey2: Text[50]; var pKey3: Text[50]; var pKey4: Text[50]; var pKey5: Text[50]; var pKey6: Text[50]; var pKey7: Text[50])
    var
        rField: Record "Field";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        KeyRef: KeyRef;
        KeyIndex: Integer;
        j: Integer;
        lRecRef: RecordRef;
        tKey1: Text[250];
        tKey2: Text[250];
        tKey3: Text[250];
        tKey4: Text[250];
        tKey6: Text[250];
        tKey7: Text[250];
        txtSubStr: Label '''';
    begin
        Clear(KeyRef);
        KeyIndex := 1;
        lRecRef.Get(pRecID);
        lRecRef.CurrentKeyIndex(KeyIndex);
        KeyRef := lRecRef.KeyIndex(KeyIndex);
        for j := 1 to KeyRef.FieldCount do begin
            Clear(FieldRef);
            FieldRef := KeyRef.FieldIndex(j);
            if j = 1 then begin
                pKey1 := Format(FieldRef.Value);
                pKey1 := DelChr(pKey1, '<', txtSubStr);
            end;
            if j = 2 then begin
                pKey2 := Format(FieldRef.Value);
            end;
            if j = 3 then begin
                pKey3 := Format(FieldRef.Value);
            end;
            if j = 4 then begin
                pKey4 := Format(FieldRef.Value);
            end;
            if j = 5 then begin
                pKey5 := Format(FieldRef.Value);
            end;
            if j = 6 then begin
                pKey6 := Format(FieldRef.Value);
            end;
            if j = 7 then begin
                pKey7 := Format(FieldRef.Value);
            end;
        end;
    end;

    local procedure GetKeyValuesForDetail(pRecID: RecordID; var pKey1: Text[50]; var pKey2: Text[50]; var pKey3: Text[50]; var pKey4: Text[50]; var pKey5: Text[50]; var pKey6: Text[50]; var pKey7: Text[50]; pExMap: Record "HISExcel Mapping")
    var
        RefRecRef: RecordRef;
        RefFieldRef1: FieldRef;
        RefFieldRef2: FieldRef;
        RefFieldRef3: FieldRef;
        RefFieldRef4: FieldRef;
        RefFieldRef5: FieldRef;
        RefFieldRef6: FieldRef;
        RefFieldRef7: FieldRef;
        tKey1: Text[250];
        tKey2: Text[250];
        tKey3: Text[250];
        tKey4: Text[250];
        tKey5: Text[250];
    begin
        RefRecRef.Get(pRecID);
        RefRecRef.SetRecFilter;
        if not RefRecRef.IsEmpty then begin
            if pExMap."Find last Record" then
                RefRecRef.FindLast
            else
                RefRecRef.FindFirst;
            pKey1 := '';
            pKey2 := '';
            pKey3 := '';
            pKey4 := '';
            pKey5 := '';
            pKey6 := '';
            pKey7 := '';
            RefFieldRef1 := RefRecRef.Field(pExMap."Related to Field No.");
            pKey1 := Format(RefFieldRef1.Value);
            if pExMap."Related to Field No. 2" <> 0 then begin
                RefFieldRef2 := RefRecRef.Field(pExMap."Related to Field No. 2");
                pKey2 := Format(RefFieldRef2.Value);
            end;
            if pExMap."Related to Field No. 3" <> 0 then begin
                RefFieldRef3 := RefRecRef.Field(pExMap."Related to Field No. 3");
                pKey3 := Format(RefFieldRef3.Value);
            end;
            if pExMap."Related to Field No. 4" <> 0 then begin
                RefFieldRef4 := RefRecRef.Field(pExMap."Related to Field No. 4");
                pKey4 := Format(RefFieldRef4.Value);
            end;
            if pExMap."Related to Field No. 5" <> 0 then begin
                RefFieldRef5 := RefRecRef.Field(pExMap."Related to Field No. 5");
                pKey5 := Format(RefFieldRef5.Value);
            end;
            if pExMap."Related to Field No. 6" <> 0 then begin
                RefFieldRef6 := RefRecRef.Field(pExMap."Related to Field No. 6");
                pKey6 := Format(RefFieldRef6.Value);
            end;
            if pExMap."Related to Field No. 7" <> 0 then begin
                RefFieldRef7 := RefRecRef.Field(pExMap."Related to Field No. 7");
                pKey7 := Format(RefFieldRef5.Value);
            end;
        end;
        RefRecRef.Close;
    end;

    local procedure GetRecRef(pExMap: Record "HISExcel Mapping"; pExcelBuf: Record "Excel Buffer"): Text[250]
    var
        OldExcelBuf: Record "Excel Buffer" temporary;
        CellValue: Text[250];
    begin
        OldExcelBuf := pExcelBuf;
        if ExcelBuf.Get(pExcelBuf."Row No.", RecIDCol) then begin
            CellValue := ExcelBuf."Cell Value as Text";
            ExcelBuf.Get(OldExcelBuf."Row No.", OldExcelBuf."Column No.");
            exit(CellValue);
        end else
            exit('');
    end;

    local procedure WriteKeys(pRow: Integer; pRecID: RecordID)
    var
        lColumn: Integer;
    begin
        lColumn := RecIDCol;
        EnterCell(pRow, lColumn, Format(pRecID), false, false, false, 0, '');
    end;

    local procedure WriteFormula(pExMap: Record "HISExcel Mapping"; pRowNo: Integer; pMainRowNo: Integer; pBeginRowNo: Integer; pEndRowNo: Integer)
    var
        lExMap: Record "HISExcel Mapping";
        lColNo: Integer;
        lMainRowNo: Integer;
    begin
        lExMap.SetRange("Report No.", pExMap."Report No.");
        lExMap.SetRange("Field Type", lExMap."Field Type"::Formula);
        lExMap.SetRange("Source Table No.", pExMap."Source Table No.");
        if lExMap.FindSet then begin
            repeat
                lColNo := lExMap.Position;
                EnterFormula(pRowNo, lColNo, Format(StrSubstNo(lExMap.Formula, pRowNo, pMainRowNo)), lExMap.Bold, lExMap.Underline, tNumFormat);
                if (pMainRowNo = pRowNo - 1) and (pBeginRowNo <> 0) then
                    if lExMap."Add Totals" then begin
                        lColNo -= 1;
                        EnterFormula(pMainRowNo, lColNo, StrSubstNo('SUM(%1%2:%3%4)', GetxColID(lColNo), pBeginRowNo, GetxColID(lColNo), pEndRowNo), true, false, tNumFormat);
                    end;
            until lExMap.Next = 0;
        end;
    end;

    local procedure WriteFieldsRelatedToDetail(pRecRef: RecordRef; pExMap: Record "HISExcel Mapping"; pRowNo: Integer)
    var
        lRecID: RecordID;
        lExMap: Record "HISExcel Mapping";
        lRecRef: RecordRef;
        tKey1: Text[250];
        tKey2: Text[250];
        tKey3: Text[250];
        tKey4: Text[250];
        tKey5: Text[250];
        tKey6: Text[250];
        tKey7: Text[250];
        lColNo: Integer;
        lFieldRef: FieldRef;
        lFieldType: Text[50];
        lInt: Integer;
        lDec: Decimal;
        lBool: Boolean;
    begin
        lExMap.SetRange("Report No.", pExMap."Report No.");
        lExMap.SetRange("Related to Position", pExMap.Position);
        if lExMap.FindSet then
            repeat
                GetKeyValuesForDetail(pRecRef.RecordId, tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, lExMap);
                lColNo := lExMap.Position;
                lRecRef.Open(lExMap."Source Table No.");
                if CompName <> '' then
                    lRecRef.ChangeCompany(CompName);
                lRecRef.SetView(StrSubstNo(lExMap."View Formula", tKey1, tKey2, tKey3, tKey4, tKey5, DateFilterText, PeriodFilterText));
                //lRecRef.SETRECFILTER;
                if not (lExMap."Detail Total") and not (lExMap."Find first Record") and not (lExMap."Find last Record") then
                    if lRecRef.Count <> 1 then
                        Error('zu viele Datensätze im Filter %1', lRecRef.GetFilters);
                if lRecRef.FindFirst then begin
                    if lExMap."Find last Record" then
                        lRecRef.FindLast;
                    lFieldRef := lRecRef.Field(lExMap."Source Field No.");
                    FieldClass := Format(lFieldRef.Class);
                    if FieldClass = 'FlowField' then
                        lFieldRef.CalcField;
                    if lExMap."Detail Total" then
                        lFieldRef.CalcSum;
                    lFieldType := Format(lFieldRef.Type);
                    if lFieldType = 'Integer' then begin
                        if lExMap."Change Sign" then begin
                            lInt := lFieldRef.Value;
                            lInt := lInt * (-1);
                            EnterCell(pRowNo, lColNo, Format(lInt), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 0, tIntFormat);
                        end else
                            EnterCell(pRowNo, lColNo, Format(lFieldRef.Value), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 0, tIntFormat);
                    end;
                    if lFieldType = 'Decimal' then begin
                        if lExMap."Change Sign" then begin
                            lDec := lFieldRef.Value;
                            lDec := lDec * (-1);
                            EnterCell(pRowNo, lColNo, Format(lDec), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 0, tNumFormat)
                        end else
                            EnterCell(pRowNo, lColNo, Format(lFieldRef.Value), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 0, tNumFormat);
                    end;
                    if lFieldType in ['Code', 'Text', 'Option'] then
                        EnterCell(pRowNo, lColNo, Format(lFieldRef.Value), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 1, '');
                    if lFieldType in ['Date', 'DateTime'] then
                        EnterCell(pRowNo, lColNo, Format(lFieldRef.Value), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 2, '');
                    if lFieldType = 'Boolean' then begin
                        lBool := lFieldRef.Value;
                        if lExMap."Change Sign" then
                            lBool := not lBool;
                        EnterCell(pRowNo, lColNo, Format(lBool), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 2, '');
                    end;
                end;
                lRecRef.Close;
            until lExMap.Next = 0;
    end;

    // procedure GetSheetsNames(FileName: Text)
    // var
    //     SheetNames: DotNet ArrayList;
    //     SheetName: Text[250];
    //     SelectedSheetName: Text[250];
    //     i: Integer;
    //     XlWrkBkReader: DotNet WorkbookReader;
    //     lColNo: Integer;
    // begin
    //     if FileName = '' then
    //         Error('Bitte geben Sie einen Dateinamen an');

    //     XlWrkBkReader := XlWrkBkReader.Open(FileName);

    //     SelectedSheetName := '';
    //     SheetNames := SheetNames.ArrayList(XlWrkBkReader.SheetNames);
    //     if not IsNull(SheetNames) then begin
    //         for i := 0 to SheetNames.Count - 1 do begin
    //             SheetName := SheetNames.Item(i);
    //             if SheetName <> '' then begin
    //                 TempNameValueBuffer.Init;
    //                 TempNameValueBuffer.ID := i;
    //                 TempNameValueBuffer.Name := Format(i + 1);
    //                 TempNameValueBuffer.Value := SheetName;
    //                 TempNameValueBuffer.Insert;
    //             end;
    //         end;
    //     end;
    // end;

    local procedure GetPeriodFilterText() pDateFilter: Text[30]
    var
        rDate: Record Date;
    begin
        if ExMapHeader."Period Filter" = 0 then begin
            pDateFilter := '';
            exit;
        end;
        case ExMapHeader."Period Filter" of
            ExMapHeader."Period Filter"::Day:
                rDate.SetRange("Period Type", rDate."Period Type"::Date);
            ExMapHeader."Period Filter"::Week:
                rDate.SetRange("Period Type", rDate."Period Type"::Week);
            ExMapHeader."Period Filter"::Month:
                rDate.SetRange("Period Type", rDate."Period Type"::Month);
            ExMapHeader."Period Filter"::Quarter:
                rDate.SetRange("Period Type", rDate."Period Type"::Quarter);
            ExMapHeader."Period Filter"::Year:
                rDate.SetRange("Period Type", rDate."Period Type"::Year);
        end; //CASE
        rDate.SetFilter("Period Start", '<=%1', WorkDate);
        rDate.SetFilter("Period End", '>=%1', WorkDate);
        if rDate.FindFirst then
            pDateFilter := Format(rDate."Period Start") + '..' + DelChr(Format(rDate."Period End"), '=', 'UC')
        else
            pDateFilter := '';
    end;

    local procedure IsRelatedToDetail(pExMap: Record "HISExcel Mapping"): Boolean
    var
        lExMap: Record "HISExcel Mapping";
    begin
        lExMap.SetRange("Report No.", pExMap."Report No.");
        lExMap.SetRange(Position, pExMap."Related to Position");
        if lExMap.FindFirst then
            exit(lExMap."Source Table No." = ExMapHeader."Detail Table No.")
        else
            exit(false);
    end;

    local procedure AddTotals()
    var
        ExMap: Record "HISExcel Mapping";
        SumColID: Integer;
    begin

        Row += 1;
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Add Totals", true);
        ExMap.SetFilter("Source Table No.", '<>%1', ExMapHeader."Detail Table No.");
        if ExMap.FindSet then
            repeat
                SumColID := ExMap.Position;
                EnterFormula(Row, SumColID, StrSubstNo('SUM(%1%2:%3%4)', GetxColID(SumColID), 2, GetxColID(SumColID), Row - 1), false, true, tNumFormat);
            until ExMap.Next = 0;
    end;

    local procedure HideColumns()
    var
        lExMap: Record "HISExcel Mapping";
    begin
        // lExMap.SetRange("Report No.", ExMapHeader."Nr.");
        // lExMap.SetRange("Hide Column", true);
        // if lExMap.FindSet then
        //     repeat
        //         ExcelBuf.HideColumn(GetxColID(lExMap.Position));
        //     until lExMap.Next = 0;
    end;

    local procedure "--Helper--"()
    begin
    end;


    // procedure OpenFile(WindowTitle: Text[50]; DefaultFileName: Text; DefaultFileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt; FilterString: Text[250]; "Action": Option Open,Save): Text
    // var
    //     [RunOnClient]
    //     FileDialog: DotNet FileDialog;

    //     [RunOnClient]
    //     OpenFileDialog: DotNet OpenFileDialog;
    //     [RunOnClient]
    //     SaveFileDialog: DotNet SaveFileDialog;
    //     "Filter": Text[255];
    //     DefaultFolder: Text;
    // begin
    //     if DefaultFileType = DefaultFileType::Custom then begin
    //         GetDefaultFileType(DefaultFileName, DefaultFileType);
    //         Filter := FilterString;
    //     end else
    //         Filter := GetFilterString(DefaultFileType);

    //     if Action = Action::Open then begin
    //         OpenFileDialog := OpenFileDialog.OpenFileDialog;
    //         OpenFileDialog.ShowReadOnly := false;
    //         FileDialog := OpenFileDialog;
    //     end else begin
    //         SaveFileDialog := SaveFileDialog.SaveFileDialog;
    //         SaveFileDialog.CheckPathExists := true;
    //         SaveFileDialog.OverwritePrompt := true;
    //         FileDialog := SaveFileDialog;
    //     end;

    //     SplitFileName(DefaultFolder, DefaultFileName);
    //     FileDialog.FileName := DefaultFileName;
    //     FileDialog.Title := WindowTitle;
    //     FileDialog.Filter := Filter;
    //     FileDialog.InitialDirectory := DefaultFolder;

    //     FileDialog.ShowDialog;

    //     exit(FileDialog.FileName);
    // end;

    local procedure GetDefaultFileType(DefaultFileName: Text; var DefaultFileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt)
    begin
        case true of
            CheckFileNameForFileType(DefaultFileName, '.DOC'):
                DefaultFileType := DefaultFileType::Word;
            CheckFileNameForFileType(DefaultFileName, '.XLS'):
                DefaultFileType := DefaultFileType::Excel;
            CheckFileNameForFileType(DefaultFileName, '.TXT'):
                DefaultFileType := DefaultFileType::Custom;
            CheckFileNameForFileType(DefaultFileName, '.XML'):
                DefaultFileType := DefaultFileType::Xml;
            CheckFileNameForFileType(DefaultFileName, '.HTM'):
                DefaultFileType := DefaultFileType::Htm;
            CheckFileNameForFileType(DefaultFileName, '.XSD'):
                DefaultFileType := DefaultFileType::Xsd;
            CheckFileNameForFileType(DefaultFileName, '.XSLT'):
                DefaultFileType := DefaultFileType::Xslt;
            else
                DefaultFileType := DefaultFileType::Custom;
        end;
    end;


    procedure GetFilterString(FileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt): Text[255]
    begin
        case FileType of
            FileType::Text:
                exit(Text003);
            FileType::Excel:
                exit(Text004);
            FileType::Word:
                exit(Text005);
            FileType::Xml:
                exit(Text006);
            FileType::Htm:
                exit(Text007);
            FileType::Xsd:
                exit(Text008);
            FileType::Xslt:
                exit(Text009);
            FileType::Custom:
                exit('');
        end;
    end;

    local procedure SplitFileName(var Path: Text; var FileName: Text)
    var
        i: Integer;
    begin
        for i := StrLen(FileName) downto 1 do
            if FileName[i] = '\' then begin
                Path := CopyStr(FileName, 1, i);
                FileName := CopyStr(FileName, i + 1);
                exit
            end
    end;

    local procedure CheckFileNameForFileType(DefaultFileName: Text; FileExtension: Text[5]): Boolean
    var
        Position: Integer;
    begin
        Position := StrPos(UpperCase(DefaultFileName), FileExtension);
        exit((Position > 0) and (Position - 1 = StrLen(DefaultFileName) - StrLen(FileExtension)));
    end;

    local procedure ExcelBufHasKey(pExcelBuf: Record "Excel Buffer"): Boolean
    begin
        if not pExcelBuf.Get(pExcelBuf."Row No.", 1) then
            exit(false);

        exit(true);
    end;

    local procedure GetRecIDCol(): Integer
    var
        lExMap: Record "HISExcel Mapping";
    begin
        lExMap.SetRange("Report No.", ExMapHeader."Nr.");
        if lExMap.FindLast then
            exit(lExMap.Position + 1)
        else
            exit(0);
    end;

    local procedure ConvertDate(pExMap: Record "HISExcel Mapping"; pTextValue: Text[100]) NewDate: Date
    var
        IntDay: Integer;
        IntMonth: Integer;
        IntYear: Integer;
    begin
        if pTextValue = '' then
            NewDate := Today
        else begin
            if StrPos(pExMap.Formula, 'DD') <> 0 then
                Evaluate(IntDay, CopyStr(pTextValue, StrPos(pExMap.Formula, 'DD'), 2))
            else
                IntDay := Date2DMY(Today, 1);
            if StrPos(pExMap.Formula, 'MM') <> 0 then
                Evaluate(IntMonth, CopyStr(pTextValue, StrPos(pExMap.Formula, 'MM'), 2))
            else
                IntMonth := Date2DMY(Today, 2);
            if StrPos(pExMap.Formula, 'YY') <> 0 then
                Evaluate(IntYear, CopyStr(pTextValue, StrPos(pExMap.Formula, 'YY'), 2))
            else
                IntYear := Date2DMY(Today, 3);
            if StrPos(pExMap.Formula, 'YYYY') <> 0 then
                Evaluate(IntYear, CopyStr(pTextValue, StrPos(pExMap.Formula, 'YYYY'), 4))
            else
                IntYear := Date2DMY(Today, 3);

            NewDate := DMY2Date(IntDay, IntMonth, IntYear);
        end;
    end;

    local procedure ExtractRowID(pFormula: Text[20]) pRowID: Text[10]
    begin
        if StrPos(pFormula, '/') <> 0 then begin
            pFormula := CopyStr(pFormula, 1, StrPos(pFormula, '/') - 1);
            pFormula := DelChr(pFormula, '<', '/');
        end;
        pFormula := CopyStr(pFormula, 2, StrLen(pFormula) - 1);
        pRowID := CopyStr(pFormula,
                          StrPos(pFormula, '$') + 1,
                          StrLen(pFormula) - StrPos(pFormula, '$'));
    end;

    local procedure ExtractColID(pFormula: Text[20]) pColID: Text[10]
    begin
        if StrPos(pFormula, '/') <> 0 then begin
            pFormula := CopyStr(pFormula, 1, StrPos(pFormula, '/') - 1);
            pFormula := DelChr(pFormula, '<', '/');
        end;
        pFormula := CopyStr(pFormula, 2, StrLen(pFormula) - 1);
        pColID := CopyStr(pFormula, 1, StrPos(pFormula, '$') - 1);
    end;
}

