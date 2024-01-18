codeunit 50050 "HISArch. not post. Doc per NAS"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-09  stw     1594         Implemented ECM Back Again
    //                         1097         Direct Archiving via ECMBridge API (New Functions
    //                                       ArchivePurchHeaderPDF
    //                                       ArchivePurchHeaderSingle
    //                                       ArchiveReportPDF
    //                                       ArchiveSalesHeaderPDF
    //                                       ArchiveSalesHeaderSingle

    TableNo = "Job Queue Entry";

    trigger OnRun()
    begin
        ECMBridgeJobErrorTemp.Reset;
        ECMBridgeJobErrorTemp.DeleteAll;

        ECMBridgeJob.Reset;

        ECMBridgeSetup.Get;

        ArchiveSalesQuote;
        ArchiveSalesOrder;
        ArchivePurchQuote;
        ArchivePurchOrder;

        ECMBridgeJobErrorTemp.Reset;
        if not ECMBridgeJobErrorTemp.IsEmpty then begin
            Commit;
            if (ECMBridgeSetup."ErrorMessage e-mail-Adress" <> '') and (ECMBridgeSetup."Send ErrorMess. e-mail-Adress" <> '') then
                SendErrorPerMail(ECMBridgeSetup."ErrorMessage e-mail-Adress")
            else
                Error(C_KFW_ArchiveErr);
        end;
    end;

    var
        ECMBridgeJob: Record "ECMBridge Job";
        ECMBridgeJobErrorTemp: Record "ECMBridge Job" temporary;
        ECMBridgeSetup: Record "ECMBridge Setup";
        ReportSelection: Record "Report Selections";
        ApplicationMgt: Codeunit "Application System Constants";
        JobQueueMgmt: Codeunit "Job Queue Dispatcher";
        C_KFW_SourceTxt: Label 'Job Queue (periodic Archiving)';
        C_KFW_ArchiveErr: Label 'Error archiving un posted documents';
        C_InternalError: Label 'Parameter not allowed.';
        C_ECMInactive: Label '<ECMBridge isn''t active.>';

    local procedure ArchiveSalesQuote()
    begin
        if ECMBridgeSetup."Archive Unp. Sales Quote" in [ECMBridgeSetup."Archive Unp. Sales Quote"::No] then begin
            exit;
        end;

        ArchiveSalesHeader(0);
    end;

    local procedure ArchiveSalesOrder()
    begin
        if ECMBridgeSetup."Archive Unp. Sales Order" in [ECMBridgeSetup."Archive Unp. Sales Order"::No] then begin
            exit;
        end;
        ArchiveSalesHeader(1);
    end;

    local procedure ArchiveSalesHeader(DocTypePar: Option Quote,"Order")
    var
        SalesHeaderLoc: Record "Sales Header";
        SameDocumentLoc: Record "Sales Header";
        ArchiveDocumentLoc: Boolean;
    begin
        if not (DocTypePar in [DocTypePar::Quote, DocTypePar::Order]) then begin
            Error(C_InternalError);
        end;

        // Sales Quote + Order
        with SalesHeaderLoc do begin
            Reset;
            SetCurrentKey("Unp. Document to archive ECM");
            SetRange("Unp. Document to archive ECM", true);
            SetRange("Document Type", DocTypePar);
            if FindSet(false, false) then begin
                repeat
                    ArchiveDocumentLoc := false;
                    ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                    ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                    ECMBridgeJob.SetRange("Table Name", TableName);
                    if ECMBridgeJob.FindLast then begin
                        if ECMBridgeJob.Description <> '' then begin
                            ECMBridgeJobErrorTemp := ECMBridgeJob;
                            ECMBridgeJobErrorTemp."Record Position" := GetPosition(true);
                            ECMBridgeJobErrorTemp.Insert;
                        end;
                        if ECMBridgeJob.Status <> ECMBridgeJob.Status::Created then begin
                            // if status=created it was for a former version of the document, user has printed it once more
                            ArchiveDocumentLoc := true;
                        end;
                    end else begin
                        // there is no Archive-job for the document
                        ArchiveDocumentLoc := true;
                    end;

                    if ArchiveDocumentLoc then begin
                        // Print the Document by JobQeueUser with ECMArchiveOnlyPrinter to have a PDF + a new Job in EcmBridgeJobTable created by the Report
                        ReportSelection.Reset;
                        case "Document Type" of
                            "Document Type"::Quote:
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Quote");
                            "Document Type"::Order:
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Order");
                            else
                                FieldError("Document Type");
                        end;
                        ReportSelection.SetFilter("Report ID", '<>0');
                        ReportSelection.FindSet(false, false);
                        repeat
                            REPORT.RunModal(ReportSelection."Report ID", false, false, SalesHeaderLoc);
                        until ReportSelection.Next = 0;
                    end;
                    SameDocumentLoc.Reset;
                    if SameDocumentLoc.Get("Document Type", "No.") then begin
                        SameDocumentLoc."Unp. Document to archive ECM" := false;
                        SameDocumentLoc.Modify;
                    end;
                until Next = 0;
            end;
        end;
        // STOP KFW002.stw
    end;

    local procedure ArchivePurchQuote()
    begin
        if ECMBridgeSetup."Archive Unp. Purchase Quote" in [ECMBridgeSetup."Archive Unp. Purchase Quote"::No] then begin
            exit;
        end;
        ArchivePurchHeader(0);
    end;

    local procedure ArchivePurchOrder()
    begin
        if ECMBridgeSetup."Archive Unp. Purchase Order" in [ECMBridgeSetup."Archive Unp. Purchase Order"::No] then begin
            exit;
        end;
        ArchivePurchHeader(1);
    end;

    local procedure ArchivePurchHeader(DocTypePar: Option Quote,"Order")
    var
        PurchaseHeaderLoc: Record "Purchase Header";
        SameDocumentLoc: Record "Purchase Header";
        ArchiveDocumentLoc: Boolean;
    begin
        with PurchaseHeaderLoc do begin
            Reset;
            SetCurrentKey("Unp. Document to archive ECM");
            SetRange("Unp. Document to archive ECM", true);
            SetRange("Document Type", DocTypePar);
            if FindSet(false, false) then begin
                repeat
                    ArchiveDocumentLoc := false;
                    ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                    ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                    ECMBridgeJob.SetRange("Table Name", TableName);
                    if ECMBridgeJob.FindLast then begin
                        if ECMBridgeJob.Description <> '' then begin
                            ECMBridgeJobErrorTemp := ECMBridgeJob;
                            ECMBridgeJobErrorTemp."Record Position" := GetPosition(true);
                            ECMBridgeJobErrorTemp.Insert;
                        end;
                        if ECMBridgeJob.Status <> ECMBridgeJob.Status::Created then begin
                            // if status=created it was for a former version of the document, user has printed it once more
                            ArchiveDocumentLoc := true;
                        end;
                    end else begin
                        // there is no Archive-job for the document
                        ArchiveDocumentLoc := true;
                    end;

                    if ArchiveDocumentLoc then begin
                        // Print the Document by JobQeueUser with ECMArchiveOnlyPrinter to have a PDF + a new Job in EcmBridgeJobTable created by the Report
                        ReportSelection.Reset;
                        case "Document Type" of
                            "Document Type"::Quote:
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"P.Quote");
                            "Document Type"::Order:
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"P.Order");
                            else
                                FieldError("Document Type");
                        end;
                        ReportSelection.SetFilter("Report ID", '<>0');
                        ReportSelection.FindSet(false, false);
                        repeat
                            REPORT.RunModal(ReportSelection."Report ID", false, false, PurchaseHeaderLoc);
                        until ReportSelection.Next = 0;
                    end;
                    SameDocumentLoc.Reset;
                    if SameDocumentLoc.Get("Document Type", "No.") then begin
                        SameDocumentLoc."Unp. Document to archive ECM" := false;
                        SameDocumentLoc.Modify;
                    end;
                until Next = 0;
            end;
        end;
    end;

    local procedure SendErrorPerMail(MailAddressPar: Text[250])
    var
        SMTPMail: Codeunit "SMTP Mail";
        SMTPMailSetup: Record "SMTP Mail Setup";
        ErrorMessageLoc: Text;
        Text003: Label '<font size="2" color="#FF0000" face="Verdana"><h4>%1</h4></font><font size="2" color="#00C000" face="Verdana"><p>%2</p><p><p>Automatic generated message from</p></p>%3 (%4)';
        Text004: Label 'Follow documents was not archived:';
        ErrorListLoc: Text;
    begin
        if not SMTPMailSetup.Get then
            exit;
        if MailAddressPar = '' then
            exit;

        if ECMBridgeJobErrorTemp.FindSet(false, false) then begin
            repeat
                ErrorListLoc += '<p>' + ECMBridgeJobErrorTemp."Table Name" + ': ' + ECMBridgeJobErrorTemp."Record Position" + '</p>';
            until ECMBridgeJobErrorTemp.Next = 0;
        end;

        ErrorMessageLoc := StrSubstNo(Text003, Text004, ErrorListLoc, C_KFW_SourceTxt, ApplicationMgt.ApplicationVersion);

        if (SMTPMailSetup."SMTP Server" <> '') and (SMTPMailSetup."SMTP Server Port" <> 0) then begin
            SMTPMail.CreateMessage(
              C_KFW_SourceTxt,                                             // SenderName
              ECMBridgeSetup."Send ErrorMess. e-mail-Adress",      // Sender-eMail
              MailAddressPar,                                      // Receipient
              C_KFW_ArchiveErr,                                             // Subject
              ErrorMessageLoc,                                     // Body
              true); // HTML Formatted
            SMTPMail.Send;
        end;
    end;

    [Scope('Internal')]
    procedure ArchivePurchHeaderPDF(DocTypePar: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; var PurchHeaderVar: Record "Purchase Header")
    begin
        if not (DocTypePar in [DocTypePar::Quote, DocTypePar::Order, DocTypePar::"Blanket Order", DocTypePar::"Return Order"]) then
            Error(C_InternalError);

        ECMBridgeSetup.Get;
        if not ECMBridgeSetup."Archiving Active" then
            Error(C_ECMInactive);

        if (ECMBridgeSetup."Archive Unp. Purchase Quote" in [ECMBridgeSetup."Archive Unp. Purchase Quote"::OnPrint]) and
           (DocTypePar = DocTypePar::Quote)
        then begin
            ArchivePurchHeaderSingle(DocTypePar::Quote, PurchHeaderVar);
        end;
        if (ECMBridgeSetup."Archive Unp. Purchase Order" in [ECMBridgeSetup."Archive Unp. Purchase Order"::OnPrint]) and
           (DocTypePar = DocTypePar::Order)
        then begin
            ArchivePurchHeaderSingle(DocTypePar::Order, PurchHeaderVar);
        end;
        if (ECMBridgeSetup."Archive Purch. Blanket Order" in [ECMBridgeSetup."Archive Purch. Blanket Order"::OnPrint]) and
           (DocTypePar = DocTypePar::"Blanket Order")
        then begin
            ArchivePurchHeaderSingle(DocTypePar::"Blanket Order", PurchHeaderVar);
        end;
        if (ECMBridgeSetup."Archive Purch. Return Order" in [ECMBridgeSetup."Archive Purch. Return Order"::OnPrint]) and
           (DocTypePar = DocTypePar::"Return Order")
        then begin
            ArchivePurchHeaderSingle(DocTypePar::"Return Order", PurchHeaderVar);
        end;
    end;

    local procedure ArchivePurchHeaderSingle(DocTypePar: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; var PurchHeaderVar: Record "Purchase Header")
    var
        PurchaseHeaderLoc: Record "Purchase Header";
        SameDocumentLoc: Record "Purchase Header";
        ArchiveDocumentLoc: Boolean;
        RecIdLoc: RecordID;
        VarRecRef: Variant;
        ArchivingOK: Boolean;
        DmsUIDLoc: Text[50];
        ErrorTextLoc: Text[1024];
    begin
        if not (DocTypePar in [DocTypePar::Quote, DocTypePar::Order, DocTypePar::"Blanket Order", DocTypePar::"Return Order"]) then
            Error(C_InternalError);

        with PurchaseHeaderLoc do begin
            SetCurrentKey("No.", "Document Type");
            SetRange("No.", PurchHeaderVar."No.");
            SetRange("Document Type", DocTypePar);

            if FindSet(false, false) then begin
                repeat
                    ArchiveDocumentLoc := true;

                    if ArchiveDocumentLoc then begin
                        ReportSelection.Reset;
                        case "Document Type" of
                            "Document Type"::Quote:
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"P.Quote");
                            "Document Type"::Order:
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"P.Order");
                            "Document Type"::"Blanket Order":
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"P.Blanket");
                            "Document Type"::"Return Order":
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"P.Ret.Shpt.");
                            else
                                FieldError("Document Type");
                        end;

                        ReportSelection.SetFilter("Report ID", '<>0');
                        ReportSelection.FindSet(false, false);
                        repeat
                            SameDocumentLoc.Reset;
                            SameDocumentLoc.Get("Document Type", "No.");
                            SameDocumentLoc.SetRecFilter;
                            SameDocumentLoc."Unp. Document to archive ECM" := true;
                            SameDocumentLoc.Modify(false);
                            SameDocumentLoc.Get("Document Type", "No.");
                            RecIdLoc := SameDocumentLoc.RecordId;
                            ErrorTextLoc := '';
                            DmsUIDLoc := '';
                            ArchivingOK := false;
                            ArchivingOK := ArchiveReportPDF(ReportSelection."Report ID", RecIdLoc, 0, DmsUIDLoc, ErrorTextLoc);
                            ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                            ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                            ECMBridgeJob.SetRange("Table Name", TableName);
                            if ECMBridgeJob.FindLast then begin
                                if ArchivingOK then begin
                                    if ECMBridgeJob.Status = ECMBridgeJob.Status::Created then begin
                                        ECMBridgeJob.DMSUID := DmsUIDLoc;
                                        ECMBridgeJob.Status := ECMBridgeJob.Status::Completed;
                                        ECMBridgeJob.Modify;
                                    end;
                                end else begin
                                    if ECMBridgeJob.Status = ECMBridgeJob.Status::Created then begin
                                        ECMBridgeJob.Description := ErrorTextLoc;
                                        ECMBridgeJob.Modify;
                                    end;
                                end;
                            end;

                        until ReportSelection.Next = 0;
                    end;
                    if ArchivingOK then begin
                        SameDocumentLoc.Reset;
                        if SameDocumentLoc.Get("Document Type", "No.") and
                           SameDocumentLoc."Unp. Document to archive ECM"
                        then begin
                            SameDocumentLoc."Unp. Document to archive ECM" := false;
                            SameDocumentLoc.Modify;
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure ArchiveReportPDF(ReportIdPar: Integer; RecordIDPar: RecordID; FieldMapNoPar: Integer; var DmsUIDVar: Text[50]; var ErrorTextVar: Text[1024]): Boolean
    var
        ECMBridgeServerside: Codeunit "ECMBridge Serverside";
        TempFileNameLoc: Text;
        TempDateTextLoc: Text;
        TempDateLoc: Date;
        TempFilePathLoc: Text;
        TempCountyLoc: Text;
        CurrentPrintCountLoc: Integer;
        CurrentPrintCount: Integer;
        FileManagementLoc: Codeunit "File Management";
        RecRefLoc: RecordRef;
        VarRecRefLoc: Variant;
        FileNameArrayLoc: array[100] of Text[255];
        ReturnValue: Text[1024];
        ParameterStringLoc: Text;
        IndexArchivingLoc: DotNet IndexArchivingSilent;
        iLoc: Integer;
        TableNameLoc: Text;
        PurchHeaderLoc: Record "Purchase Header";
    begin
        if ReportIdPar = 0 then
            exit(false);

        TempFilePathLoc := FileManagementLoc.ServerTempFileName('PDF');

        RecRefLoc.Open(RecordIDPar.TableNo);
        RecRefLoc.Get(RecordIDPar);
        RecRefLoc.SetRecFilter;
        VarRecRefLoc := RecRefLoc;

        REPORT.SaveAsPdf(ReportIdPar, TempFilePathLoc, VarRecRefLoc);

        if FileManagementLoc.ServerFileExists(TempFilePathLoc) then begin
            FileNameArrayLoc[1] := TempFilePathLoc;
            ECMBridgeServerside.InitECMBridge;
            IndexArchivingLoc := IndexArchivingLoc.IndexArchivingSilent(ECMBridgeServerside.GetClientSession);
            TableNameLoc := RecRefLoc.Name;
            if FieldMapNoPar = 0 then begin
                ParameterStringLoc := ECMBridgeServerside.PerformDefaultMappingBericht(TableNameLoc, RecRefLoc.GetPosition(false))
            end else begin
                ParameterStringLoc := ECMBridgeServerside.PerformMapping(0, TableNameLoc, RecRefLoc.GetPosition(false), FieldMapNoPar);
            end;
            if ParameterStringLoc <> '' then begin
                IndexArchivingLoc.SetFieldValues(ParameterStringLoc);
                for iLoc := 1 to 99 do begin
                    if FileNameArrayLoc[iLoc] <> '' then
                        IndexArchivingLoc.AddFile(FileNameArrayLoc[iLoc]);
                end;
                DmsUIDVar := IndexArchivingLoc.SaveAndGetId;
                if DmsUIDVar = '' then begin
                    ErrorTextVar := IndexArchivingLoc.LastError();
                    exit(false);
                end;
            end;
        end else begin
            ErrorTextVar := 'Datei wurde nicht erstellt: ' + TempFilePathLoc;
            exit(false);
        end;
        exit(true);
    end;

    [Scope('Internal')]
    procedure ArchiveSalesHeaderPDF(DocTypePar: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; var SalesHeaderVar: Record "Sales Header")
    begin
        if not (DocTypePar in [DocTypePar::Quote, DocTypePar::Order, DocTypePar::"Blanket Order", DocTypePar::"Return Order"]) then
            exit;
        ECMBridgeSetup.Get;
        if not ECMBridgeSetup."Archiving Active" then
            Error(C_ECMInactive);

        if (ECMBridgeSetup."Archive Unp. Sales Quote" in [ECMBridgeSetup."Archive Unp. Sales Quote"::OnPrint]) and
           (DocTypePar = DocTypePar::Quote)
        then begin
            ArchiveSalesHeaderSingle(DocTypePar::Quote, SalesHeaderVar);
        end;
        if (ECMBridgeSetup."Archive Unp. Sales Order" in [ECMBridgeSetup."Archive Unp. Sales Order"::OnPrint]) and
           (DocTypePar = DocTypePar::Order)
        then begin
            ArchiveSalesHeaderSingle(DocTypePar::Order, SalesHeaderVar);
        end;
        if (ECMBridgeSetup."Archive Sales Blanket Order" in [ECMBridgeSetup."Archive Sales Blanket Order"::OnPrint]) and
           (DocTypePar = DocTypePar::"Blanket Order")
        then begin
            ArchiveSalesHeaderSingle(DocTypePar::"Blanket Order", SalesHeaderVar);
        end;
        if (ECMBridgeSetup."Archive Sales Return Order" in [ECMBridgeSetup."Archive Sales Return Order"::OnPrint]) and
           (DocTypePar = DocTypePar::"Return Order")
        then begin
            ArchiveSalesHeaderSingle(DocTypePar::"Return Order", SalesHeaderVar);
        end;
    end;

    local procedure ArchiveSalesHeaderSingle(DocTypePar: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; var SalesHeaderVar: Record "Sales Header")
    var
        SalesHeaderLoc: Record "Sales Header";
        SameDocumentLoc: Record "Sales Header";
        ArchiveDocumentLoc: Boolean;
        RecIdLoc: RecordID;
        VarRecRef: Variant;
        ArchivingOK: Boolean;
        DmsUIDLoc: Text[50];
        ErrorTextLoc: Text[1024];
    begin
        if not (DocTypePar in [DocTypePar::Quote, DocTypePar::Order, DocTypePar::"Blanket Order", DocTypePar::"Return Order"]) then
            Error(C_InternalError);

        with SalesHeaderLoc do begin
            SetCurrentKey("No.", "Document Type");
            SetRange("No.", SalesHeaderVar."No.");
            SetRange("Document Type", DocTypePar);
            if FindSet(false, false) then begin
                repeat
                    ArchiveDocumentLoc := true;
                    if ArchiveDocumentLoc then begin
                        ReportSelection.Reset;
                        case "Document Type" of
                            "Document Type"::Quote:
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Quote");
                            "Document Type"::Order:
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Order");
                            "Document Type"::"Blanket Order":
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Blanket");
                            "Document Type"::"Return Order":
                                ReportSelection.SetRange(Usage, ReportSelection.Usage::"S.Ret.Rcpt.");
                            else
                                FieldError("Document Type");
                        end;

                        ReportSelection.SetFilter("Report ID", '<>0');
                        ReportSelection.FindSet(false, false);
                        repeat
                            SameDocumentLoc.Reset;
                            SameDocumentLoc.Get("Document Type", "No.");
                            SameDocumentLoc.SetRecFilter;
                            SameDocumentLoc."Unp. Document to archive ECM" := true;
                            SameDocumentLoc.Modify(false);
                            SameDocumentLoc.Get("Document Type", "No.");
                            RecIdLoc := SameDocumentLoc.RecordId;
                            ErrorTextLoc := '';
                            DmsUIDLoc := '';
                            ArchivingOK := false;
                            ArchivingOK := ArchiveReportPDF(ReportSelection."Report ID", RecIdLoc, 0, DmsUIDLoc, ErrorTextLoc);
                            ECMBridgeJob.SetRange(Company, ECMBridgeSetup."Company Name");
                            ECMBridgeJob.SetRange("Record Position", GetPosition(false));
                            ECMBridgeJob.SetRange("Table Name", TableName);
                            if ECMBridgeJob.FindLast then begin
                                if ArchivingOK then begin
                                    if ECMBridgeJob.Status = ECMBridgeJob.Status::Created then begin
                                        ECMBridgeJob.DMSUID := DmsUIDLoc;
                                        ECMBridgeJob.Status := ECMBridgeJob.Status::Completed;
                                        ECMBridgeJob.Modify;
                                    end;
                                end else begin
                                    if ECMBridgeJob.Status = ECMBridgeJob.Status::Created then begin
                                        ECMBridgeJob.Description := ErrorTextLoc;
                                        ECMBridgeJob.Modify;
                                    end;
                                end;
                            end;
                        until ReportSelection.Next = 0;
                    end;
                    if ArchivingOK then begin
                        SameDocumentLoc.Reset;
                        if SameDocumentLoc.Get("Document Type", "No.") and
                           SameDocumentLoc."Unp. Document to archive ECM"
                        then begin
                            SameDocumentLoc."Unp. Document to archive ECM" := false;
                            SameDocumentLoc.Modify;
                        end;
                    end;
                until Next = 0;
            end;
        end;
    end;
}

