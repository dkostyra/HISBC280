page 5408940 "HISECMBridge Filter Subform"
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

    AutoSplitKey = true;
    Caption = 'ECMBridge Document Filter Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "ECMBridge Filter Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Schema; Schema)
                {
                    Visible = false;
                }
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Schema Field No."; "Schema Field No.")
                {

                    trigger OnValidate()
                    begin
                        DDCFieldNoOnAfterValidate;
                    end;
                }
                field("Schema Field Name"; "Schema Field Name")
                {
                    Editable = false;
                }
                field("Filter Value"; "Filter Value")
                {
                    Caption = 'Filter Value';

                    trigger OnValidate()
                    var
                        SchemaFieldLoc: Record "ECMBridge Schema Field";
                    begin
                        SchemaFieldLoc.Get(Schema, "Schema Field No.");
                        ValidateFilterValue(SchemaFieldLoc.Type);
                    end;
                }
            }
        }
    }

    actions
    {
    }

    [Scope('Internal')]
    procedure DDCFieldNoOnAfterValidate()
    begin
        CalcFields("Schema Field Name");
    end;

    [Scope('Internal')]
    procedure ValidateFilterValue(TypePar: Text)
    var
        int64Loc: BigInteger;
        dateLoc: Date;
        dateTimeLoc: DateTime;
        doubleLoc: Decimal;
        boolLoc: Boolean;
        valueLoc: array[2] of Text;
        separatorPosLoc: Integer;
        Text001: Label 'The value %1 is not a valid filter value';
    begin
        valueLoc[1] := "Filter Value";
        separatorPosLoc := StrPos("Filter Value", '..');
        if separatorPosLoc > 0 then begin
            valueLoc[1] := CopyStr("Filter Value", 1, separatorPosLoc - 1);
            valueLoc[2] := CopyStr("Filter Value", separatorPosLoc + 2);
        end
        else begin
            valueLoc[1] := DelChr(valueLoc[1], '=', '<>=');
            valueLoc[2] := DelChr(valueLoc[2], '=', '<>=');
        end;

        case TypePar of
            'String':
                exit;
            'Int64':
                begin
                    if not Evaluate(int64Loc, valueLoc[1]) then
                        Error(Text001, "Filter Value");
                    if valueLoc[2] <> '' then
                        if not Evaluate(int64Loc, valueLoc[2]) then
                            Error(Text001, "Filter Value");
                end;
            'DateTime':
                begin
                    //001.HAG/kh, start
                    valueLoc[1] := FormatDate(valueLoc[1]);
                    valueLoc[2] := FormatDate(valueLoc[2]);
                    //001.HAG/kh, end
                    if not Evaluate(dateLoc, valueLoc[1]) and not Evaluate(dateTimeLoc, valueLoc[1])
                      then
                        Error(Text001, "Filter Value");
                    if valueLoc[2] <> '' then
                        if not Evaluate(dateLoc, valueLoc[2]) and not Evaluate(dateTimeLoc, valueLoc[2])
                          then
                            Error(Text001, "Filter Value");
                end;
            'Double':
                begin
                    //001.HAG/kh, start
                    valueLoc[1] := FormatDecimal(valueLoc[1]);
                    //001.HAG/kh, end
                    if not Evaluate(doubleLoc, valueLoc[1]) then
                        Error(Text001, "Filter Value");
                    if valueLoc[2] <> '' then
                        if not Evaluate(doubleLoc, valueLoc[2]) then
                            Error(Text001, "Filter Value");
                end;
            'Bool':
                if not Evaluate(boolLoc, valueLoc[1]) then
                    Error(Text001, "Filter Value");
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

