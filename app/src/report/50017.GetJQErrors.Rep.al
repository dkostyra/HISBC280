report 50017 "HISGet JQ Errors"
{
    Caption = 'Get JobQueue Errors';
    ProcessingOnly = true;
    UseRequestPage = false;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem(Company; Company)
        {
            dataitem("Integer"; "Integer")
            {
                MaxIteration = 1;

                trigger OnAfterGetRecord()
                var
                    irJQEntry: Record "Job Queue Entry";
                    irJQCat: Record "Job Queue Category";
                begin
                    irJQEntry.ChangeCompany(Company.Name);
                    irJQCat.ChangeCompany(Company.Name);
                    irJQEntry.SetRange("Recurring Job", true);
                    if irJQEntry.FindSet(false) then
                        repeat
                            if irJQEntry."Job Queue Category Code" <> '' then
                                if irJQCat.Get(irJQEntry."Job Queue Category Code") then
                                    if irJQCat.HISMonitoring then
                                        case irJQEntry.Status of
                                            irJQEntry.Status::Error:
                                                begin
                                                    InsertJQLog(irJQEntry, txtError);
                                                    if irJQCat."HISSend Alert to E-Mail" <> '' then
                                                        SendAlertMail(irJQEntry, irJQCat);
                                                end;
                                            irJQEntry.Status::Finished:
                                                InsertJQLog(irJQEntry, txtFinished);
                                            irJQEntry.Status::"In Process":
                                                InsertJQLog(irJQEntry, txtProcess);
                                            irJQEntry.Status::"On Hold":
                                                InsertJQLog(irJQEntry, txtOnHold);
                                        end;//CASE
                        until irJQEntry.Next() = 0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if true in [
                   StrPos(UpperCase(Company.Name), 'ALT') <> 0,
                   StrPos(UpperCase(Company.Name), 'TEST') <> 0,
                   StrPos(UpperCase(Company.Name), '_OLD') <> 0,
                   StrPos(UpperCase(Company.Name), 'EINRI') <> 0,
                   StrPos(UpperCase(Company.Name), 'ARCHIV') <> 0,
                   StrPos(UpperCase(Company.Name), 'BACKUP') <> 0,
                   StrPos(UpperCase(Company.Name), 'SICHER') <> 0,
                   StrPos(UpperCase(Company.Name), 'VORLAGE') <> 0]
                then
                    CurrReport.Skip();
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
        irJQLog: Record "HISJob Queue Log";
    begin
        irJQLog.DeleteAll();
    end;

    var
        txtError: Label 'Job Queue terminated with Error';
        txtFinished: Label 'Recurring Job has Status Finished';
        txtProcess: Label 'Job has Status In Process';
        txtOnHold: Label 'Recurring Job was set to On Hold';

    local procedure InsertJQLog(pJQEntry: Record "Job Queue Entry"; pMessageText: Text[250])
    var
        irJQLog: Record "HISJob Queue Log";
        RecRef: RecordRef;
    begin
        irJQLog.Init();
        irJQLog."Company Name" := Company.Name;
        irJQLog."Job Queue ID" := pJQEntry.ID;
        irJQLog."Entry Date" := Today;
        irJQLog."Entry Time" := Time;
        irJQLog.Status := pJQEntry.Status;
        irJQLog."Earliest Start Date/Time" := pJQEntry."Earliest Start Date/Time";
        irJQLog."Error Text" := pMessageText;
        irJQLog."Object Type" := pJQEntry."Object Type to Run";
        irJQLog."Object ID" := pJQEntry."Object ID to Run";
        irJQLog."Job Queue Description" := pJQEntry.Description;
        irJQLog."Link to Database" := CopyStr(GetUrl(CurrentClientType, Company.Name, OBJECTTYPE::Page, 672), 1, MaxStrLen(irJQLog."Link to Database"));
        irJQLog.Insert();
        RecRef.GetTable(irJQLog);
        CreateLink(RecRef, pMessageText);
    end;

    local procedure CreateLink(var pRecRef: RecordRef; pNote: Text[250])
    var
        RecordLink: Record "Record Link";
        NewID: Integer;
    begin

        NewID := pRecRef.AddLink(GetUrl(CLIENTTYPE::Windows, Company.Name, OBJECTTYPE::Page, PAGE::"Job Queue Entries"), pNote);

        RecordLink.Get(NewID);

        RecordLink.Description := pNote;
        RecordLink.Type := RecordLink.Type::Link;
        RecordLink.Notify := false;

        RecordLink.Modify();
    end;

    /*
    local procedure SendAlertMail_old(pJQEntry: Record "Job Queue Entry"; pJQCat: Record "Job Queue Category")
    var
        cMail: Codeunit "SMTP Mail";
        MessageText: Text;
        Databasename: Text;
        ActiveSession: Record "Active Session";
    begin
        ActiveSession.SetRange("Server Instance ID", ServiceInstanceId);
        ActiveSession.SetRange("Session ID", SessionId);
        ActiveSession.FindFirst;

        MessageText := ActiveSession."Server Computer Name" + ' ' + ActiveSession."Database Name" + ' ' + Company.Name + ' ' +
                       pJQEntry."Object Caption to Run" + ' ' +
                       Format(pJQEntry."Object Type to Run") + ' ' +
                       Format(pJQEntry."Object ID to Run") + ' failed: ';

        MessageText := MessageText + pJQEntry."Error Message";

        Databasename := ActiveSession."Database Name" + ' - ' + ActiveSession."Server Computer Name";
        cMail.CreateMessage(Databasename, 'Noreply@hoermann-gruppe.com', pJQCat."Send Alert to E-Mail", StrSubstNo('Job Queue Alert %1', Company.Name), MessageText, false);
        cMail.Send;
    end;
    */
    local procedure SendAlertMail(pJQEntry: Record "Job Queue Entry"; pJQCat: Record "Job Queue Category")
    var
        ActiveSession: Record "Active Session";
        pJQEntryFilter: Record "Job Queue Entry";
        EMail: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        MessageText: Text;
        SubjectText: Text;
        SubjectLabel: Label 'Job Queue Alert %1';
        Link: text;
        FallbackLink: Text;
    begin
        ActiveSession.SetRange("Server Instance ID", ServiceInstanceId());
        ActiveSession.SetRange("Session ID", SessionId());
        ActiveSession.FindFirst();

        // Link erzeugen
        //Link := GetUrl(CurrentClientType, Company.Name, OBJECTTYPE::Page, 672, pJQEntry, true);
        pJQEntryFilter.setrange("Entry No.", pJQEntry."Entry No.");
        Link := GetUrl(ClientType::Web, Company.Name, OBJECTTYPE::Page, Page::"Job Queue Entries", pJQEntryFilter, true);
        if Link = '' then begin
            FallbackLink :=
                STRSUBSTNO(
                    'bc://company/%1?page=%2&record=%3',
                    Company.Name,
                    Page::"Job Queue Entry Card",
                    pJQEntry.SystemId);
            Link := FallbackLink;
        end;

        SubjectText := CopyStr(StrSubstNo(SubjectLabel, Company.Name), 1, MaxStrLen(SubjectText));
        pJQEntry.CalcFields("Object Caption to Run");

        // HTML aufbauen
        MessageText :=
            '<html>' +
            '  <body style="font-family:Segoe UI, sans-serif;">' +
            '    <h3>Fehler in der Job Queue</h3>' +
            '    <p>Database ' + ActiveSession."Database Name" + '&nbsp' + Company.Name + '</p>' +
            '    <p>Objekt ' + pJQEntry."Object Caption to Run" + '&nbsp' + Format(pJQEntry."Object Type to Run") + '&nbsp ID: &nbsp' + Format(pJQEntry."Object ID to Run") + '</p>' +
            '    <p><b>Meldung:</b> ' + Format(pJQEntry."Error Message") + '</p>' +
            '    <p>Öffnen in Business Central:</p>' +
            '    <p><a href="' + Link + '">Job Queue Eintrag öffnen</a></p>' +
            '  </body>' +
            '</html>';

        EmailMessage.Create(pJQCat."HISSend Alert to E-Mail", SubjectText, MessageText, true);
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
    end;
}