xmlport 50201 "HISExport Payroll Data"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-09  stw     132          Created
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS028  2019-11-22  DAKO    948          Write Protocol Record

    Caption = 'Export Payroll Data';
    Direction = Export;
    FieldDelimiter = '<none>';
    FieldSeparator = ';';
    Format = VariableText;
    RecordSeparator = '<cr/lf>';
    //UseDefaultNamespace = true;
    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {
            tableelement(payrolldatabuff; "SAP Payroll Data Exp. Buffer")
            {
                SourceTableView = sorting("Line No.") where(Value = filter(<> 0));
                XmlName = 'PayrollDataBuff';
                fieldelement(PayType; payrolldatabuff."Pay Type") { }
                fieldelement(EmplNo; payrolldatabuff."Employee No.") { }
                textelement(dateout)
                {
                    XmlName = 'Date';

                    trigger OnBeforePassVariable()
                    begin
                        dateout := Format(payrolldatabuff.Date, 8, '<Year4><Month,2><Day,2>');
                    end;
                }
                textelement(valueexport)
                {
                    XmlName = 'Value';

                    trigger OnBeforePassVariable()
                    begin
                        valueexport := Format(payrolldatabuff.Value, 0, '<Integer><Decimals><Sign,1>');
                        valueexport := DelChr(valueexport, '=', ' ');
                    end;
                }
                textelement(cancelledout)
                {
                    XmlName = 'Cancelled';

                    trigger OnBeforePassVariable()
                    begin
                        if payrolldatabuff.Cancelled then
                            cancelledout := 'X'
                        else
                            cancelledout := '';
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    //HIS028.dako++
                    iCounter += 1;
                    //HIS028.dako--
                end;
            }
        }
    }

    requestpage
    {
        actions
        {
        }
    }

    trigger OnInitXmlPort()
    begin
        //HIS028.dako++
        HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, enum::HISSAPActionType::Transfer, 'Incoming Request', 0);
        iTransNo := HISMgt.GetNextSAPTransNo('PAYDATA');
        //HIS028.dako--
    end;

    trigger OnPostXmlPort()
    begin
        //HIS028.dako++
        HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, enum::HISSAPActionType::Transfer, StrSubstNo('%1 Records sent', iCounter), iTransNo);  //dako++
        //HIS028.dako--
    end;

    var
        HISMgt: Codeunit "HIS Management";
        iCounter: Integer;
        iTransNo: Integer;
}
