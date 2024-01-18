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
            tableelement(absenceexportbuffer; "SAP Absence Export Buffer")
            {
                XmlName = 'AbsenceExportBuffer';
                fieldelement(EmployeeNo; AbsenceExportBuffer."Employee No.")
                {
                }
                textelement(startdateout)
                {
                    XmlName = 'StartDate';

                    trigger OnBeforePassVariable()
                    begin
                        StartDateOut := MyFormatDate(AbsenceExportBuffer."From Date");
                    end;
                }
                textelement(enddateout)
                {
                    XmlName = 'EndDate';

                    trigger OnBeforePassVariable()
                    begin
                        EndDateOut := MyFormatDate(AbsenceExportBuffer."To Date");
                    end;
                }
                fieldelement(AbsenceReason; AbsenceExportBuffer."Cause of Absence Code")
                {
                }
                fieldelement(DayCount; AbsenceExportBuffer."Day Count")
                {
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
        HISMgt.InsertSAPProtocol('ABSDATA', 1, 0, 'Incoming Request', 0);  //dako++
        iTransNo := HISMgt.GetNextSAPTransNo('ABSDATA');
        //HIS028.dako--
    end;

    trigger OnPostXmlPort()
    begin
        //HIS028.dako++
        HISMgt.InsertSAPProtocol('ABSDATA', 1, 0, StrSubstNo('%1 Records sent', iCounter), iTransNo);  //dako++
        //HIS028.dako--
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

