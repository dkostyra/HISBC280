report 50052 "HISSalary Import"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-07-01  DAKO                 New Object.

    Caption = 'Salary Import';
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
                FieldRefText1: Text[50];
                FieldRefText2: Text[50];
                FieldRefText3: Text[50];
                FieldRefText4: Text[50];
                f: Dialog;
                CurrFieldRefText1: Text[50];
                CurrFieldRefTextOld: Text[50];
                MainRow: Integer;

            begin
            end;

            trigger OnPreDataItem()
            var
                ImportReportNo: Integer;
                InS: InStream;
            begin
                MyFileName := ExcelBuf.OpenBookStream(InS, TempNameValueBuffer.Value); //OpenFile('Excel Import', '', 2, '*.*', 0);
                //GetSheetsNames(MyFileName);
                ExcelBuf.GetSheetsNameListFromStream(InS, TempNameValueBuffer);
                if TempNameValueBuffer.FindSet then
                    repeat
                        Clear(ExcelBuf);
                        ExcelBuf.DeleteAll;
                        //ExcelBuf.OpenBook(MyFileName, TempNameValueBuffer.Value);
                        ExcelBuf.ReadSheetContinous(TempNameValueBuffer.Value, FALSE);
                        //ExcelBuf.ReadSheet();
                        ExcelBuf.Get(1, 2);
                        Evaluate(ImportReportNo, ExcelBuf."Cell Value as Text");
                        if ImportReportNo <> ReportNo then
                            Error(TextErr03, ImportReportNo, ReportNo);
                        ImportOnlyFields;
                        ExcelBuf.CloseBook;
                    until TempNameValueBuffer.Next = 0;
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
    end;

    var
        TemplateName: Code[20];
        TemplateBatch: Code[20];
        NextLineNo: Integer;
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

    local procedure SetPrimaryKeys(pTemplateName: Code[20]; pTemplateBatch: Code[20])
    begin
        TemplateName := pTemplateName;
        TemplateBatch := pTemplateBatch;
    end;

    local procedure ImportOnlyFields()
    var
        bSoll: Boolean;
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
        f: Dialog;
        lInt: Integer;
        lOldInt: Integer;
        lDec: Decimal;
        lOldDec: Decimal;
        lOldTxt: Text[250];
        lRecID: RecordID;
        IsRelatedToMainTable: Boolean;
        Validation: Boolean;
    begin
        NextLineNo := GetNextLineNo;
        ExcelBuf.SetFilter("Row No.", '>%1', 3);
        f.Open('Daten werden importiert: Zeile #######1# Spalte #######2#');
        if ExcelBuf.FindSet then
            repeat
                f.Update(1, ExcelBuf."Row No.");
                f.Update(2, ExcelBuf."Column No.");
                RecRef.Open(81);
                if ExcelBuf."Column No." = 1 then begin
                    RecRef.Init;
                    FieldRef := RecRef.Field(1);
                    if Validation then
                        FieldRef.Validate(TemplateName)
                    else
                        FieldRef.Value := Format(TemplateName);
                    FieldRef := RecRef.Field(51);
                    if Validation then
                        FieldRef.Validate(TemplateBatch)
                    else
                        FieldRef.Value := Format(TemplateBatch);
                    FieldRef := RecRef.Field(2);
                    if Validation then
                        FieldRef.Validate(NextLineNo)
                    else
                        FieldRef.Value := NextLineNo;
                    NextLineNo += 10000;
                end;
                bSoll := false;
                case ExcelBuf."Column No." of
                    1:
                        FieldRef := RecRef.Field(13);
                    2:
                        if ExcelBuf."Cell Value as Text" = 'S' then
                            bSoll := true;
                    3:
                        FieldRef := RecRef.Field(3);
                    4:
                        FieldRef := RecRef.Field(4);
                    5:
                        FieldRef := RecRef.Field(5);
                    6:
                        FieldRef := RecRef.Field(6);
                    7:
                        FieldRef := RecRef.Field(7);
                    8:
                        FieldRef := RecRef.Field(8);
                    9:
                        FieldRef := RecRef.Field(9);
                end;  //CASE

                FieldType := Format(FieldRef.Type);
                case FieldType of
                    'Date':
                        begin
                            ValueVariant := ExcelBuf."Cell Value as Text";
                            Evaluate(DateValue, ExcelBuf."Cell Value as Text");
                            ValueVariant := FieldRef.Value;
                            OldDateValue := ValueVariant;
                            if DateValue <> OldDateValue then begin
                                if Validation then
                                    FieldRef.Validate(DateValue)
                                else
                                    FieldRef.Value := DateValue;
                                NoOfChangedFields += 1;
                            end;
                        end;
                    'Integer':
                        begin
                            Evaluate(lInt, ExcelBuf."Cell Value as Text");
                            ValueVariant := FieldRef.Value;
                            lOldInt := ValueVariant;
                            if lInt <> lOldInt then begin
                                if Validation then
                                    FieldRef.Validate(lInt)
                                else
                                    FieldRef.Value := lInt;
                                NoOfChangedFields += 1;
                            end;
                        end;
                    'Decimal':
                        begin
                            Evaluate(lDec, ExcelBuf."Cell Value as Text");
                            ValueVariant := FieldRef.Value;
                            lOldDec := ValueVariant;
                            if lDec <> lOldDec then begin
                                if Validation then
                                    FieldRef.Validate(lDec)
                                else
                                    FieldRef.Value := lDec;
                                NoOfChangedFields += 1;
                            end;
                        end;
                    else begin
                        ValueVariant := FieldRef.Value;
                        lOldTxt := ValueVariant;
                        if ExcelBuf."Cell Value as Text" <> lOldTxt then begin
                            if Validation then
                                FieldRef.Validate(ExcelBuf."Cell Value as Text")
                            else
                                FieldRef.Value := Format(ExcelBuf."Cell Value as Text");
                            NoOfChangedFields += 1;
                        end;
                    end;
                end;//CASE
                RecRef.Modify;
                RecRef.Close;
            until ExcelBuf.Next = 0;
        f.Close;
        Message(Text010, NoOfChangedFields);
    end;

    local procedure GetNextLineNo(): Integer
    var
        GLLine: Record "Gen. Journal Line";
    begin
        GLLine.SetRange("Journal Template Name", TemplateName);
        GLLine.SetRange("Journal Batch Name", TemplateBatch);
        if GLLine.FindLast then
            exit(GLLine."Line No." + 10000)
        else
            exit(10000);
    end;

    local procedure "--Helper--"()
    begin
    end;

    // internal procedure OpenFile(WindowTitle: Text[50]; DefaultFileName: Text; DefaultFileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt; FilterString: Text[250]; "Action": Option Open,Save): Text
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

    internal procedure GetFilterString(FileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt): Text[255]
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

    // internal procedure GetSheetsNames(FileName: Text)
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
}

