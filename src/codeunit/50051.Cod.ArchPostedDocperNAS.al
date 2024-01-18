codeunit 50051 "HISArch. Posted Doc. per NAS"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-09  stw     1594         Implemented ECM Back Again
    //                         252          ArchiveSalesCreditMemoHeaderDirectECM: use correct setup-flag
    //                         991_1        new function: ReIndexEcmDocs
    // 

    Permissions = TableData "Sales Shipment Header" = rm,
                  TableData "Sales Invoice Header" = rm,
                  TableData "Sales Cr.Memo Header" = rm,
                  TableData "Issued Reminder Header" = rm,
                  TableData "Return Shipment Header" = rm,
                  TableData "Return Receipt Header" = rm;
    TableNo = "Job Queue Entry";

    trigger OnRun()
    begin
        ECMBridgeJobErrorTemp.Reset;
        ECMBridgeJobErrorTemp.DeleteAll;

        ECMBridgeJob.Reset;

        ECMBridgeSetup.Get;

        case UpperCase("Parameter String") of
            'RUNONNAS':
                "RunOnClient" := false;
            'RUNONCLIENT':
                "RunOnClient" := true;
            else
                "RunOnClient" := false;
        end;

        ProcessingPer := ProcessingPer::DirectECM;
        // Start TestMode
        // For testmode change these flags to TRUE.
        // Effect: Only try one document, no change of flag 'Document archived', Run on Client
        TestMode := false;
        // "RunOnClient" := FALSE;
        // Stop TestMode

        if ProcessingPer = ProcessingPer::DirectECM then begin
            TempDirectory := FileManagement.ServerCreateTempSubDirectory;

            ArchiveSalesShipmentHeaderDirectECM;

            ArchiveSalesInvoiceHeaderDirectECM;

            ArchiveSalesCreditMemoHeaderDirectECM;

            ArchivePurchInvoiceHeaderDirectECM;

            ArchiveIssuedReminderDirectECM;
        end;

        ECMBridgeJobErrorTemp.Reset;
        if not ECMBridgeJobErrorTemp.IsEmpty then begin
            Commit;
            if (ECMBridgeSetup."ErrorMessage e-mail-Adress" <> '') and
               (ECMBridgeSetup."Send ErrorMess. e-mail-Adress" <> '')
            then
                SendErrorPerMail(ECMBridgeSetup."ErrorMessage e-mail-Adress")
            else
                Error(C_ArchiveErr);
        end;
    end;

    var
        ECMBridgeJob: Record "ECMBridge Job";
        ECMBridgeJobErrorTemp: Record "ECMBridge Job" temporary;
        ReportSelection: Record "Report Selections";
        ApplicationMgt: Codeunit "Application System Constants";
        JobQueueMgmt: Codeunit "Job Queue Dispatcher";
        C_SourceTxt: Label 'Job Queue (periodic Archiving)';
        C_ArchiveErr: Label 'Error archiving posted documents';
        ECMBridgeSetup: Record "ECMBridge Setup";
        ProcessingPer: Option PrintPortal,PrintPortalPolling,DirectECM;
        FileManagement: Codeunit "File Management";
        TempDirectory: Text;
        ECMBridge: Codeunit "ECMBridge Serverside";
        FileNameArray: array[100] of Text[255];
        ServerFilePath: Text;
        ReturnValue: Text;
        Successful: Boolean;
        TestMode: Boolean;
        "RunOnClient": Boolean;
        ErrorTextExport: Text[250];

    local procedure ArchiveSalesShipmentHeader()
    var
        SalesShipmentHeaderLoc: Record "Sales Shipment Header";
        SameDocumentLoc: Record "Sales Shipment Header";
    begin
        if (ECMBridgeSetup."Archive Posted Sales Shipment" in [ECMBridgeSetup."Archive Posted Sales Shipment"::No]) then begin
            exit;
        end;

        with SalesShipmentHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                    ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                    ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Archived, ECMBridgeJob.Status::Completed);
                    ECMBridgeJob.SetRange("Table Name", TableName);
                    if not ECMBridgeJob.IsEmpty then begin
                        SameDocumentLoc.Reset;
                        SameDocumentLoc.Get("No.");
                        SameDocumentLoc."Document Archived" := true;
                        SameDocumentLoc.Modify(false);
                    end else begin
                        ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Created);
                        if ECMBridgeJob.IsEmpty then begin
                            SameDocumentLoc.Reset;
                            SameDocumentLoc.Get("No.");
                            SameDocumentLoc.SetRecFilter;
                            SameDocumentLoc.PrintRecords(false);
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure ArchiveSalesInvoiceHeader()
    var
        SalesInvoiceHeaderLoc: Record "Sales Invoice Header";
        SameDocumentLoc: Record "Sales Invoice Header";
    begin
        if ECMBridgeSetup."Archive Posted Sales Invoice" in [ECMBridgeSetup."Archive Posted Sales Invoice"::No] then begin
            exit;
        end;

        with SalesInvoiceHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                    ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                    ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Archived, ECMBridgeJob.Status::Completed);
                    ECMBridgeJob.SetRange("Table Name", TableName);
                    if not ECMBridgeJob.IsEmpty then begin
                        SameDocumentLoc.Reset;
                        SameDocumentLoc.Get("No.");
                        SameDocumentLoc."Document Archived" := true;
                        SameDocumentLoc.Modify(false);
                    end else begin
                        ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Created);
                        if ECMBridgeJob.IsEmpty then begin
                            SameDocumentLoc.Reset;
                            SameDocumentLoc.Get("No.");
                            SameDocumentLoc.SetRecFilter;
                            SameDocumentLoc.PrintRecords(false);
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure ArchiveSalesCreditMemoHeader()
    var
        SalesCMemoHeaderLoc: Record "Sales Cr.Memo Header";
        SameDocumentLoc: Record "Sales Cr.Memo Header";
    begin
        if ECMBridgeSetup."Archive Post. Sal. Credit Memo" in [ECMBridgeSetup."Archive Post. Sal. Credit Memo"::No] then begin
            exit;
        end;

        with SalesCMemoHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    if SalesCMemoHeaderLoc."Advance Document Type" = SalesCMemoHeaderLoc."Advance Document Type"::"AdvClos. Credit Memo" then begin
                        SameDocumentLoc.Reset;
                        SameDocumentLoc.Get("No.");
                        SameDocumentLoc."Document Archived" := true;
                        SameDocumentLoc.Modify(false);
                    end else begin
                        ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                        ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                        ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Archived, ECMBridgeJob.Status::Completed);
                        ECMBridgeJob.SetRange("Table Name", TableName);
                        if not ECMBridgeJob.IsEmpty then begin
                            SameDocumentLoc.Reset;
                            SameDocumentLoc.Get("No.");
                            SameDocumentLoc."Document Archived" := true;
                            SameDocumentLoc.Modify(false);
                        end else begin
                            ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Created);
                            if ECMBridgeJob.IsEmpty then begin
                                SameDocumentLoc.Reset;
                                SameDocumentLoc.Get("No.");
                                SameDocumentLoc.SetRecFilter;
                                SameDocumentLoc.PrintRecords(false);
                            end;

                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure ArchiveReturnReceiptHeader()
    var
        ReturnReceiptHeaderLoc: Record "Return Receipt Header";
        SameDocumentLoc: Record "Return Receipt Header";
    begin
        if ECMBridgeSetup."Archive P.Sales Return Receipt" in [ECMBridgeSetup."Archive P.Sales Return Receipt"::No] then begin
            exit;
        end;

        with ReturnReceiptHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                    ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                    ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Archived, ECMBridgeJob.Status::Completed);
                    ECMBridgeJob.SetRange("Table Name", TableName);
                    if not ECMBridgeJob.IsEmpty then begin
                        SameDocumentLoc.Reset;
                        SameDocumentLoc.Get("No.");
                        SameDocumentLoc."Document Archived" := true;
                        SameDocumentLoc.Modify(false);
                    end else begin
                        ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Created);
                        if ECMBridgeJob.IsEmpty then begin
                            SameDocumentLoc.Reset;
                            SameDocumentLoc.Get("No.");
                            SameDocumentLoc.SetRecFilter;
                            SameDocumentLoc.PrintRecords(false);
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure ArchiveReturnShipmentHeader()
    var
        ReturnShipmentHeaderLoc: Record "Return Shipment Header";
        SameDocumentLoc: Record "Return Shipment Header";
    begin
        if ECMBridgeSetup."Archive Post. Purch. Ret. Ship" in [ECMBridgeSetup."Archive Post. Purch. Ret. Ship"::No] then begin
            exit;
        end;

        with ReturnShipmentHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                    ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                    ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Archived, ECMBridgeJob.Status::Completed);
                    ECMBridgeJob.SetRange("Table Name", TableName);
                    if not ECMBridgeJob.IsEmpty then begin
                        SameDocumentLoc.Reset;
                        SameDocumentLoc.Get("No.");
                        SameDocumentLoc."Document Archived" := true;
                        SameDocumentLoc.Modify(false);
                    end else begin
                        ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Created);
                        if ECMBridgeJob.IsEmpty then begin
                            SameDocumentLoc.Reset;
                            SameDocumentLoc.Get("No.");
                            SameDocumentLoc.SetRecFilter;
                            SameDocumentLoc.PrintRecords(false);
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure ArchiveIssuedReminder()
    var
        IssuedReminderHeaderLoc: Record "Issued Reminder Header";
        SameDocumentLoc: Record "Issued Reminder Header";
    begin
        if ECMBridgeSetup."Archive Issued Reminders" in [ECMBridgeSetup."Archive Issued Reminders"::No] then begin
            exit;
        end;

        with IssuedReminderHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                    ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                    ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Archived, ECMBridgeJob.Status::Completed);
                    ECMBridgeJob.SetRange("Table Name", TableName);
                    if not ECMBridgeJob.IsEmpty then begin
                        SameDocumentLoc.Reset;
                        SameDocumentLoc.Get("No.");
                        SameDocumentLoc."Document Archived" := true;
                        SameDocumentLoc.Modify(false);
                    end else begin
                        ECMBridgeJob.SetRange(Status, ECMBridgeJob.Status::Created);
                        if ECMBridgeJob.IsEmpty then begin
                            SameDocumentLoc.Reset;
                            SameDocumentLoc.Get("No.");
                            SameDocumentLoc.SetRecFilter;
                            SameDocumentLoc.PrintRecords(false, false, true);
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure SendErrorPerMail(mailAddressPar: Text[250])
    var
        SMTPMail: Codeunit "SMTP Mail";
        SMTPMailSetup: Record "SMTP Mail Setup";
        errorMessageLoc: Text;
        Text003: Label '<font size="2" color="#FF0000" face="Verdana"><h4>%1</h4></font><font size="2" color="#00C000" face="Verdana"><p>%2</p><p><p>Automatic generated message from</p></p>%3 (%4)';
        Text004: Label 'Follow documents was not archived:';
        errorListLoc: Text;
    begin
        if not SMTPMailSetup.Get then
            exit;
        if mailAddressPar = '' then
            exit;

        if ECMBridgeJobErrorTemp.FindSet(false, false) then begin
            repeat
                errorListLoc += '<p>' + ECMBridgeJobErrorTemp."Table Name" + ': ' + ECMBridgeJobErrorTemp."Record Position" + '</p>';
            until ECMBridgeJobErrorTemp.Next = 0;
        end;

        errorMessageLoc := StrSubstNo(Text003, Text004, errorListLoc, C_SourceTxt, ApplicationMgt.ApplicationVersion);

        if (SMTPMailSetup."SMTP Server" <> '') and
           (SMTPMailSetup."SMTP Server Port" <> 0)
        then begin
            SMTPMail.CreateMessage(
              C_SourceTxt,                                             // SenderName
              ECMBridgeSetup."Send ErrorMess. e-mail-Adress",      // Sender-eMail
              mailAddressPar,                                      // Receipient
              C_ArchiveErr,                                             // Subject
              errorMessageLoc,                                     // Body
              true); // HTML Formatted
            SMTPMail.Send;
        end;
    end;

    local procedure NormalizeDate(date: Date): Text[10]
    var
        day: Text[10];
        month: Text[10];
        year: Text[10];
        varDate: Date;
    begin
        if date = 0D then
            exit('');
        day := Format(Date2DMY(date, 1));
        if StrLen(day) < 2 then
            day := '0' + day;
        month := Format(Date2DMY(date, 2));
        if StrLen(month) < 2 then
            month := '0' + month;
        year := Format(Date2DMY(date, 3));
        exit(year + '-' + month + '-' + day);
    end;

    local procedure ArchiveSalesShipmentHeaderDirectECM()
    var
        SalesShipmentHeaderLoc: Record "Sales Shipment Header";
        SameDocumentLoc: Record "Sales Shipment Header";
        TempFileNameLoc: Text;
        TempDateTextLoc: Text;
        TempDateLoc: Date;
        TempFilePathLoc: Text;
        TempCountyLoc: Text;
        CurrentPrintCountLoc: Integer;
        CurrentPrintCount: Integer;
    begin
        if ECMBridgeSetup."Archive Posted Sales Shipment" in [ECMBridgeSetup."Archive Posted Sales Shipment"::No] then begin
            exit;
        end;

        with SalesShipmentHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            SetFilter("No. Printed", '>0');
            if FindSet(false, false) then begin
                repeat
                    SameDocumentLoc.Reset;
                    SameDocumentLoc.Get("No.");
                    SameDocumentLoc.SetRecFilter;
                    CurrentPrintCount := SameDocumentLoc."No. Printed";
                    if CurrentPrintCount > 0 then begin
                        SameDocumentLoc."No. Printed" := 0;
                        SameDocumentLoc.Modify;
                        Commit;
                    end;

                    ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Shipment");
                    ReportSelection.SetFilter("Report ID", '<>0');
                    if ReportSelection.FindSet(false, false) then begin

                        TempDateTextLoc := NormalizeDate(SameDocumentLoc."Document Date");
                        if SameDocumentLoc."Sell-to Country/Region Code" = '' then
                            TempCountyLoc := 'DE'
                        else
                            TempCountyLoc := SameDocumentLoc."Sell-to Country/Region Code";

                        TempFileNameLoc := TempCountyLoc + '_LS_' + SameDocumentLoc."No." + '_' + TempDateTextLoc + '_' + SameDocumentLoc."Sell-to Customer No.";
                        ServerFilePath := TempDirectory + '\' + TempFileNameLoc + '.pdf';

                        REPORT.SaveAsPdf(ReportSelection."Report ID", ServerFilePath, SameDocumentLoc);

                        if FileManagement.ServerFileExists(ServerFilePath) then begin
                            if "RunOnClient" then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                //MESSAGE(TempFilePathLoc);
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                FileNameArray[1] := TempFilePathLoc + '\' + TempFileNameLoc + '.pdf';
                            end else begin
                                FileNameArray[1] := ServerFilePath;
                            end;
                            if TestMode then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                //MESSAGE(TempFilePathLoc);
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                HyperLink(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                Successful := true;
                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if ECMBridgeSetup."Export Posted Sales Shipment" then begin
                                        if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                            // ggf. ErrorTextExport auswerten
                                        end;
                                    end;
                                    FileManagement.DeleteClientDirectory(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                exit;
                            end else begin
                                ReturnValue := ECMBridge.ArchiveReport(FileNameArray,
                                                            SameDocumentLoc.TableName,
                                                            SameDocumentLoc.GetPosition(false),
                                                            0);
                                Successful := (ReturnValue = '');

                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."Document Archived" := true;
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if ECMBridgeSetup."Export Posted Sales Shipment" then begin
                                        if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                            // ggf. ErrorTextExport auswerten
                                        end;
                                    end;
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                FileManagement.DeleteServerFile(ServerFilePath);
                            end;
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure ArchiveSalesInvoiceHeaderDirectECM()
    var
        SalesInvoiceHeaderLoc: Record "Sales Invoice Header";
        SameDocumentLoc: Record "Sales Invoice Header";
        TempFileNameLoc: Text;
        TempDateTextLoc: Text;
        TempDateLoc: Date;
        TempFilePathLoc: Text;
        TempCountyLoc: Text;
        CurrentPrintCount: Integer;
    begin
        if ECMBridgeSetup."Archive Posted Sales Invoice" in [ECMBridgeSetup."Archive Posted Sales Invoice"::No] then begin
            exit;
        end;

        with SalesInvoiceHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    SameDocumentLoc.Reset;
                    SameDocumentLoc.Get("No.");
                    SameDocumentLoc.SetRecFilter;
                    CurrentPrintCount := SameDocumentLoc."No. Printed";
                    if CurrentPrintCount > 0 then begin
                        SameDocumentLoc."No. Printed" := 0;
                        SameDocumentLoc.Modify;
                        Commit;
                    end;

                    // Start KVS003.mfe
                    SameDocumentLoc.CalcFields("Print Closing Invoice");
                    if SameDocumentLoc."Print Closing Invoice" then
                        ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Adv.Cl.Cr.M")
                    else
                        ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Invoice");
                    // Stop KVS003.mfe
                    ReportSelection.SetFilter("Report ID", '<>0');
                    if ReportSelection.FindSet(false, false) then begin

                        TempDateTextLoc := NormalizeDate(SameDocumentLoc."Document Date");
                        if SameDocumentLoc."Sell-to Country/Region Code" = '' then
                            TempCountyLoc := 'DE'
                        else
                            TempCountyLoc := SameDocumentLoc."Sell-to Country/Region Code";

                        TempFileNameLoc := TempCountyLoc + '_RE_' + SameDocumentLoc."No." + '_' + TempDateTextLoc + '_' + SameDocumentLoc."Sell-to Customer No.";
                        ServerFilePath := TempDirectory + '\' + TempFileNameLoc + '.pdf';
                        //TempFileNameLoc := ServerFilePath + '.empty';

                        REPORT.SaveAsPdf(ReportSelection."Report ID", ServerFilePath, SameDocumentLoc);

                        if FileManagement.ServerFileExists(ServerFilePath) then begin
                            if "RunOnClient" then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                //MESSAGE(TempFilePathLoc);
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                FileNameArray[1] := TempFilePathLoc + '\' + TempFileNameLoc + '.pdf';
                            end else begin
                                FileNameArray[1] := ServerFilePath;
                            end;
                            if TestMode then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                //MESSAGE(TempFilePathLoc);
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                HyperLink(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                Successful := true;
                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if CurrentPrintCount = 0 then begin
                                        if ECMBridgeSetup."Export Posted Sales Invoice" then begin
                                            if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                                // ggf. ErrorTextExport auswerten
                                            end;
                                        end;
                                    end;
                                    FileManagement.DeleteClientDirectory(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                exit;
                            end else begin
                                ReturnValue := ECMBridge.ArchiveReport(FileNameArray,
                                                            SameDocumentLoc.TableName,
                                                            SameDocumentLoc.GetPosition(false),
                                                            0);
                                Successful := (ReturnValue = '');

                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."Document Archived" := true;
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if CurrentPrintCount = 0 then begin
                                        if ECMBridgeSetup."Export Posted Sales Invoice" then begin
                                            if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                                // ggf. ErrorTextExport auswerten
                                            end;
                                        end;
                                    end;
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                FileManagement.DeleteServerFile(ServerFilePath);
                            end;
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure ArchiveSalesCreditMemoHeaderDirectECM()
    var
        SalesCMemoHeaderLoc: Record "Sales Cr.Memo Header";
        SameDocumentLoc: Record "Sales Cr.Memo Header";
        TempFileNameLoc: Text;
        TempDateTextLoc: Text;
        TempDateLoc: Date;
        TempFilePathLoc: Text;
        TempCountyLoc: Text;
        CurrentPrintCount: Integer;
    begin
        if ECMBridgeSetup."Archive Post. Sal. Credit Memo" in [ECMBridgeSetup."Archive Post. Sal. Credit Memo"::No] then begin
            exit;
        end;

        with SalesCMemoHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    SameDocumentLoc.Reset;
                    SameDocumentLoc.Get("No.");
                    SameDocumentLoc.SetRecFilter;
                    CurrentPrintCount := SameDocumentLoc."No. Printed";
                    if CurrentPrintCount > 0 then begin
                        SameDocumentLoc."No. Printed" := 0;
                        SameDocumentLoc.Modify;
                        Commit;
                    end;

                    ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Cr.Memo");
                    ReportSelection.SetFilter("Report ID", '<>0');
                    if ReportSelection.FindSet(false, false) then begin

                        TempDateTextLoc := NormalizeDate(SameDocumentLoc."Document Date");
                        if SameDocumentLoc."Sell-to Country/Region Code" = '' then
                            TempCountyLoc := 'DE'
                        else
                            TempCountyLoc := SameDocumentLoc."Sell-to Country/Region Code";

                        TempFileNameLoc := TempCountyLoc + '_GU_' + SameDocumentLoc."No." + '_' + TempDateTextLoc + '_' + SameDocumentLoc."Sell-to Customer No.";
                        ServerFilePath := TempDirectory + '\' + TempFileNameLoc + '.pdf';
                        //TempFileNameLoc := ServerFilePath + '.empty';

                        REPORT.SaveAsPdf(ReportSelection."Report ID", ServerFilePath, SameDocumentLoc);

                        if FileManagement.ServerFileExists(ServerFilePath) then begin
                            if "RunOnClient" then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                //MESSAGE(TempFilePathLoc);
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                FileNameArray[1] := TempFilePathLoc + '\' + TempFileNameLoc + '.pdf';
                            end else begin
                                FileNameArray[1] := ServerFilePath;
                            end;
                            if TestMode then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                HyperLink(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                Successful := true;
                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if CurrentPrintCount = 0 then begin
                                        if ECMBridgeSetup."Export Post. Sales Cr. Memo" then begin
                                            if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                                // ggf. ErrorTextExport auswerten
                                            end;
                                        end;
                                    end;
                                    FileManagement.DeleteClientDirectory(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                exit;
                            end else begin
                                ReturnValue := ECMBridge.ArchiveReport(FileNameArray,
                                                            SameDocumentLoc.TableName,
                                                            SameDocumentLoc.GetPosition(false),
                                                            0);
                                Successful := (ReturnValue = '');

                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."Document Archived" := true;
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if CurrentPrintCount = 0 then begin
                                        if ECMBridgeSetup."Export Post. Sales Cr. Memo" then begin
                                            if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                                // ggf. ErrorTextExport auswerten
                                            end;
                                        end;
                                    end;
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                FileManagement.DeleteServerFile(ServerFilePath);
                            end;
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure ArchiveIssuedReminderDirectECM()
    var
        IssuedReminderHeaderLoc: Record "Issued Reminder Header";
        SameDocumentLoc: Record "Issued Reminder Header";
        TempFileNameLoc: Text;
        TempDateTextLoc: Text;
        TempDateLoc: Date;
        TempFilePathLoc: Text;
        TempCountyLoc: Text;
        CurrentPrintCount: Integer;
    begin
        if ECMBridgeSetup."Archive Issued Reminders" in [ECMBridgeSetup."Archive Issued Reminders"::No] then begin
            exit;
        end;

        with IssuedReminderHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    SameDocumentLoc.Reset;
                    SameDocumentLoc.Get("No.");
                    SameDocumentLoc.SetRecFilter;
                    CurrentPrintCount := SameDocumentLoc."No. Printed";
                    if CurrentPrintCount > 0 then begin
                        SameDocumentLoc."No. Printed" := 0;
                        SameDocumentLoc.Modify;
                        Commit;
                    end;

                    ReportSelection.SetRange(Usage, ReportSelection.Usage::Reminder);
                    ReportSelection.SetFilter("Report ID", '<>0');
                    if ReportSelection.FindSet(false, false) then begin

                        TempDateTextLoc := NormalizeDate(SameDocumentLoc."Document Date");
                        if SameDocumentLoc."Country/Region Code" = '' then
                            TempCountyLoc := 'DE'
                        else
                            TempCountyLoc := SameDocumentLoc."Country/Region Code";

                        TempFileNameLoc := TempCountyLoc + '_MA_' + SameDocumentLoc."No." + '_' + TempDateTextLoc + '_' + SameDocumentLoc."Customer No.";
                        ServerFilePath := TempDirectory + '\' + TempFileNameLoc + '.pdf';
                        //TempFileNameLoc := ServerFilePath + '.empty';

                        REPORT.SaveAsPdf(ReportSelection."Report ID", ServerFilePath, SameDocumentLoc);

                        if FileManagement.ServerFileExists(ServerFilePath) then begin
                            if "RunOnClient" then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                FileNameArray[1] := TempFilePathLoc + '\' + TempFileNameLoc + '.pdf';
                            end else begin
                                FileNameArray[1] := ServerFilePath;
                            end;
                            if TestMode then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                HyperLink(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                Successful := true;
                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if ECMBridgeSetup."Export Issued Reminders" then begin
                                        if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                            // ggf. ErrorTextExport auswerten
                                        end;
                                    end;
                                    FileManagement.DeleteClientDirectory(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                exit;
                            end else begin
                                ReturnValue := ECMBridge.ArchiveReport(FileNameArray,
                                                            SameDocumentLoc.TableName,
                                                            SameDocumentLoc.GetPosition(false),
                                                            0);
                                Successful := (ReturnValue = '');

                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."Document Archived" := true;
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if ECMBridgeSetup."Export Issued Reminders" then begin
                                        if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                            // ggf. ErrorTextExport auswerten
                                        end;
                                    end;
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                FileManagement.DeleteServerFile(ServerFilePath);
                            end;
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure ArchivePurchInvoiceHeaderDirectECM()
    var
        PurchInvHeaderLoc: Record "Purch. Inv. Header";
        SameDocumentLoc: Record "Purch. Inv. Header";
        TempFileNameLoc: Text;
        TempDateTextLoc: Text;
        TempDateLoc: Date;
        TempFilePathLoc: Text;
        TempCountyLoc: Text;
        CurrentPrintCount: Integer;
    begin
        if not ECMBridgeSetup.ArchivePostedInvoice then begin
            exit;
        end;

        with PurchInvHeaderLoc do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", false);
            if FindSet(false, false) then begin
                repeat
                    SameDocumentLoc.Reset;
                    SameDocumentLoc.Get("No.");
                    SameDocumentLoc.SetRecFilter;
                    CurrentPrintCount := SameDocumentLoc."No. Printed";
                    if CurrentPrintCount > 0 then begin
                        SameDocumentLoc."No. Printed" := 0;
                        SameDocumentLoc.Modify;
                        Commit;
                    end;

                    ReportSelection.SetRange(Usage, ReportSelection.Usage::"P.Invoice");
                    ReportSelection.SetFilter("Report ID", '<>0');
                    if ReportSelection.FindSet(false, false) then begin

                        TempDateTextLoc := NormalizeDate(SameDocumentLoc."Document Date");
                        if SameDocumentLoc."Buy-from Country/Region Code" = '' then
                            TempCountyLoc := 'DE'
                        else
                            TempCountyLoc := SameDocumentLoc."Buy-from Country/Region Code";

                        TempFileNameLoc := TempCountyLoc + '_ERG_' + SameDocumentLoc."No." + '_' + TempDateTextLoc + '_' + SameDocumentLoc."Buy-from Vendor No.";
                        ServerFilePath := TempDirectory + '\' + TempFileNameLoc + '.pdf';

                        REPORT.SaveAsPdf(ReportSelection."Report ID", ServerFilePath, SameDocumentLoc);

                        if FileManagement.ServerFileExists(ServerFilePath) then begin
                            if "RunOnClient" then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                FileNameArray[1] := TempFilePathLoc + '\' + TempFileNameLoc + '.pdf';
                            end else begin
                                FileNameArray[1] := ServerFilePath;
                            end;
                            if TestMode then begin
                                TempFilePathLoc := FileManagement.CreateClientTempSubDirectory;
                                FileManagement.DownloadToFile(ServerFilePath, TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                HyperLink(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                Successful := true;
                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if ECMBridgeSetup."Export Posted Purch. Invoice" then begin
                                        if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                            // ggf. ErrorTextExport auswerten
                                        end;
                                    end;
                                    FileManagement.DeleteClientDirectory(TempFilePathLoc + '\' + TempFileNameLoc + '.pdf');
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                exit;
                            end else begin
                                ReturnValue := ECMBridge.ArchiveReport(FileNameArray,
                                                            SameDocumentLoc.TableName,
                                                            SameDocumentLoc.GetPosition(false),
                                                            0);
                                Successful := (ReturnValue = '');

                                if Successful then begin
                                    SameDocumentLoc.Get(SameDocumentLoc."No.");
                                    SameDocumentLoc."Document Archived" := true;
                                    SameDocumentLoc."No. Printed" := CurrentPrintCount;
                                    SameDocumentLoc.Modify;
                                    Commit;
                                    if ECMBridgeSetup."Export Posted Purch. Invoice" then begin
                                        if not SavePDFToExportPath(FileNameArray, ErrorTextExport, TempFileNameLoc + '.pdf') then begin
                                            // ggf. ErrorTextExport auswerten
                                        end;
                                    end;
                                end else begin
                                    Error('%1 - %2: %3', ReturnValue, SameDocumentLoc.TableCaption, SameDocumentLoc."No.");
                                end;
                                FileManagement.DeleteServerFile(ServerFilePath);
                            end;
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure ResetFlag()
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SameDocumentLoc: Record "Sales Invoice Header";
    begin
        with SalesInvoiceHeader do begin
            Reset;
            SetCurrentKey("Document Archived");
            SetRange("Document Archived", true);
            SetRange("Print Closing Invoice", true);
            if FindSet(false, false) then begin
                repeat
                    SameDocumentLoc.Reset;
                    SameDocumentLoc.Get("No.");
                    SameDocumentLoc."Document Archived" := false;
                    SameDocumentLoc.Modify;
                    Commit;
                until Next = 0;
            end;
        end;
        Message('Fertig');
    end;

    local procedure SavePDFToExportPath(SourceFilePathArray: array[100] of Text[255]; var ErrorText: Text[250]; FileName: Text[250]): Boolean
    var
        FoerchSetupLoc: Record "ECMBridge Setup";
        ExportPathLoc: Text[255];
        PathLoc: Record "ECMBridge Setup";
        CurrentPrintCount: Integer;
    begin
        Error('Saving to PDF Export Path is unsupported right now.');
    end;

    [Scope('Internal')]
    procedure ReIndexEcmDocs(var xRecVar: Record "Purchase Header"; var RecVar: Record "Purchase Header"; var countPar: Integer; var countDocsChangedPar: Integer; OldVendNoPar: Code[10]; NewVendNoPar: Code[10]): Boolean
    var
        ECMBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        QueryLoc: DotNet Query;
        [RunOnClient]
        ParameterBuilderLoc: DotNet ParameterBuilder;
        ParameterLoc: Text;
        ParameterNewLoc: Text;
        "count": Integer;
        answerLoc: Boolean;
        oldVendorNoLoc: Code[20];
        newVendorNoLoc: Code[20];
        belegNoLoc: Code[20];
        exBelegNoLoc: Code[35];
        countDocsChanged: Integer;
        categoryLoc: Text;
        Text001: Label 'Error while updating document %1';
    begin
        ECMBridgeLoc.InitECMBridge;
        QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;

        ParameterBuilderLoc.Category('PSA/Einkauf');
        ParameterBuilderLoc.AddField('BelegNr', RecVar."No.", true, true, 10000, true, 'string');
        ParameterBuilderLoc.AddField('KreditorNr', OldVendNoPar, true, true, 20000, true, 'string');
        ParameterLoc := ParameterBuilderLoc.GetParameterString;

        QueryLoc.SetFieldValues(ParameterLoc);
        count := QueryLoc.Search();
        countDocsChanged := 0;
        if count > 0 then begin
            repeat
                QueryLoc.ModifyValue('KreditorNr', RecVar."Buy-from Vendor No.");
                QueryLoc.ModifyValue('KreditorName', RecVar."Buy-from Vendor Name");
                QueryLoc.ModifyValue('KontaktNr', RecVar."Buy-from Contact No.");
                QueryLoc.ModifyValue('KontaktName', RecVar."Buy-from Contact");
                categoryLoc := QueryLoc.Category;
                if QueryLoc.Update() = false then begin
                    Message(Text001, categoryLoc);
                end else begin
                    countDocsChanged := countDocsChanged + 1
                end;
            until QueryLoc.Next = false;
        end;

        countPar := count;
        countDocsChangedPar := countDocsChanged;

        exit(true);
    end;
}

