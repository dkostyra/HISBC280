page 5408942 "HISECMBridge Dynamic Filter"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2014-05-20  HAG/kh              Create page ...
    // 001       2015-09-21  HAG/kh              Handle different locale settings
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-06-29  kha               New Functions "GetFieldName", "GetFieldType"

    Caption = 'ECMBridge Dynamic Filter';
    PageType = StandardDialog;

    layout
    {
        area(content)
        {
            group(Control1000000053)
            {
                ShowCaption = false;
                field(Field1; TextField[1])
                {
                    CaptionClass = CaptionArray[1];
                    Caption = 'Field1';
                    Visible = Visible1;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(1);
                    end;
                }
                field(Field2; TextField[2])
                {
                    CaptionClass = CaptionArray[2];
                    Caption = 'Field2';
                    Visible = Visible2;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(2);
                    end;
                }
                field(Field3; TextField[3])
                {
                    CaptionClass = CaptionArray[3];
                    Caption = 'Field3';
                    Visible = Visible3;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(3);
                    end;
                }
                field(Field4; TextField[4])
                {
                    CaptionClass = CaptionArray[4];
                    Caption = 'Field4';
                    Visible = Visible4;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(4);
                    end;
                }
                field(Field5; TextField[5])
                {
                    CaptionClass = CaptionArray[5];
                    Caption = 'Field5';
                    Visible = Visible5;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(5);
                    end;
                }
                field(Field6; TextField[6])
                {
                    CaptionClass = CaptionArray[6];
                    Caption = 'Field6';
                    Visible = Visible6;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(6);
                    end;
                }
                field(Field7; TextField[7])
                {
                    CaptionClass = CaptionArray[7];
                    Caption = 'Field7';
                    Visible = Visible7;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(7);
                    end;
                }
                field(Field8; TextField[8])
                {
                    CaptionClass = CaptionArray[8];
                    Caption = 'Field8';
                    Visible = Visible8;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(8);
                    end;
                }
                field(Field9; TextField[9])
                {
                    CaptionClass = CaptionArray[9];
                    Caption = 'Field9';
                    Visible = Visible9;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(9);
                    end;
                }
                field(Field10; TextField[10])
                {
                    CaptionClass = CaptionArray[10];
                    Caption = 'Field10';
                    Visible = Visible10;

                    trigger OnValidate()
                    begin
                        ValidateFilterValue(10);
                    end;
                }
            }
        }
    }

    actions
    {
    }

    var
        TextField: array[50] of Text[250];
        IntField: Integer;
        DateField: Date;
        BoolField: Boolean;
        DoubleField: Decimal;
        CaptionArray: array[10] of Text[50];
        DataTypeArray: array[10] of Text;
        IdArray: array[10] of Text[50];
        CurrIndex: Integer;
        Visible1: Boolean;
        Visible2: Boolean;
        Visible3: Boolean;
        Visible4: Boolean;
        Visible5: Boolean;
        Visible6: Boolean;
        Visible7: Boolean;
        Visible8: Boolean;
        Visible9: Boolean;
        Visible10: Boolean;

    [Scope('Internal')]
    procedure InitField(DataType: Text[20]; Id: Text[50]; Caption: Text[50]; Value: Text[250]): Integer
    begin
        if CurrIndex < 10 then begin
            CurrIndex += 1;
            IdArray[CurrIndex] := Id;
            CaptionArray[CurrIndex] := Caption;
            SetVisible(CurrIndex);
            TextField[CurrIndex] := Value;
            DataTypeArray[CurrIndex] := DataType;
        end;
    end;

    [Scope('Internal')]
    procedure GetField(Index: Integer): Text[250]
    var
        Value: Text;
    begin
        if Index <= 10 then
            Value := TextField[Index]
        else
            Value := '';

        exit(Value);
    end;

    [Scope('Internal')]
    procedure GetFieldName(Index: Integer): Text[250]
    var
        Value: Text;
    begin
        if Index <= 10 then
            Value := CaptionArray[Index]
        else
            Value := '';

        exit(Value);
    end;

    [Scope('Internal')]
    procedure GetFieldId(Index: Integer): Text[250]
    var
        Value: Text;
    begin
        if Index <= 10 then
            Value := IdArray[Index]
        else
            Value := '';

        exit(Value);
    end;

    [Scope('Internal')]
    procedure GetFieldType(Index: Integer): Text[250]
    var
        Value: Text;
    begin
        if Index <= 10 then
            Value := DataTypeArray[Index]
        else
            Value := '';

        exit(Value);
    end;

    [Scope('Internal')]
    procedure SetVisible(Index: Integer)
    begin
        case Index of
            1:
                Visible1 := true;
            2:
                Visible2 := true;
            3:
                Visible3 := true;
            4:
                Visible4 := true;
            5:
                Visible5 := true;
            6:
                Visible6 := true;
            7:
                Visible7 := true;
            8:
                Visible8 := true;
            9:
                Visible9 := true;
            10:
                Visible10 := true;
        end;
    end;

    [Scope('Internal')]
    procedure ValidateFilterValue(indexPar: Integer)
    var
        int64Loc: BigInteger;
        dateLoc: Date;
        dateTimeLoc: DateTime;
        doubleLoc: Decimal;
        boolLoc: Boolean;
        Text001: Label 'the value %1 ist not valid for field %2';
        valueLoc: array[2] of Text;
        separatorPosLoc: Integer;
    begin
        valueLoc[1] := TextField[indexPar];
        separatorPosLoc := StrPos(TextField[indexPar], '..');
        if separatorPosLoc > 0 then begin
            valueLoc[1] := CopyStr(TextField[indexPar], 1, separatorPosLoc - 1);
            valueLoc[2] := CopyStr(TextField[indexPar], separatorPosLoc + 2);
        end
        else begin
            valueLoc[1] := DelChr(valueLoc[1], '=', '<>=');
            valueLoc[2] := DelChr(valueLoc[2], '=', '<>=');
        end;
        case DataTypeArray[indexPar] of
            'String':
                exit;
            'Int64':
                begin
                    if not Evaluate(int64Loc, valueLoc[1]) then
                        Error(Text001, TextField[indexPar], CaptionArray[indexPar]);
                    if valueLoc[2] <> '' then
                        if not Evaluate(int64Loc, valueLoc[2]) then
                            Error(Text001, TextField[indexPar], CaptionArray[indexPar]);
                end;
            'DateTime':
                begin
                    //001.HAG/kh, start
                    valueLoc[1] := FormatDate(valueLoc[1]);
                    valueLoc[2] := FormatDate(valueLoc[2]);
                    //001.HAG/kh, end
                    if not Evaluate(dateLoc, valueLoc[1]) and not Evaluate(dateTimeLoc, valueLoc[1])
                      then
                        Error(Text001, TextField[indexPar], CaptionArray[indexPar]);
                    if valueLoc[2] <> '' then
                        if not Evaluate(dateLoc, valueLoc[2]) and not Evaluate(dateTimeLoc, valueLoc[2])
                          then
                            Error(Text001, TextField[indexPar], CaptionArray[indexPar]);
                end;
            'Double':
                begin
                    //001.HAG/kh, start
                    valueLoc[1] := FormatDecimal(valueLoc[1]);
                    //001.HAG/kh, end
                    if not Evaluate(doubleLoc, valueLoc[1]) then
                        Error(Text001, TextField[indexPar], CaptionArray[indexPar]);
                    if valueLoc[2] <> '' then
                        if not Evaluate(doubleLoc, valueLoc[2]) then
                            Error(Text001, TextField[indexPar], CaptionArray[indexPar]);
                end;
            'Bool':
                if not Evaluate(boolLoc, valueLoc[1]) then
                    Error(Text001, TextField[indexPar], CaptionArray[indexPar]);
        end;
    end;

    local procedure FormatDate(value: Text): Text
    var
        valueLoc: Text;
        separatorLoc: Text[1];
        separatorPosLoc: Integer;
        partLoc: array[3] of Text;
    begin
        //001.HAG/kh, start
        valueLoc := value;
        case GlobalLanguage of
            1031, 2055, 3079:
                begin
                    separatorLoc := '.';
                    case WindowsLanguage of
                        1033:
                            begin
                                separatorPosLoc := StrPos(value, separatorLoc);
                                if separatorPosLoc > 0 then begin
                                    partLoc[1] := CopyStr(value, 1, separatorPosLoc - 1);
                                    partLoc[2] := CopyStr(value, separatorPosLoc + 1);
                                    separatorPosLoc := StrPos(partLoc[2], separatorLoc);
                                    if separatorPosLoc > 0 then begin
                                        partLoc[3] := CopyStr(partLoc[2], separatorPosLoc + 1);
                                        partLoc[2] := CopyStr(partLoc[2], 1, separatorPosLoc - 1);
                                    end;
                                    valueLoc := partLoc[2] + '/' + partLoc[1] + '/' + partLoc[3];
                                end;
                            end;
                    end;
                end;
            1033:
                begin
                    separatorLoc := '/';
                    case WindowsLanguage of
                        1031, 2055, 3079:
                            begin
                                separatorPosLoc := StrPos(value, separatorLoc);
                                if separatorPosLoc > 0 then begin
                                    partLoc[1] := CopyStr(value, 1, separatorPosLoc - 1);
                                    partLoc[2] := CopyStr(value, separatorPosLoc + 1);
                                    separatorPosLoc := StrPos(partLoc[2], separatorLoc);
                                    if separatorPosLoc > 0 then begin
                                        partLoc[3] := CopyStr(partLoc[2], separatorPosLoc + 1);
                                        partLoc[2] := CopyStr(partLoc[2], 1, separatorPosLoc - 1);
                                    end;
                                    valueLoc := partLoc[2] + '.' + partLoc[1] + '.' + partLoc[3];
                                end;
                            end;
                    end;
                end;
        end;
        exit(valueLoc);
        //001.HAG/kh, end
    end;

    local procedure FormatDecimal(value: Text): Text
    var
        valueLoc: Text;
        separatorLoc: Text[1];
        separatorPosLoc: Integer;
        partLoc: array[3] of Text;
    begin
        //001.HAG/kh, start
        valueLoc := value;
        case GlobalLanguage of
            1031, 2055, 3079:
                begin
                    case WindowsLanguage of
                        1033:
                            begin
                                value := DelChr(value, '=', '.');
                                valueLoc := ConvertStr(value, ',', '.');
                            end;
                    end;
                end;
            1033:
                begin
                    case WindowsLanguage of
                        1031, 2055, 3079:
                            begin
                                value := DelChr(value, '=', ',');
                                valueLoc := ConvertStr(value, ',', '.');
                            end;
                    end;
                end;
        end;
        exit(valueLoc);
        //001.HAG/kh, end
    end;
}

