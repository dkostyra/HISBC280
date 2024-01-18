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
    Format = VariableText;
    fielddelimiter = '<none>';
    fieldseparator = ';';
    recordseparator = '<cr/lf>';
    //UseDefaultNamespace = true;
    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {
            tableelement(payrolldatabuff; "SAP Payroll Data Exp. Buffer")
            {
                XmlName = 'PayrollDataBuff';
                SourceTableView = SORTING("Line No.") WHERE(Value = FILTER(<> 0));
                fieldelement(PayType; PayrollDataBuff."Pay Type")
                {
                }
                fieldelement(EmplNo; PayrollDataBuff."Employee No.")
                {
                }
                textelement(dateout)
                {
                    XmlName = 'Date';

                    trigger OnBeforePassVariable()
                    begin
                        DateOut := Format(PayrollDataBuff.Date, 8, '<Year4><Month,2><Day,2>');
                    end;
                }
                textelement(valueexport)
                {
                    XmlName = 'Value';

                    trigger OnBeforePassVariable()
                    begin
                        ValueExport := Format(PayrollDataBuff.Value, 0, '<Integer><Decimals><Sign,1>');
                        ValueExport := DelChr(ValueExport, '=', ' ');
                    end;
                }
                textelement(cancelledout)
                {
                    XmlName = 'Cancelled';

                    trigger OnBeforePassVariable()
                    begin
                        if PayrollDataBuff.Cancelled then begin
                            CancelledOut := 'X';
                        end else begin
                            CancelledOut := '';
                        end;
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
        HISMgt.InsertSAPProtocol('PAYDATA', 1, 0, 'Incoming Request', 0);
        iTransNo := HISMgt.GetNextSAPTransNo('PAYDATA');
        //HIS028.dako--
    end;

    trigger OnPostXmlPort()
    begin
        //HIS028.dako++
        HISMgt.InsertSAPProtocol('PAYDATA', 1, 0, StrSubstNo('%1 Records sent', iCounter), iTransNo);  //dako++
        //HIS028.dako--
    end;

    var
        iTransNo: Integer;
        HISMgt: Codeunit "HIS Management";
        iCounter: Integer;
}

