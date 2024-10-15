xmlport 50202 "HISImport General Ledger Data"
{
    Caption = 'Import General Ledger Data';
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;

    schema
    {
        textelement(Root)
        {
            tableelement(sapgldatabuffer; "HISSAP G/L Data Buffer")
            {
                XmlName = 'SAPGLDataBuffer';
                fieldelement(COMP_CODE; sapgldatabuffer."Accounting Unit")
                {
                    FieldValidate = No;
                }
                textelement(transactionnoinput)
                {
                    XmlName = 'DOCNUM';

                    trigger OnAfterAssignVariable()
                    begin
                        if transactionnoinput <> '' then
#pragma warning disable AA0139
                            sapgldatabuffer."Transaction No." := DelChr(transactionnoinput, '<', '0');
#pragma warning restore
                    end;
                }
                textelement(docdateinput)
                {
                    XmlName = 'DOC_DATE';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(docdateinput) then
                            sapgldatabuffer."Document Date" := ConvertDate(docdateinput);
                    end;
                }
                textelement(postingdateinput)
                {
                    XmlName = 'PSTING_DATE';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(postingdateinput) then
                            sapgldatabuffer."Posting Date" := ConvertDate(postingdateinput);
                    end;
                }
                textelement(glaccinput)
                {
                    XmlName = 'GL_ACCOUNT';

                    trigger OnAfterAssignVariable()
                    begin
                        if glaccinput <> '' then
#pragma warning disable AA0139
                            sapgldatabuffer."G/L Account" := DelStr(glaccinput, 1, StrLen(glaccinput) - 4);
#pragma warning restore
                    end;
                }
                fieldelement(FISC_YEAR; sapgldatabuffer."Fiscal Year")
                {
                    FieldValidate = No;
                }
                fieldelement(FIS_PERIOD; sapgldatabuffer."Fiscal Period")
                {
                    FieldValidate = No;
                }
                textelement(accperiodinput)
                {
                    XmlName = 'SLTMNT_PER';

                    trigger OnAfterAssignVariable()
                    begin
                        sapgldatabuffer."Posting Description" := accperiodinput;

                        if not IsEmptyDate(accperiodinput) then
                            sapgldatabuffer."Accounting Period" := ConvertDate(accperiodinput);
                    end;
                }
                textelement(costcenterinput)
                {
                    XmlName = 'COSTCENTER';

                    trigger OnAfterAssignVariable()
                    begin
                        if costcenterinput <> '' then
#pragma warning disable AA0139
                            sapgldatabuffer."Cost Center" := DelChr(costcenterinput, '<', '0');
#pragma warning restore
                    end;
                }
                textelement(currencyinput)
                {
                    XmlName = 'CURRENCY';

                    trigger OnAfterAssignVariable()
                    var
                        GLSetupLoc: Record "General Ledger Setup";
                    begin
                        GLSetupLoc.Get();
                        if currencyinput <> GLSetupLoc."LCY Code" then
                            sapgldatabuffer."Currency Code" := currencyinput;
                    end;
                }
                textelement(amtlcyinput)
                {
                    XmlName = 'AMT_DOCCUR';

                    trigger OnAfterAssignVariable()
                    begin
                        if amtlcyinput <> '' then begin
                            if StrPos(amtlcyinput, '-') = StrLen(amtlcyinput) then begin
                                amtlcyinput := DelStr(amtlcyinput, StrLen(amtlcyinput), 1);
                                amtlcyinput := '-' + amtlcyinput;
                            end;
                            if Evaluate(sapgldatabuffer."Amount (LCY)", amtlcyinput, 9) then;
                        end;
                    end;
                }
                textelement(amtbaseinput)
                {
                    XmlName = 'AMT_BASE';

                    trigger OnAfterAssignVariable()
                    begin
                        if amtbaseinput <> '' then begin
                            if StrPos(amtbaseinput, '-') = StrLen(amtbaseinput) then begin
                                amtbaseinput := DelStr(amtbaseinput, StrLen(amtbaseinput), 1);
                                amtbaseinput := '-' + amtbaseinput;
                            end;
                            if Evaluate(sapgldatabuffer."Amount Base (LCY)", amtbaseinput, 9) then;
                        end;
                    end;
                }

                trigger OnAfterInitRecord()
                begin
                    if LastLineNo = 0 then
                        sapgldatabuffer."Line No." := 10000
                    else
                        sapgldatabuffer."Line No." := LastLineNo + 10000;
                    LastLineNo := sapgldatabuffer."Line No.";
                    iCounter += 1;
                    docdateinput := '';
                    postingdateinput := '';
                    glaccinput := '';
                    accperiodinput := '';
                    costcenterinput := '';
                    amtlcyinput := '';
                    amtbaseinput := '';
                end;
            }
        }
    }

    requestpage
    {
    }

    trigger OnInitXmlPort()
    begin
        HISMgt.InsertSAPProtocol('GLDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'Incoming Request', 0);  //dako++
    end;

    trigger OnPostXmlPort()
    var
        iTransNo: Integer;
        SentTxt: Label '%1 Records sent';
    begin
        if not Evaluate(iTransNo, DelChr(transactionnoinput, '<', '0')) then
            iTransNo := -1;
        HISMgt.InsertSAPProtocol('GLDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, StrSubstNo(SentTxt, iCounter), iTransNo);  //dako++
    end;

    var
        HISMgt: Codeunit "HIS Management";
        iCounter: Integer;
        LastLineNo: Integer;

    local procedure ConvertDate(InputDatePar: Text): Date
    var
        DayLoc: Integer;
        MonthLoc: Integer;
        YearLoc: Integer;
    begin
        if StrLen(InputDatePar) = 6 then  //dateformat YYYYMM
            InputDatePar := InputDatePar + '01';
        DayLoc := 0;
        MonthLoc := 0;
        YearLoc := 0;
        Evaluate(DayLoc, CopyStr(InputDatePar, 7, 2));
        Evaluate(MonthLoc, CopyStr(InputDatePar, 5, 2));
        Evaluate(YearLoc, CopyStr(InputDatePar, 1, 4));
        exit(DMY2Date(DayLoc, MonthLoc, YearLoc));
    end;

    local procedure IsEmptyDate(DateInput: Text): Boolean
    begin
        exit(DateInput in ['', '0', '00000000']);
    end;
}
