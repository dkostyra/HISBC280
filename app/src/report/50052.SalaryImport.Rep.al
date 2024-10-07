report 50052 "HISSalary Import"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Salary Import';
    ProcessingOnly = true;
    UseRequestPage = true;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = sorting(Number) where(Number = const(1));

            trigger OnPreDataItem()
            var
                InS: InStream;
            begin
                MyFileName := TempExcelBuf.OpenBookStream(InS, TempNameValueBuffer.Value);
                TempExcelBuf.GetSheetsNameListFromStream(InS, TempNameValueBuffer);
                if TempNameValueBuffer.FindSet() then
                    repeat
                        Clear(TempExcelBuf);
                        TempExcelBuf.DeleteAll();
                        TempExcelBuf.ReadSheetContinous(TempNameValueBuffer.Value, false);
                        TempExcelBuf.Get(1, 2);
                        ImportOnlyFields();
                        TempExcelBuf.CloseBook();
                    until TempNameValueBuffer.Next() = 0;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Parameters)
                {
                    Caption = 'Parameters';
                    Visible = true;
                    field("Parameter Value"; ParameterValue)
                    {
                        ApplicationArea = All;
                        Caption = 'Parameter Value';
                        CaptionClass = '1,5,,' + ParameterValueCaption;
                        Visible = bShowParameter;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            RecRef: RecordRef;
                            FldRef: FieldRef;
                            VarRecRef: Variant;
                        begin
                            RecRef.Open(ExMapHeader."Main Table No.");
                            VarRecRef := RecRef;

                            if Page.RunModal(0, VarRecRef) = Action::LookupOK then begin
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
                        ApplicationArea = All;
                        Caption = 'Date Filter Text';
                        CaptionClass = '1,5,,' + DateFilterValueCaption;
                        Visible = bShowDateFilter;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            TemplateBatch := 'STANDARD';
            TemplateName := 'STANDARD';
            bShowDateFilter := true;
            bShowParameter := false;
            DateFilterValueCaption := txtDateFilter;
            if ExMapHeader."Parameter Field No." <> 0 then
                bShowParameter := true;
        end;
    }

    labels { }

    var
        TempExcelBuf: Record "Excel Buffer" temporary;
        ExMapHeader: Record "HISExcel Mapping Header";
        TempNameValueBuffer: Record "Name/Value Buffer" temporary;
        bShowDateFilter: Boolean;

        bShowParameter: Boolean;
        TemplateBatch: Code[20];
        TemplateName: Code[20];
        NextLineNo: Integer;
        NoOfChangedFields: Integer;
        Text003: Label 'Text Files (*.txt)|*.txt|All Files (*.*)|*.*';
        Text004: Label 'Microsoft Excel Files (*.xl*)|*.xl*|All Files (*.*)|*.*';
        Text005: Label 'Word Documents (*.doc)|*.doc|All Files (*.*)|*.*';
        Text006: Label 'XML files (*.xml)|*.xml|All Files (*.*)|*.*';
        Text007: Label 'HTM files (*.htm)|*.htm|All Files (*.*)|*.*';
        Text008: Label 'XML Schema Files (*.xsd)|*.xsd|All Files (*.*)|*.*';
        Text009: Label 'XSL Transform Files(*.xslt)|*.xslt|All Files (*.*)|*.*';
        Text010: Label '%1 imported Values changed.';
        txtDateFilter: Label 'Date Filter';
        DateFilterText: Text[50];
        ParameterValue: Text[50];
        DateFilterValueCaption: Text[100];
        ParameterValueCaption: Text[100];
        MyFileName: Text;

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

    local procedure GetNextLineNo(): Integer
    var
        GLLine: Record "Gen. Journal Line";
    begin
        GLLine.SetRange("Journal Template Name", TemplateName);
        GLLine.SetRange("Journal Batch Name", TemplateBatch);
        if GLLine.FindLast() then
            exit(GLLine."Line No." + 10000)
        else
            exit(10000);
    end;

    local procedure ImportOnlyFields()
    var
        RecRef: RecordRef;
        FieldRef: FieldRef;
        Validation: Boolean;
        DateValue: Date;
        OldDateValue: Date;
        lDec: Decimal;
        lOldDec: Decimal;
        f: Dialog;
        lInt: Integer;
        lOldInt: Integer;
        FieldType: Text[30];
        lOldTxt: Text[250];
        ValueVariant: Variant;
    begin
        NextLineNo := GetNextLineNo();
        TempExcelBuf.SetFilter("Row No.", '>%1', 3);
        f.Open('Daten werden importiert: Zeile #######1# Spalte #######2#');
        if TempExcelBuf.FindSet() then
            repeat
                f.Update(1, TempExcelBuf."Row No.");
                f.Update(2, TempExcelBuf."Column No.");
                RecRef.Open(81);
                if TempExcelBuf."Column No." = 1 then begin
                    RecRef.Init();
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
                case TempExcelBuf."Column No." of
                    1:
                        FieldRef := RecRef.Field(13);
                    2:
                        ;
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
                            ValueVariant := TempExcelBuf."Cell Value as Text";
                            Evaluate(DateValue, TempExcelBuf."Cell Value as Text");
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
                            Evaluate(lInt, TempExcelBuf."Cell Value as Text");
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
                            Evaluate(lDec, TempExcelBuf."Cell Value as Text");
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
                        if TempExcelBuf."Cell Value as Text" <> lOldTxt then begin
                            if Validation then
                                FieldRef.Validate(TempExcelBuf."Cell Value as Text")
                            else
                                FieldRef.Value := Format(TempExcelBuf."Cell Value as Text");
                            NoOfChangedFields += 1;
                        end;
                    end;
                end;//CASE
                RecRef.Modify();
                RecRef.Close();
            until TempExcelBuf.Next() = 0;
        f.Close();
        Message(Text010, NoOfChangedFields);
    end;

}
