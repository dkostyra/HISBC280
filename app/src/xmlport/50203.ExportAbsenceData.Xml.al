xmlport 50203 "HISExport Absence Data"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-09  stw     133          Created
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS028  2019-11-22  DAKO    948          Write Protocol Record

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
        HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, enum::HISSAPActionType::Transfer, 'Incoming Request', 0);
        iTransNo := HISMgt.GetNextSAPTransNo('ABSDATA');
    end;

    trigger OnPostXmlPort()
    begin
        HISMgt.InsertSAPProtocol('ABSDATA', Enum::HISSAPDirection::Outgoing, enum::HISSAPActionType::Transfer, StrSubstNo('%1 Records sent', iCounter), iTransNo);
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
