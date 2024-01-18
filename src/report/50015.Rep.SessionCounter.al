report 50015 HISSessionCounter
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS014  2019-09-27  dko/stw 802          created

    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(Company; Company)
        {
            dataitem("User Personalization"; "User Personalization")
            {
                DataItemLink = Company = FIELD (Name);
                dataitem("Active Session"; "Active Session")
                {
                    DataItemLink = "User SID" = FIELD ("User SID");
                    DataItemTableView = SORTING ("User SID", "Client Type") ORDER(Ascending) WHERE ("Database Name" = CONST ('NAVProd'));

                    trigger OnAfterGetRecord()
                    var
                        lUser: Record User;
                    begin
                        if "Active Session"."Client Type" = "Active Session"."Client Type"::"Windows Client" then begin
                            lUser.Get("Active Session"."User SID");
                            if lUser."License Type" = lUser."License Type"::"Full User" then
                                GlobalCountFull += 1
                            else
                                GlobalCountLim += 1;
                        end;

                    end;
                }
            }
            dataitem("Integer"; "Integer")
            {
                MaxIteration = 1;

                trigger OnPostDataItem()
                begin
                    CreateLogEntry(Company.Name, GlobalCountFull, GlobalCountLim);
                end;
            }

            trigger OnAfterGetRecord()
            var
                irCompInf: Record "Company Information";
            begin
                //irCompInf.CHANGECOMPANY(Company.Name);
                //irCompInf.GET();
                //irCompInf."Internal Company Code" := '';
                //IF irCompInf."Internal Company Code" = '' THEN
                //  SetInternalCompanyCode(irCompInf);
                //CurrentCompanyCode := irCompInf."Internal Company Code";
                CurrentCompanyCode := GetInternalCompanyCode;
                if GuiAllowed then
                    f.Update(1, Company.Name);

                GlobalCountFull := 0;
                GlobalCountLim := 0;
            end;

            trigger OnPostDataItem()
            begin
                //ExportXMLData;

                if GuiAllowed then
                    f.Close;
            end;

            trigger OnPreDataItem()
            begin
                RunDateTime := CurrentDateTime;
                if GuiAllowed then
                    f.Open('###################################1 ####2');
            end;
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

    labels
    {
    }

    trigger OnPreReport()
    var
        lSessionLog: Record "Active Session Log";
    begin
        //lSessionLog.DELETEALL;
    end;

    var
        RunDateTime: DateTime;
        f: Dialog;
        GlobalCountFull: Integer;
        GlobalCountLim: Integer;
        CurrentCompanyCode: Code[10];

    local procedure CountSessions(pCompany: Text[10]; var lCountFull: Integer; var lCountLim: Integer) lCount: Integer
    var
        lActiveSession: Record "Active Session";
        lUser: Record User;
    begin
        /*
        lCountFull := 0;
        lCountLim := 0;
        
        lActiveSession.SETFILTER("Login Datetime",'>=%1',CREATEDATETIME(TODAY,0T));
        lActiveSession.SETFILTER("User ID",STRSUBSTNO('*\%1*',pCompany));
        
        IF lActiveSession.FINDSET THEN REPEAT
          lCount += 1;
          lUser.GET(lActiveSession."User SID");
          IF lActiveSession."Client Type" = lActiveSession."Client Type"::"Windows Client" THEN
            IF lUser."License Type" = lUser."License Type"::"Full User" THEN
              lCountFull +=1
            ELSE
              lCountLim +=1;
        UNTIL lActiveSession.NEXT = 0;
        IF GUIALLOWED THEN
          f.UPDATE(2,lCountFull);
        */

    end;

    local procedure CreateLogEntry(pCompany: Text[50]; pCountFull: Integer; pCountLim: Integer)
    var
        lSessionLog: Record "Active Session Log";
        NewIdentation: Integer;
    begin
        if (pCountFull = 0) and (pCountLim = 0) then
            exit;

        lSessionLog.SetRange(Company, pCompany);
        lSessionLog.SetRange(Identation, 0);
        if not lSessionLog.FindFirst then begin
            lSessionLog.Reset;
            Clear(lSessionLog);
            lSessionLog.Init;
            lSessionLog.Company := pCompany;
            lSessionLog."Company Code" := '';
            lSessionLog."Company Code" := CurrentCompanyCode;
            lSessionLog.Identation := 0;
            lSessionLog.Insert;
        end;

        lSessionLog.Reset;
        Clear(lSessionLog);
        lSessionLog.Init;
        lSessionLog.Company := pCompany;
        lSessionLog."Date and Time" := RunDateTime;
        lSessionLog."No. Full User" := pCountFull;
        lSessionLog."No. Limited User" := pCountLim;
        lSessionLog.Date := Today;
        lSessionLog.Time := Time;
        lSessionLog.Identation := 1;
        lSessionLog."Company Code" := CurrentCompanyCode;
        lSessionLog.Insert;
        //GlobalCountFull += pCountFull;
        //GlobalCountLim += pCountLim;
    end;

    local procedure ExportXMLData()
    var
        XmlFile: File;
        OStream: OutStream;
        lFilename: Text[100];
    begin
        lFilename := Format(CurrentDateTime);
        lFilename := DelChr(lFilename, '=', ':-./');
        XmlFile.Create(StrSubstNo('C:\TEMP\SessionLogExport%1.csv', lFilename));
        XmlFile.CreateOutStream(OStream);
        XMLPORT.Export(50003, OStream);
        XmlFile.Close;
    end;

    local procedure SetInternalCompanyCode(var pCompanyInf: Record "Company Information")
    begin
        /*
        CASE Company.Name OF
          'Enex Bavaria': pCompanyInf."Internal Company Code" := 'EXB';
          'Enex Power': pCompanyInf."Internal Company Code" := 'EXP';
          'FINDUM GmbH':pCompanyInf."Internal Company Code" := 'FIN';
          'FINDUM KG': pCompanyInf."Internal Company Code" := 'FIN';
          'Geothermie Nord': pCompanyInf."Internal Company Code" := 'GEO';
          'Hans Hörmann': pCompanyInf."Internal Company Code" := 'HH';
          'HH Holding': pCompanyInf."Internal Company Code" := 'HHK';
          'HH Holding Verwaltung': pCompanyInf."Internal Company Code" := 'HHK';
          'Hörmann Automotive GmbH': pCompanyInf."Internal Company Code" := 'HA';
          'Hörmann Beteiligungsholding':pCompanyInf."Internal Company Code" := 'HHK';
          'Hörmann Energie und Umwelt': pCompanyInf."Internal Company Code" := 'HEU';
          'Hörmann GmbH Beteiligung':pCompanyInf."Internal Company Code" := 'HHK';
          'Hörmann GmbH Sirene': pCompanyInf."Internal Company Code" := 'HS';
          //'Hörmann GmbH. TV': pCompanyInf."Internal Company Code" := 'HTV';
          'Hörmann Holding GmbH':pCompanyInf."Internal Company Code" := 'HHK';
          'Hörmann Industries GmbH':pCompanyInf."Internal Company Code" := 'HI';
          'Hörmann Industrieservice':pCompanyInf."Internal Company Code" := 'HIN';
          'Hörmann International Trading':pCompanyInf."Internal Company Code" := 'HIT';
          'Hörmann Kommunikation Netze':pCompanyInf."Internal Company Code" := 'HKN';
          'Hörmann Logistik':pCompanyInf."Internal Company Code" := 'HLOG';
          'Hörmann Services GmbH':pCompanyInf."Internal Company Code" := 'HS';
          'Hörmann Verwaltungs GmbH':pCompanyInf."Internal Company Code" := 'HVW';
          'Hörmann Warnsysteme':pCompanyInf."Internal Company Code" := 'HWS';
          'Hörmann-Stiftung':pCompanyInf."Internal Company Code" := 'HST';
          'HVE':pCompanyInf."Internal Company Code" := 'HVE';
        ELSE
          pCompanyInf."Internal Company Code" := 'HX';
        END; // CASE
        pCompanyInf.MODIFY;
        */

    end;

    local procedure GetInternalCompanyCode(): Code[10]
    begin
        case Company.Name of
            'Enex Bavaria':
                exit('EXB');
            'Enex Power':
                exit('EXP');
            'FINDUM GmbH':
                exit('FIN');
            'FINDUM KG':
                exit('FIN');
            'Geothermie Nord':
                exit('GEO');
            'Hans Hörmann':
                exit('HH');
            'HH Holding':
                exit('HHK');
            'HH Holding Verwaltung':
                exit('HHK');
            'Hörmann Automotive GmbH':
                exit('HA');
            'Hörmann Beteiligungsholding':
                exit('HHK');
            'Hörmann Energie und Umwelt':
                exit('HEU');
            'Hörmann GmbH Beteiligung':
                exit('HHK');
            'Hörmann GmbH Sirene':
                exit('HS');
                //'Hörmann GmbH. TV': EXIT('HTV');
            'Hörmann Holding GmbH':
                exit('HHK');
            'Hörmann Industries GmbH':
                exit('HI');
            'Hörmann Industrieservice':
                exit('HIN');
            'Hörmann International Trading':
                exit('HIT');
            'Hörmann Kommunikation Netze':
                exit('HKN');
            'Hörmann Logistik':
                exit('HLOG');
            'Hörmann Services GmbH':
                exit('HS');
            'Hörmann Verwaltungs GmbH':
                exit('HVW');
            'Hörmann Warnsysteme':
                exit('HWS');
            'Hörmann-Stiftung':
                exit('HST');
            'HVE':
                exit('HVE');
            else
                exit('HX');
        end; // CASE
        //pCompanyInf.MODIFY;
    end;
}

