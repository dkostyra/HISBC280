xmlport 50202 "HISImport General Ledger Data"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-09  stw     0134         Created
    //                         0696         Code changed, Format with XML.
    //                         0898         Format Amounts
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS028  2019-11-22  DAKO    948          Write Protocol Record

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
                fieldelement(COMP_CODE; SAPGLDataBuffer."Accounting Unit")
                {
                    FieldValidate = no;
                }
                textelement(transactionnoinput)
                {
                    XmlName = 'DOCNUM';

                    trigger OnAfterAssignVariable()
                    begin
                        if TransactionNoInput <> '' then begin
                            SAPGLDataBuffer."Transaction No." := DelChr(TransactionNoInput, '<', '0');
                        end;
                    end;
                }
                textelement(docdateinput)
                {
                    XmlName = 'DOC_DATE';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(DocDateInput) then begin
                            SAPGLDataBuffer."Document Date" := ConvertDate(DocDateInput);
                        end;
                    end;
                }
                textelement(postingdateinput)
                {
                    XmlName = 'PSTING_DATE';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(PostingDateInput) then begin
                            SAPGLDataBuffer."Posting Date" := ConvertDate(PostingDateInput);
                        end;
                    end;
                }
                textelement(glaccinput)
                {
                    XmlName = 'GL_ACCOUNT';

                    trigger OnAfterAssignVariable()
                    begin
                        if GLAccInput <> '' then begin
                            SAPGLDataBuffer."G/L Account" := DelStr(GLAccInput, 1, StrLen(GLAccInput) - 4);
                        end;
                    end;
                }
                fieldelement(FISC_YEAR; SAPGLDataBuffer."Fiscal Year")
                {
                    FieldValidate = no;
                }
                fieldelement(FIS_PERIOD; SAPGLDataBuffer."Fiscal Period")
                {
                    FieldValidate = no;
                }
                textelement(accperiodinput)
                {
                    XmlName = 'SLTMNT_PER';

                    trigger OnAfterAssignVariable()
                    begin
                        SAPGLDataBuffer."Posting Description" := AccPeriodInput;

                        if not IsEmptyDate(AccPeriodInput) then begin
                            SAPGLDataBuffer."Accounting Period" := ConvertDate(AccPeriodInput);
                        end;
                    end;
                }
                textelement(costcenterinput)
                {
                    XmlName = 'COSTCENTER';

                    trigger OnAfterAssignVariable()
                    begin
                        if CostCenterInput <> '' then begin
                            SAPGLDataBuffer."Cost Center" := DelChr(CostCenterInput, '<', '0');
                        end;
                    end;
                }
                textelement(currencyinput)
                {
                    XmlName = 'CURRENCY';

                    trigger OnAfterAssignVariable()
                    var
                        GLSetupLoc: Record "General Ledger Setup";
                    begin
                        GLSetupLoc.Get;
                        if CurrencyInput <> GLSetupLoc."LCY Code" then begin
                            SAPGLDataBuffer."Currency Code" := CurrencyInput;
                        end;
                    end;
                }
                textelement(amtlcyinput)
                {
                    XmlName = 'AMT_DOCCUR';

                    trigger OnAfterAssignVariable()
                    begin
                        if AmtLCYInput <> '' then begin
                            if StrPos(AmtLCYInput, '-') = StrLen(AmtLCYInput) then begin
                                AmtLCYInput := DelStr(AmtLCYInput, StrLen(AmtLCYInput), 1);
                                AmtLCYInput := '-' + AmtLCYInput;
                            end;
                            if Evaluate(SAPGLDataBuffer."Amount (LCY)", AmtLCYInput, 9) then;
                        end;
                    end;
                }
                textelement(amtbaseinput)
                {
                    XmlName = 'AMT_BASE';

                    trigger OnAfterAssignVariable()
                    begin
                        if AmtBaseInput <> '' then begin
                            if StrPos(AmtBaseInput, '-') = StrLen(AmtBaseInput) then begin
                                AmtBaseInput := DelStr(AmtBaseInput, StrLen(AmtBaseInput), 1);
                                AmtBaseInput := '-' + AmtBaseInput;
                            end;
                            if Evaluate(SAPGLDataBuffer."Amount Base (LCY)", AmtBaseInput, 9) then;
                        end;
                    end;
                }

                trigger OnAfterInitRecord()
                begin
                    if LastLineNo = 0 then begin
                        SAPGLDataBuffer."Line No." := 10000;
                    end else begin
                        SAPGLDataBuffer."Line No." := LastLineNo + 10000;
                    end;
                    LastLineNo := SAPGLDataBuffer."Line No.";
                    //HIS028.dako++
                    iCounter += 1;
                    //HIS028.dako--
                    DocDateInput := '';
                    PostingDateInput := '';
                    GLAccInput := '';
                    AccPeriodInput := '';
                    CostCenterInput := '';
                    AmtLCYInput := '';
                    AmtBaseInput := '';
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    trigger OnInitXmlPort()
    begin
        //HIS028.dako++
        HISMgt.InsertSAPProtocol('GLDATA', 1, 0, 'Incoming Request', 0);  //dako++
        //HIS028.dako--
    end;

    trigger OnPostXmlPort()
    var
        iCounter: Integer;
        iTransNo: Integer;
    begin
        //HIS028.dako++
        if not Evaluate(iTransNo, DelChr(TransactionNoInput, '<', '0')) then
            iTransNo := -1;
        HISMgt.InsertSAPProtocol('GLDATA', 1, 0, StrSubstNo('%1 Records sent', iCounter), iTransNo);  //dako++
        //HIS028.dako--
    end;

    var
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        LastLineNo: Integer;
        HISMgt: Codeunit "HIS Management";
        iCounter: Integer;

    local procedure ConvertDate(InputDatePar: Text): Date
    var
        DayLoc: Integer;
        MonthLoc: Integer;
        YearLoc: Integer;
    begin
        if StrLen(InputDatePar) = 6 then begin //dateformat YYYYMM
            InputDatePar := InputDatePar + '01';
        end;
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

