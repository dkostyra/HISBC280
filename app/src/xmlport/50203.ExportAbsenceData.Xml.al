xmlport 50203 "HISExport Absence Data"
{
    Caption = 'Export Absence Data';
    UseDefaultNamespace = true;

    schema
    {
        textelement(Root)
        {
            tableelement(absenceexportbuffer; "HISSAP Absence Export Buffer")
            {
                XmlName = 'AbsenceExportBuffer';
                fieldelement(EmployeeNo; absenceexportbuffer."Employee No.") { }
                textelement(startdateout)
                {
                    XmlName = 'StartDate';

                    trigger OnBeforePassVariable()
                    begin
                        startdateout := MyFormatDate(absenceexportbuffer."From Date");
                    end;
                }
                textelement(enddateout)
                {
                    XmlName = 'EndDate';

                    trigger OnBeforePassVariable()
                    begin
                        enddateout := MyFormatDate(absenceexportbuffer."To Date");
                    end;
                }
                fieldelement(AbsenceReason; absenceexportbuffer."Cause of Absence Code") { }
                fieldelement(DayCount; absenceexportbuffer."Day Count") { }

                trigger OnAfterGetRecord()
                begin
                    iCounter += 1;
                end;
            }
        }
    }

    requestpage
    {
    }

    trigger OnInitXmlPort()
    begin
        HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, 'Incoming Request', 0);
        iTransNo := HISMgt.GetNextSAPTransNo('ABSDATA');
    end;

    trigger OnPostXmlPort()
    var
        MsgText: Text;
        MsgTextLabel: Label '%1 Records sent';
    begin
        MsgText := StrSubstNo(MsgTextLabel, iCounter);
        HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, Enum::HISSAPActionType::Transfer, MsgText, iTransNo);
    end;

    var
        HISMgt: Codeunit "HIS Management";
        iCounter: Integer;
        iTransNo: Integer;

    local procedure MyFormatDate(Date: Date): Text
    begin
        exit(Format(Date, 8, '<Year4><Month,2><Day,2>'));
    end;
}
