xmlport 50201 "HISExport Payroll Data"
{
    Caption = 'Export Payroll Data';
    Direction = Export;
    Encoding = UTF8;
    Format = Xml;
    FormatEvaluate = Xml;
    UseDefaultNamespace = true;
    //UseDefaultNamespace = true;
    UseRequestPage = false;
    XmlVersionNo = V10;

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
                    iCounter += 1;
                end;
            }
        }
    }

    requestpage { }

    trigger OnInitXmlPort()
    begin
        HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'Incoming Request for XMLPort', 0);
        iTransNo := HISMgt.GetNextSAPTransNo('PAYDATA');
    end;

    trigger OnPostXmlPort()
    var
        MsgTextLabel: Label '%1 Records sent';
        MsgText: Text;
    begin
        MsgText := StrSubstNo(MsgTextLabel, iCounter);
        HISMgt.InsertSAPProtocol('PAYDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, MsgText, iTransNo);
    end;

    var
        HISMgt: Codeunit HISManagement;
        iCounter: Integer;
        iTransNo: Integer;
}
