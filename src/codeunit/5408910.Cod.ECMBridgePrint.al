codeunit 5408910 "HISECMBridge Print"
{
    // ECMOnAfterPrintReportSub------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Codeunit to manage ECMBridge Print to PDF functionality
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 021       2016-07-21  HAG/kh              Implementation of EcmBridgeSetup.DatabaseCode
    // 
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBridge
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-03-08  kha               add new parameters in SetIndexFields Calls
    // 003 2019-12-17  kha               add functions for archiving printed documents
    // 004 2019-12-17  kha               use record copy for status update
    // 005 2020-02-14  kha               add filter Mandant in ArchivePostedDocs
    // 006 2020-05-18  kha               access "Master Report Layout Code" as reference
    // 007 2020-12-14  kha               use handled pattern for ECMOnBeforeSaveAsPDF Event


    trigger OnRun()
    begin
        //Archiving posted documents
        ArchivePostedDocs();
    end;

    var
        Text0001: Label 'This Document Type is not supported.';
        Text0002: Label 'No report defined.';
        VendTrialBal: Report "Vendor - Trial Balance";
        CustTrialBal: Report "Customer - Trial Balance";
        ECMBridgeSetup: Record "ECMBridge Setup";
        ReportSelection: Record "Report Selections";
        C_InternalError: Label 'Parameter not allowed.';
        C_ECMInactive: Label '<ECMBridge isn''t active.>';
        EcmBridgeServer: Codeunit "ECMBridge Serverside";
        ReportLayoutSelection: Record "Report Layout Selection";
        ErrorTextVar: Text;

    [Scope('Internal')]
    procedure ArchiveOrQueueDoc(var ReportSelectionsVar: Record "Report Selections"; RecordPar: Variant; ActionTypePar: Option Print,Mail,SendToDisk,SendToZip,Post)
    var
        FilePathLoc: Text;
        FileMgt: Codeunit "File Management";
        RecRefLoc: RecordRef;
        ReportLayoutSelLoc: Record "Report Layout Selection";
        FileNameLoc: Text;
        FileMgtLoc: Codeunit "File Management";
        SalesHeaderLoc: Record "Sales Header";
        PurchaseHeaderLoc: Record "Purchase Header";
        FieldRefLoc: FieldRef;
        SalesShipmentHeaderLoc: Record "Sales Shipment Header";
        SalesInvoiceHeaderLoc: Record "Sales Invoice Header";
        SalesCMemoHeaderLoc: Record "Sales Cr.Memo Header";
        ReturnReceiptHeaderLoc: Record "Return Receipt Header";
        IssuedReminderHeaderLoc: Record "Issued Reminder Header";
        PurchInvHeaderLoc: Record "Purch. Inv. Header";
        ReturnShipmentHeaderLoc: Record "Return Shipment Header";
        IssuedDelivReminderHeaderLoc: Record "Issued Deliv. Reminder Header";
        PurchCrMemoHdrLoc: Record "Purch. Cr. Memo Hdr.";
        PurchRcptHeaderLoc: Record "Purch. Rcpt. Header";
        PostedWhseShptHeaderLoc: Record "Posted Whse. Shipment Header";
    begin
        if not ECMBridgeSetup.Get then
            exit;
        if not ECMBridgeSetup."Archiving Active" then
            exit;

        RecRefLoc.GetTable(RecordPar);
        case RecRefLoc.Number of
            DATABASE::"Sales Header":
                begin
                    FieldRefLoc := RecRefLoc.Field(1);
                    if (ECMBridgeSetup."Archive Unp. Sales Quote" = ECMBridgeSetup."Archive Unp. Sales Quote"::OnPrint) and (Format(FieldRefLoc.Value) = Format(SalesHeaderLoc."Document Type"::Quote)) then
                        ArchiveDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                    if (ECMBridgeSetup."Archive Unp. Sales Order" = ECMBridgeSetup."Archive Unp. Sales Order"::OnPrint) and (Format(FieldRefLoc.Value) = Format(SalesHeaderLoc."Document Type"::Order)) then
                        ArchiveDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                    if (ECMBridgeSetup."Archive Sales Blanket Order" = ECMBridgeSetup."Archive Sales Blanket Order"::OnPrint) and (Format(FieldRefLoc.Value) = Format(SalesHeaderLoc."Document Type"::"Blanket Order")) then
                        ArchiveDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                    if (ECMBridgeSetup."Archive Sales Return Order" = ECMBridgeSetup."Archive Sales Return Order"::OnPrint) and (Format(FieldRefLoc.Value) = Format(SalesHeaderLoc."Document Type"::"Return Order")) then
                        ArchiveDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Purchase Header":
                begin
                    FieldRefLoc := RecRefLoc.Field(1);
                    if (ECMBridgeSetup."Archive Unp. Purchase Quote" = ECMBridgeSetup."Archive Unp. Purchase Quote"::OnPrint) and (Format(FieldRefLoc.Value) = Format(PurchaseHeaderLoc."Document Type"::Quote)) then
                        ArchiveDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                    if (ECMBridgeSetup."Archive Unp. Purchase Order" = ECMBridgeSetup."Archive Unp. Purchase Order"::OnPrint) and (Format(FieldRefLoc.Value) = Format(PurchaseHeaderLoc."Document Type"::Order)) then
                        ArchiveDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                    if (ECMBridgeSetup."Archive Purch. Blanket Order" = ECMBridgeSetup."Archive Purch. Blanket Order"::OnPrint) and (Format(FieldRefLoc.Value) = Format(PurchaseHeaderLoc."Document Type"::"Blanket Order")) then
                        ArchiveDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                    if (ECMBridgeSetup."Archive Purch. Return Order" = ECMBridgeSetup."Archive Purch. Return Order"::OnPrint) and (Format(FieldRefLoc.Value) = Format(PurchaseHeaderLoc."Document Type"::"Return Order")) then
                        ArchiveDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Sales Shipment Header":
                begin
                    if (ECMBridgeSetup."Archive Posted Sales Shipment" = ECMBridgeSetup."Archive Posted Sales Shipment"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Posted Sales Shipment" = ECMBridgeSetup."Archive Posted Sales Shipment"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Sales Invoice Header":
                begin
                    if (ECMBridgeSetup."Archive Posted Sales Invoice" = ECMBridgeSetup."Archive Posted Sales Invoice"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Posted Sales Invoice" = ECMBridgeSetup."Archive Posted Sales Invoice"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Sales Cr.Memo Header":
                begin
                    if (ECMBridgeSetup."Archive Post. Sal. Credit Memo" = ECMBridgeSetup."Archive Post. Sal. Credit Memo"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Post. Sal. Credit Memo" = ECMBridgeSetup."Archive Post. Sal. Credit Memo"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Return Receipt Header":
                begin
                    if (ECMBridgeSetup."Archive P.Sales Return Receipt" = ECMBridgeSetup."Archive P.Sales Return Receipt"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive P.Sales Return Receipt" = ECMBridgeSetup."Archive P.Sales Return Receipt"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            EcmBridgeServer.GetTableID(IssuedReminderHeaderLoc.TableName):
                begin
                    if (ECMBridgeSetup."Archive Issued Reminders" = ECMBridgeSetup."Archive Issued Reminders"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Issued Reminders" = ECMBridgeSetup."Archive Issued Reminders"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Purch. Inv. Header":
                begin
                    if (ECMBridgeSetup."Archive Purch. Posted Invoice" = ECMBridgeSetup."Archive Purch. Posted Invoice"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Purch. Posted Invoice" = ECMBridgeSetup."Archive Purch. Posted Invoice"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Return Shipment Header":
                begin
                    if (ECMBridgeSetup."Archive Post. Purch. Ret. Ship" = ECMBridgeSetup."Archive Post. Purch. Ret. Ship"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Post. Purch. Ret. Ship" = ECMBridgeSetup."Archive Post. Purch. Ret. Ship"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Issued Deliv. Reminder Header":
                begin
                    if (ECMBridgeSetup."Archive Issued Del. Reminder" = ECMBridgeSetup."Archive Issued Del. Reminder"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Issued Del. Reminder" = ECMBridgeSetup."Archive Issued Del. Reminder"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Purch. Cr. Memo Hdr.":
                begin
                    if (ECMBridgeSetup."Archive Purch. Posted Cr. Memo" = ECMBridgeSetup."Archive Purch. Posted Cr. Memo"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Purch. Posted Cr. Memo" = ECMBridgeSetup."Archive Purch. Posted Cr. Memo"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Purch. Rcpt. Header":
                begin
                    if (ECMBridgeSetup."Archive Purch. Posted Receipt" = ECMBridgeSetup."Archive Purch. Posted Receipt"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Purch. Posted Receipt" = ECMBridgeSetup."Archive Purch. Posted Receipt"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Posted Whse. Shipment Header":
                begin
                    if (ECMBridgeSetup."Archive Posted Whse. Shipment" = ECMBridgeSetup."Archive Posted Whse. Shipment"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Posted Whse. Shipment" = ECMBridgeSetup."Archive Posted Whse. Shipment"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Service Header":
                begin
                    if (ECMBridgeSetup."Archive Service Order" = ECMBridgeSetup."Archive Service Order"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                        ArchiveDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Service Shipment Header":
                begin
                    if (ECMBridgeSetup."Archive Service Posted Shipm." = ECMBridgeSetup."Archive Service Posted Shipm."::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Service Posted Shipm." = ECMBridgeSetup."Archive Service Posted Shipm."::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Service Invoice Header":
                begin
                    if (ECMBridgeSetup."Archive Service Posted Invoice" = ECMBridgeSetup."Archive Service Posted Invoice"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Service Posted Invoice" = ECMBridgeSetup."Archive Service Posted Invoice"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

            DATABASE::"Service Cr.Memo Header":
                begin
                    if (ECMBridgeSetup."Archive Service Posted Cr.Memo" = ECMBridgeSetup."Archive Service Posted Cr.Memo"::OnPost) and (ActionTypePar = ActionTypePar::Post) then
                        QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar)
                    else
                        if (ECMBridgeSetup."Archive Service Posted Cr.Memo" = ECMBridgeSetup."Archive Service Posted Cr.Memo"::OnPrint) and (ActionTypePar <> ActionTypePar::Post) then
                            QueueDoc(ReportSelectionsVar, RecordPar, ActionTypePar);
                end;

        end;
    end;

    [Scope('Internal')]
    procedure QueueDoc(var ReportSelectionsVar: Record "Report Selections"; RecordPar: Variant; ActionTypePar: Option Print,Mail,SendToDisk,SendToZip): Boolean
    var
        RecRefLoc: RecordRef;
        ECMJobLoc: Record "ECMBridge Job";
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        FldMapLineLoc: Record "Fieldmapping Line";
        FldMapFunctionLoc: Record "Fieldmapping Function";
        ECMIndexLoc: Record "ECMBridge Index";
        ECMLinkedDocLoc: Record "ECMBridge Linked Doc";
        LoopCountLoc: Integer;
        ReturnValueLoc: array[1000] of Text;
        RetValCountLoc: Integer;
        FldRefLoc: FieldRef;
        OptionValueAsTextLoc: Text[250];
        varValue: Variant;
        FileNamesArrayLoc: array[100] of Text[255];
        FileCount: Integer;
        TempFile: File;
        OutStream: OutStream;
        InStream: InStream;
    begin
        RecRefLoc.GetTable(RecordPar);
        TableIDLoc := RecRefLoc.Number;
        if not GeneratePdf(ReportSelectionsVar, RecordPar, ActionTypePar, FileNamesArrayLoc) then begin
            ErrorTextVar := 'Datei wurde nicht erstellt: ' + FileNamesArrayLoc[1];
            exit(false);
        end;

        FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
        FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Report);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        FldMapHeadLoc.SetRange(Disabled, false);
        if FldMapHeadLoc.FindSet then begin
            ECMJobLoc.Init;
            ECMJobLoc.Company := ECMBridgeSetup."Company Name";
            ECMJobLoc.DocumentID := DelChr(CreateGuid, '=', '{-}');
            ECMJobLoc.CreationDate := Today;
            ECMJobLoc.CreationTime := Time;
            ECMJobLoc.User := CopyStr(UserId, 1, 50);
            ECMJobLoc.Definition := EcmBridgeServer.GetDocType(RecRefLoc, FldMapHeadLoc.Schema, TableIDLoc, FldMapHeadLoc."Field No. Schema Extension");
            ECMJobLoc.Status := ECMJobLoc.Status::Created;
            ECMJobLoc."Table Name" := RecRefLoc.Name;
            ECMJobLoc."Record Position" := Format(RecRefLoc.GetPosition);
            ECMJobLoc.FieldmappingNo := FldMapHeadLoc."Entry No.";
            ECMJobLoc.IsRevision := FldMapHeadLoc.Revision;
            ECMJobLoc.MultipleArchiving := false;
            if FldMapHeadLoc."Multiple Archiving" = 0 then
                ECMJobLoc.MultipleArchiving := true;
            ECMJobLoc.PrintPath := '';
            ECMJobLoc.PrintAsPDF := false;
            ECMJobLoc."Add Business Paper" := false;
            ECMJobLoc.ServerUrl := ECMBridgeSetup.URL;
            if ECMJobLoc.Insert then;

            Clear(FldMapLineLoc);
            FldMapLineLoc.SetRange("Entry No.", FldMapHeadLoc."Entry No.");
            if FldMapLineLoc.FindSet then begin
                LoopCountLoc := 1;
                repeat
                    FldMapLineLoc.CalcFields("Schema Field Name");

                    ECMIndexLoc.Init;
                    ECMIndexLoc.JobNo := ECMJobLoc."No.";
                    ECMIndexLoc.DMSFieldName := FldMapLineLoc."Schema Field Name";
                    ECMIndexLoc.LineNo := LoopCountLoc;

                    if FldMapLineLoc."NAV Field No." = 0 then begin
                        ECMIndexLoc.DMSFieldValue := FldMapLineLoc."Alternative Value";
                        if FldMapFunctionLoc.Get(FldMapLineLoc."Alternative Value", FldMapLineLoc."Schema Type") then begin
                            Clear(ReturnValueLoc);
                            FldMapFunctionLoc.GetAlternativeValue(FldMapHeadLoc."Entry No.",
                                                      TableIDLoc,
                                                      Format(RecRefLoc.GetPosition),
                                                      FldMapHeadLoc."Action Object",
                                                      FldMapHeadLoc."Action Type",
                                                      '',
                                                      '',
                                                      ReturnValueLoc);

                            for RetValCountLoc := 1 to 1000 do
                                if (RetValCountLoc = 1) or (ReturnValueLoc[RetValCountLoc] <> '') then begin
                                    ECMIndexLoc.LineNo := LoopCountLoc;
                                    ECMIndexLoc.DMSFieldValue := ReturnValueLoc[RetValCountLoc];
                                    ECMIndexLoc.IsFilter := FldMapLineLoc.IsKeyField;
                                    if ECMIndexLoc.Insert then;
                                    LoopCountLoc += 1;
                                end;
                        end else
                            if ECMIndexLoc.Insert then;
                    end else begin
                        FldRefLoc := RecRefLoc.Field(FldMapLineLoc."NAV Field No.");
                        if EcmBridgeServer.IsFlowField(FldMapLineLoc."Table ID", FldMapLineLoc."NAV Field No.") then
                            FldRefLoc.CalcField;
                        if OptionValueAsTextLoc <> '' then
                            ECMIndexLoc.DMSFieldValue := OptionValueAsTextLoc
                        else begin
                            varValue := FldRefLoc.Value;
                            if varValue.IsDate then
                                ECMIndexLoc.DMSFieldValue := EcmBridgeServer.NormalizeDate(varValue)
                            else
                                if varValue.IsDecimal then
                                    ECMIndexLoc.DMSFieldValue := Format(varValue, 0, 1)
                                else
                                    ECMIndexLoc.DMSFieldValue := Format(FldRefLoc.Value);
                        end;

                        OptionValueAsTextLoc := EcmBridgeServer.GetOptionValue(RecRefLoc.Number, FldRefLoc.Number, RecRefLoc.GetPosition(false));
                        ECMIndexLoc.IsFilter := FldMapLineLoc.IsKeyField;
                        if ECMIndexLoc.DMSFieldValue <> '' then begin
                            if ECMIndexLoc.Insert then;
                        end;
                        LoopCountLoc += 1;
                    end;
                until FldMapLineLoc.Next = 0;
            end;

            for FileCount := 1 to 100 do begin
                if FileNamesArrayLoc[FileCount] <> '' then begin
                    ECMLinkedDocLoc.Init;
                    ECMLinkedDocLoc.JobNo := ECMJobLoc."No.";
                    ECMLinkedDocLoc.LineNo := FileCount;
                    ECMLinkedDocLoc.Archive := true;
                    ECMLinkedDocLoc.FilePath := EcmBridgeServer.BuildFilename(RecRefLoc.GetPosition);
                    if FileCount > 1 then
                        ECMLinkedDocLoc.FilePath := Format(FileCount) + '_' + ECMLinkedDocLoc.FilePath;
                    ECMLinkedDocLoc.Type := ECMLinkedDocLoc.Type::FILE;
                    ECMLinkedDocLoc.Insert(false);
                    TempFile.Open(FileNamesArrayLoc[FileCount]);
                    TempFile.CreateInStream(InStream);
                    ECMLinkedDocLoc.Content.CreateOutStream(OutStream);
                    CopyStream(OutStream, InStream);
                    ECMLinkedDocLoc.Modify;
                    Commit;
                    TempFile.Close;
                    if Erase(FileNamesArrayLoc[FileCount]) then;
                end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure ArchiveDoc(var ReportSelectionsVar: Record "Report Selections"; RecordPar: Variant; ActionTypePar: Option Print,Mail,SendToDisk,SendToZip): Boolean
    var
        RecRefLoc: RecordRef;
        ERR001: Label 'Error while running the report:';
        ERR002: Label 'Document No.:';
        FileNamesArrayLoc: array[100] of Text[255];
        FileCount: Integer;
        DmsUIDLoc: Text;
    begin
        RecRefLoc.GetTable(RecordPar);

        DmsUIDLoc := '';
        if GeneratePdf(ReportSelectionsVar, RecordPar, ActionTypePar, FileNamesArrayLoc) then begin
            DmsUIDLoc := EcmBridgeServer.ArchiveReportAndGetId(FileNamesArrayLoc, RecRefLoc.Name, RecRefLoc.GetPosition(false), 0);
        end;
        if DmsUIDLoc = '' then begin
            ErrorTextVar := 'Datei wurde nicht erstellt: ' + FileNamesArrayLoc[1];
            exit(false);
        end;

        for FileCount := 1 to 100 do begin
            if FileNamesArrayLoc[FileCount] <> '' then begin
                if Erase(FileNamesArrayLoc[FileCount]) then;
            end;
        end;

        exit(true);
    end;

    [Scope('Internal')]
    procedure GeneratePdf(var ReportSelectionsVar: Record "Report Selections"; RecordPar: Variant; ActionTypePar: Option Print,Mail,SendToDisk,SendToZip; var FileNamesArrayVar: array[100] of Text[255]): Boolean
    var
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        FilePathLoc: Text;
        FileMgtLoc: Codeunit "File Management";
        FileNameLoc: Text;
        VarRecRefLoc: Variant;
        LastErrorTextLoc: Text;
        ERR001: Label 'Error while running the report:';
        ERR002: Label 'Document No.:';
        ReportLayoutSelectionLoc: Record "Report Layout Selection";
        ParameterStringLoc: Text;
        DmsUIDLoc: Text;
        RecRef77Loc: RecordRef;
        FieldLoc: Record "Field";
        LayoutLoc: Code[20];
        FileNo: Integer;
        ReportSelectionsRefLoc: RecordRef;
        ReportSelectionsFieldRefLoc: FieldRef;
        IsHandled: Boolean;
    begin
        RecRefLoc.GetTable(RecordPar);

        if not ReportSelectionsVar.FindFirst then begin
            if ReportSelectionsVar."Report ID" <> 0 then begin
                LayoutLoc := ReportSelectionsVar."Custom Report Layout Code";
                // Start kvs006.kha
                ReportSelectionsRefLoc.GetTable(ReportSelectionsVar);
                if ReportSelectionsRefLoc.FieldExist(504751) then begin    // ==> KFW Beleg
                    ReportSelectionsRefLoc.Get(ReportSelectionsVar.RecordId);
                    ReportSelectionsFieldRefLoc := ReportSelectionsRefLoc.Field(504751);  //"Master Report Layout Code"
                    if Format(ReportSelectionsFieldRefLoc.Value) <> '' then begin
                        LayoutLoc := Format(ReportSelectionsFieldRefLoc.Value);
                    end;
                end;
                //    FieldLoc.RESET;
                //    FieldLoc.SETRANGE(TableName,'Report Selections');
                //    FieldLoc.SETRANGE(FieldLoc."No.",5048751);
                //    IF FieldLoc.FINDFIRST THEN BEGIN
                //      //TODO: Feld "Master Report Layout Code" indirekt ansprechen, sonst Kompilierfehler
                //      IF ReportSelectionsVar."Master Report Layout Code" <> '' THEN BEGIN
                //        LayoutLoc := ReportSelectionsVar."Master Report Layout Code";
                //      END;
                //    END;
                // Stop kvs006.kha
                ReportLayoutSelection.SetTempLayoutSelected(LayoutLoc);

                // Event is used to create PDF for KFW document
                FilePathLoc := FileMgtLoc.ServerTempFileName('pdf');
                // Start kvs007.kha
                IsHandled := false;
                //ECMOnBeforeSaveAsPDF(FilePathLoc,ReportSelectionsVar,RecRefLoc,ActionTypePar);
                ECMOnBeforeSaveAsPDF(FilePathLoc, ReportSelectionsVar, RecRefLoc, ActionTypePar, IsHandled);
                //IF FilePathLoc = '' THEN BEGIN
                if not IsHandled then begin
                    // Stop kvs007.kha
                    VarRecRefLoc := RecRefLoc;
                    ClearLastError;
                    REPORT.SaveAsPdf(ReportSelectionsVar."Report ID", FilePathLoc, VarRecRefLoc);
                    LastErrorTextLoc := GetLastErrorText;
                    if LastErrorTextLoc <> '' then begin
                        ErrorTextVar := ERR001 + ' ' + Format(ReportSelectionsVar."Report ID") + ', ' + ERR002 + ' ' + Format(VarRecRefLoc) + ': ' + LastErrorTextLoc;
                        exit(false);
                    end;
                end;
                ReportLayoutSelection.SetTempLayoutSelected('');

                DmsUIDLoc := '';
                if FileMgtLoc.ServerFileExists(FilePathLoc) then begin
                    FileNamesArrayVar[1] := FilePathLoc;
                end;
                exit(true);
            end;
            Commit;
        end;

        if ReportSelectionsVar.FindFirst then
            FileNo := 1;
        repeat
            if ReportSelectionsVar."Report ID" <> 0 then begin
                LayoutLoc := ReportSelectionsVar."Custom Report Layout Code";
                // Start kvs006.kha
                ReportSelectionsRefLoc.GetTable(ReportSelectionsVar);
                if ReportSelectionsRefLoc.FieldExist(504751) then begin    // ==> KFW Beleg
                    ReportSelectionsRefLoc.Get(ReportSelectionsVar.RecordId);
                    ReportSelectionsFieldRefLoc := ReportSelectionsRefLoc.Field(504751);  //"Master Report Layout Code"
                    if Format(ReportSelectionsFieldRefLoc.Value) <> '' then begin
                        LayoutLoc := Format(ReportSelectionsFieldRefLoc.Value);
                    end;
                end;
                //    FieldLoc.RESET;
                //    FieldLoc.SETRANGE(TableName,'Report Selections');
                //    FieldLoc.SETRANGE(FieldLoc."No.",5048751);
                //    IF FieldLoc.FINDFIRST THEN BEGIN
                //      //TODO: Feld "Master Report Layout Code" indirekt ansprechen, sonst Kompilierfehler
                //      IF ReportSelectionsVar."Master Report Layout Code" <> '' THEN BEGIN
                //        LayoutLoc := ReportSelectionsVar."Master Report Layout Code";
                //      END;
                //    END;
                // Stop kvs006.kha
                ReportLayoutSelection.SetTempLayoutSelected(LayoutLoc);

                // Event is used to create PDF for KFW document
                FilePathLoc := FileMgtLoc.ServerTempFileName('pdf');
                // Start kvs007.kha
                IsHandled := false;
                //ECMOnBeforeSaveAsPDF(FilePathLoc,ReportSelectionsVar,RecRefLoc,ActionTypePar);
                ECMOnBeforeSaveAsPDF(FilePathLoc, ReportSelectionsVar, RecRefLoc, ActionTypePar, IsHandled);
                //IF FilePathLoc = '' THEN BEGIN
                if not IsHandled then begin
                    // Stop kvs007.kha
                    VarRecRefLoc := RecRefLoc;
                    ClearLastError;
                    REPORT.SaveAsPdf(ReportSelectionsVar."Report ID", FilePathLoc, VarRecRefLoc);
                    LastErrorTextLoc := GetLastErrorText;
                    if LastErrorTextLoc <> '' then begin
                        ErrorTextVar := ERR001 + ' ' + Format(ReportSelectionsVar."Report ID") + ', ' + ERR002 + ' ' + Format(VarRecRefLoc) + ': ' + LastErrorTextLoc;
                        exit(false);
                    end;
                end;
                ReportLayoutSelectionLoc.SetTempLayoutSelected('');

                if FileMgtLoc.ServerFileExists(FilePathLoc) then begin
                    DmsUIDLoc := '';
                    FileNamesArrayVar[FileNo] := FilePathLoc;
                    FileNo += 1;
                end;
            end;
            Commit;
        until ReportSelectionsVar.Next = 0;
        exit(true);
    end;

    local procedure ArchivePostedDocs()
    var
        EcmJob: Record "ECMBridge Job";
        EcmJobIndex: Record "ECMBridge Index";
        EcmJobLinked: Record "ECMBridge Linked Doc";
        ParamBuilder: DotNet ParameterBuilder;
        inStreamLoc: InStream;
        memoryStreamLoc: DotNet MemoryStream;
        IndexArchivingLoc: DotNet IndexArchiving;
        DmsUid: Text;
        Path: DotNet Path;
        streamSize: Integer;
        SameRecordLoc: Record "ECMBridge Job";
    begin
        EcmBridgeServer.InitECMBridge();
        EcmJob.Reset;
        // Start ECM005.kha
        //EcmJob.SETCURRENTKEY(Status);
        EcmJob.SetRange(Status, EcmJob.Status::Created);
        ECMBridgeSetup.Get();
        EcmJob.SetRange(Company, ECMBridgeSetup."Company Name");
        // Stop ECM005.kha
        if EcmJob.FindFirst then begin
            repeat
                ParamBuilder := ParamBuilder.ParameterBuilder;
                ParamBuilder.Category := EcmJob.Definition;
                ParamBuilder.AddProperty('Revision', EcmJob.IsRevision);
                if EcmJob.MultipleArchiving then
                    ParamBuilder.AddProperty('MultipleArchiving', 0)
                else
                    ParamBuilder.AddProperty('MultipleArchiving', 1);

                EcmJobIndex.Reset;
                EcmJobIndex.SetRange(JobNo, EcmJob."No.");
                if EcmJobIndex.FindFirst then begin
                    repeat
                        ParamBuilder.AddField(EcmJobIndex.DMSFieldName, EcmJobIndex.DMSFieldValue, true, true, EcmJobIndex.LineNo, EcmJobIndex.IsFilter, 'STRING');
                    until EcmJobIndex.Next = 0;
                end;
                IndexArchivingLoc := IndexArchivingLoc.IndexArchiving(EcmBridgeServer.GetClientSession);
                IndexArchivingLoc.SetFieldValues(ParamBuilder.GetParameterString);

                EcmJobLinked.Reset;
                EcmJobLinked.SetRange(JobNo, EcmJob."No.");
                if EcmJobLinked.FindFirst then begin
                    repeat
                        if EcmJobLinked.Content.HasValue then begin
                            EcmJobLinked.CalcFields(Content);
                            EcmJobLinked.Content.CreateInStream(inStreamLoc);
                            InStreamToMemoryStream(inStreamLoc, memoryStreamLoc);
                            streamSize := memoryStreamLoc.Length;
                            IndexArchivingLoc.AddFileAsStream(Path.GetFileName(EcmJobLinked.FilePath), memoryStreamLoc);
                        end;
                    until EcmJobLinked.Next = 0;
                end;

                DmsUid := IndexArchivingLoc.SaveAndGetId();
                // Start ECM004.kha
                SameRecordLoc.Reset();
                SameRecordLoc.Get(EcmJob."No.");
                if DmsUid <> '' then begin
                    //      EcmJob.DMSUID := DmsUid;
                    //      EcmJob.Description := '';
                    //      EcmJob.Status := EcmJob.Status::Completed;
                    SameRecordLoc.DMSUID := DmsUid;
                    SameRecordLoc.Description := '';
                    SameRecordLoc.Status := EcmJob.Status::Completed;
                end else begin
                    //      EcmJob.Description := IndexArchivingLoc.LastError();
                    SameRecordLoc.Description := IndexArchivingLoc.LastError();
                end;
                //    EcmJob.MODIFY;
                SameRecordLoc.Modify;
                // Stop ECM004.kha
                Commit;
                if DmsUid <> '' then begin
                    EcmJobLinked.Reset;
                    EcmJobLinked.SetRange(JobNo, EcmJob."No.");
                    if EcmJobLinked.FindFirst then begin
                        repeat
                            EcmJobLinked.CalcFields(Content);
                            Clear(EcmJobLinked.Content);
                            EcmJobLinked.Modify;
                        until EcmJobLinked.Next = 0;
                    end;
                end;
            until EcmJob.Next = 0;
        end;
    end;

    local procedure InStreamToMemoryStream(inStreamPar: InStream; var memoryStreamVar: DotNet MemoryStream)
    var
        streamLoc: DotNet Stream;
    begin
        streamLoc := inStreamPar;
        memoryStreamVar := memoryStreamVar.MemoryStream;
        streamLoc.CopyTo(memoryStreamVar);
    end;

    [Scope('Internal')]
    procedure Print(TableID: Integer; RecPosition: Text; FldMapHead: Record "Fieldmapping Header"; BatchCode: Code[10]; CRC: Integer; Hash: Text[50]; JobID: Integer; var ReturnedEntryNo: Integer) OK: Boolean
    var
        ECMBridgeLoc: Codeunit ECMBridge;
        ECMBridgeSetupLoc: Record "ECMBridge Setup";
        ReportSelectionLoc: Record "Report Selections";
        SalesHeadLoc: Record "Sales Header";
        PurchHeadLoc: Record "Purchase Header";
        SalesInvHeadLoc: Record "Sales Invoice Header";
        SalesShipHeadLoc: Record "Sales Shipment Header";
        SalesCrMemoHeadLoc: Record "Sales Cr.Memo Header";
        PurchRecptHeadLoc: Record "Purch. Rcpt. Header";
        PurchInvHeadLoc: Record "Purch. Inv. Header";
        PurchCrMemoHeadLoc: Record "Purch. Cr. Memo Hdr.";
        RetRecpHeadLoc: Record "Return Receipt Header";
        RetShptHeadLoc: Record "Return Shipment Header";
        VendorLoc: Record Vendor;
        CustLoc: Record Customer;
        SalesShipHeadRepLoc: Report "Sales - Shipment";
        UIDLoc: Text[1024];
        HexUIDLoc: Text[1024];
        PrinterNameLoc: Text[1024];
        NoSeriesValueLoc: Text[1024];
        iLoc: Integer;
        JobIdLoc: Text[250];
        PrefixLoc: Text[10];
        ECMBridgeLinkedDocLoc: Record "ECMBridge Linked Doc";
        ECMBridgeJobLoc: Record "ECMBridge Job";
    begin
        ECMBridgeSetupLoc.Get;
        //001.HAG/kh, start
        //IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
        //  PrefixLoc := '#LP0#_'
        //ELSE
        //  PrefixLoc := '#LPA#_';
        if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
            PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '0#_'
        else
            PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'A#_';
        //001.HAG/kh, end
        case ECMBridgeLoc.GetTableName(TableID) of
            SalesHeadLoc.TableName:
                begin
                    SalesHeadLoc.SetPosition(RecPosition);
                    SalesHeadLoc.Find('=');
                    SalesHeadLoc.SetRecFilter;
                    case SalesHeadLoc."Document Type" of
                        SalesHeadLoc."Document Type"::Quote:
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Quote");
                        SalesHeadLoc."Document Type"::Order:
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Order");
                        SalesHeadLoc."Document Type"::Invoice:
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Test");
                        SalesHeadLoc."Document Type"::"Credit Memo":
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Cr.Memo");
                        SalesHeadLoc."Document Type"::"Blanket Order":
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Blanket");
                        else
                            Error(Text0001);
                    end;
                    ReportSelectionLoc.SetFilter("Report ID", '<>0');
                    ReportSelectionLoc.FindSet;
                    repeat
                        if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                            JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                        else
                            JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                        ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                        if ECMBridgeJobLoc.FindFirst then begin
                            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");


                            //001.HAG/kh, start
                            //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                            //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                            //              PrefixLoc := '#LP1#_'
                            //            ELSE
                            //              PrefixLoc := '#LPB#_';
                            if ECMBridgeLinkedDocLoc.FindFirst then
                                if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                                else
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                            //001.HAG/kh, end
                        end;
                        OK := REPORT.SaveAsPdf(ReportSelectionLoc."Report ID", ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf', SalesHeadLoc);
                        OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                                  '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    until ReportSelectionLoc.Next = 0;
                end;


            PurchHeadLoc.TableName:
                begin
                    PurchHeadLoc.SetPosition(RecPosition);
                    PurchHeadLoc.Find('=');
                    PurchHeadLoc.SetRecFilter;
                    case PurchHeadLoc."Document Type" of
                        PurchHeadLoc."Document Type"::Quote:
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Quote");
                        PurchHeadLoc."Document Type"::Order:
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Order");
                        PurchHeadLoc."Document Type"::Invoice:
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Invoice");
                        PurchHeadLoc."Document Type"::"Credit Memo":
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Cr.Memo");
                        PurchHeadLoc."Document Type"::"Blanket Order":
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Blanket");
                        PurchHeadLoc."Document Type"::"Return Order":
                            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Ret.Shpt.");
                        else
                            Error(Text0001);
                    end;
                    if (PurchHeadLoc."Document Type" <> PurchHeadLoc."Document Type"::Order) then begin
                        ReportSelectionLoc.SetFilter("Report ID", '<>0');
                        ReportSelectionLoc.Find('-');
                        repeat
                            if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                            else
                                JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                            ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                            if ECMBridgeJobLoc.FindFirst then begin
                                ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                                //001.HAG/kh, start
                                //            IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                                //              IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                                //                PrefixLoc := '#LP1#_'
                                //              ELSE
                                //                PrefixLoc := '#LPB#_';
                                if ECMBridgeLinkedDocLoc.FindFirst then
                                    if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                        PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                                    else
                                        PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                                //001.HAG/kh, end
                            end;
                            OK := REPORT.SaveAsPdf(ReportSelectionLoc."Report ID", ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf', PurchHeadLoc);
                            OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                                      '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                        until ReportSelectionLoc.Next = 0;
                    end;
                end;

            SalesInvHeadLoc.TableName:
                begin
                    SalesInvHeadLoc.SetPosition(RecPosition);
                    SalesInvHeadLoc.Find('=');
                    SalesInvHeadLoc.SetRecFilter;
                    ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Invoice");
                    ReportSelectionLoc.SetFilter("Report ID", '<>0');
                    ReportSelectionLoc.Find('-');
                    repeat
                        if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                            JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                        else
                            JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                        ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                        if ECMBridgeJobLoc.FindFirst then begin
                            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                            //001.HAG/kh, start
                            //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                            //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                            //              PrefixLoc := '#LP1#_'
                            //            ELSE
                            //              PrefixLoc := '#LPB#_';
                            if ECMBridgeLinkedDocLoc.FindFirst then
                                if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                                else
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                            //001.HAG/kh, end
                        end;
                        OK := REPORT.SaveAsPdf(ReportSelectionLoc."Report ID", ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf', SalesInvHeadLoc);
                        OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                                  '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    until ReportSelectionLoc.Next = 0;
                end;

            SalesCrMemoHeadLoc.TableName:
                begin
                    SalesCrMemoHeadLoc.SetPosition(RecPosition);
                    SalesCrMemoHeadLoc.Find('=');
                    SalesCrMemoHeadLoc.SetRecFilter;
                    ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Cr.Memo");
                    ReportSelectionLoc.SetFilter("Report ID", '<>0');
                    ReportSelectionLoc.Find('-');
                    repeat
                        if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                            JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                        else
                            JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                        ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                        if ECMBridgeJobLoc.FindFirst then begin
                            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                            //001.HAG/kh, start
                            //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                            //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                            //              PrefixLoc := '#LP1#_'
                            //            ELSE
                            //              PrefixLoc := '#LPB#_';
                            if ECMBridgeLinkedDocLoc.FindFirst then
                                if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                                else
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                            //001.HAG/kh, end
                        end;
                        OK := REPORT.SaveAsPdf(ReportSelectionLoc."Report ID", ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf', SalesCrMemoHeadLoc);
                        OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                                  '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    until ReportSelectionLoc.Next = 0;
                end;

            PurchRecptHeadLoc.TableName:
                begin
                    PurchRecptHeadLoc.SetPosition(RecPosition);
                    PurchRecptHeadLoc.Find('=');
                    PurchRecptHeadLoc.SetRecFilter;
                    ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Receipt");
                    ReportSelectionLoc.SetFilter("Report ID", '<>0');
                    ReportSelectionLoc.Find('-');
                    repeat
                        if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                            JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                        else
                            JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                        ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                        if ECMBridgeJobLoc.FindFirst then begin
                            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                            //001.HAG/kh, start
                            //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                            //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                            //              PrefixLoc := '#LP1#_'
                            //            ELSE
                            //              PrefixLoc := '#LPB#_';
                            if ECMBridgeLinkedDocLoc.FindFirst then
                                if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                                else
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                            //001.HAG/kh, end
                        end;
                        OK := REPORT.SaveAsPdf(ReportSelectionLoc."Report ID", ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf', PurchRecptHeadLoc);
                        OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                                  '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    until ReportSelectionLoc.Next = 0;
                end;

            PurchInvHeadLoc.TableName:
                begin
                    PurchInvHeadLoc.SetPosition(RecPosition);
                    PurchInvHeadLoc.Find('=');
                    PurchInvHeadLoc.SetRecFilter;
                    ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Invoice");
                    ReportSelectionLoc.SetFilter("Report ID", '<>0');
                    ReportSelectionLoc.Find('-');
                    repeat
                        if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                            JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                        else
                            JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                        ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                        if ECMBridgeJobLoc.FindFirst then begin
                            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                            //001.HAG/kh, start
                            //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                            //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                            //              PrefixLoc := '#LP1#_'
                            //            ELSE
                            //              PrefixLoc := '#LPB#_';
                            if ECMBridgeLinkedDocLoc.FindFirst then
                                if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                                else
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                            //001.HAG/kh, end
                        end;
                        OK := REPORT.SaveAsPdf(ReportSelectionLoc."Report ID", ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf', PurchInvHeadLoc);
                        OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                                  '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    until ReportSelectionLoc.Next = 0;
                end;

            PurchCrMemoHeadLoc.TableName:
                begin
                    PurchCrMemoHeadLoc.SetPosition(RecPosition);
                    PurchCrMemoHeadLoc.Find('=');
                    PurchCrMemoHeadLoc.SetRecFilter;
                    ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Cr.Memo");
                    ReportSelectionLoc.SetFilter("Report ID", '<>0');
                    ReportSelectionLoc.Find('-');
                    repeat
                        if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                            JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                        else
                            JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                        ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                        if ECMBridgeJobLoc.FindFirst then begin
                            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                            //001.HAG/kh, start
                            //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                            //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                            //              PrefixLoc := '#LP1#_'
                            //            ELSE
                            //              PrefixLoc := '#LPB#_';
                            if ECMBridgeLinkedDocLoc.FindFirst then
                                if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                                else
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                            //001.HAG/kh, end
                        end;
                        OK := REPORT.SaveAsPdf(ReportSelectionLoc."Report ID", ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf', PurchCrMemoHeadLoc);
                        OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                                  '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    until ReportSelectionLoc.Next = 0;
                end;

            RetRecpHeadLoc.TableName:
                begin
                    RetRecpHeadLoc.SetPosition(RecPosition);
                    RetRecpHeadLoc.Find('=');
                    RetRecpHeadLoc.SetRecFilter;
                    ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Ret.Rcpt.");
                    ReportSelectionLoc.SetFilter("Report ID", '<>0');
                    ReportSelectionLoc.Find('-');
                    repeat
                        if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                            JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                        else
                            JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                        ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                        if ECMBridgeJobLoc.FindFirst then begin
                            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                            //001.HAG/kh, start
                            //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                            //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                            //              PrefixLoc := '#LP1#_'
                            //            ELSE
                            //              PrefixLoc := '#LPB#_';
                            if ECMBridgeLinkedDocLoc.FindFirst then
                                if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                                else
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                            //001.HAG/kh, end
                        end;
                        OK := REPORT.SaveAsPdf(ReportSelectionLoc."Report ID", ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf', RetRecpHeadLoc);
                        OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                                  '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    until ReportSelectionLoc.Next = 0;
                end;

            RetShptHeadLoc.TableName:
                begin
                    RetShptHeadLoc.SetPosition(RecPosition);
                    RetShptHeadLoc.Find('=');
                    RetShptHeadLoc.SetRecFilter;
                    ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Ret.Shpt.");
                    ReportSelectionLoc.SetFilter("Report ID", '<>0');
                    ReportSelectionLoc.Find('-');
                    repeat
                        if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                            JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                        else
                            JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                        ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                        if ECMBridgeJobLoc.FindFirst then begin
                            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                            //001.HAG/kh, start
                            //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                            //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                            //              PrefixLoc := '#LP1#_'
                            //            ELSE
                            //              PrefixLoc := '#LPB#_';
                            if ECMBridgeLinkedDocLoc.FindFirst then
                                if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                                else
                                    PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                            //001.HAG/kh, end
                        end;
                        OK := REPORT.SaveAsPdf(ReportSelectionLoc."Report ID", ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf', RetShptHeadLoc);
                        OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                                  '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    until ReportSelectionLoc.Next = 0;
                end;

            VendorLoc.TableName:
                begin
                    VendorLoc.SetPosition(RecPosition);
                    VendorLoc.Find('=');
                    VendorLoc.SetRecFilter;
                    Clear(VendTrialBal);
                    VendTrialBal.UseRequestPage(false);
                    if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                        JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                    else
                        JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                    ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                    if ECMBridgeJobLoc.FindFirst then begin
                        ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                        //001.HAG/kh, start
                        //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                        //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                        //              PrefixLoc := '#LP1#_'
                        //            ELSE
                        //              PrefixLoc := '#LPB#_';
                        if ECMBridgeLinkedDocLoc.FindFirst then
                            if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                            else
                                PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                        //001.HAG/kh, end
                    end;
                    OK := VendTrialBal.SaveAsPdf(ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf');
                    OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                              '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                end;

            CustLoc.TableName:
                begin
                    CustLoc.SetPosition(RecPosition);
                    CustLoc.Find('=');
                    CustLoc.SetRecFilter;
                    Commit;
                    Clear(CustTrialBal);
                    CustTrialBal.UseRequestPage(false);
                    if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                        JobIdLoc := ECMBridgeLoc.SetIndexFieldsDirectAccess(TableID, RecPosition, FldMapHead."Entry No.")
                    else
                        JobIdLoc := CopyStr(ECMBridgeLoc.SetIndexFields(ECMBridgeLoc.GetTableName(TableID), RecPosition, false, false, 0, ''), 10);
                    ECMBridgeJobLoc.SetRange(DocumentID, JobIdLoc);
                    if ECMBridgeJobLoc.FindFirst then begin
                        ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
                        //001.HAG/kh, start
                        //          IF ECMBridgeLinkedDocLoc.FINDFIRST THEN
                        //            IF FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION THEN
                        //              PrefixLoc := '#LP1#_'
                        //            ELSE
                        //              PrefixLoc := '#LPB#_';
                        if ECMBridgeLinkedDocLoc.FindFirst then
                            if FldMapHead."Schema Type" = FldMapHead."Schema Type"::SAPERION then
                                PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + '1#_'
                            else
                                PrefixLoc := '#' + ECMBridgeSetupLoc.DatabaseCode + 'B#_';
                        //001.HAG/kh, end
                    end;
                    OK := CustTrialBal.SaveAsPdf(ECMBridgeSetupLoc.PDFPath + '\' + PrefixLoc + JobIdLoc + '.pdf');
                    OK := OK and ECMBridgeLoc.WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, '', OK, CRC,
                                              '', Hash, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                end;

            else
                Error(Text0002);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 77, 'ECMOnAfterPrintMailSendReportSelection', '', true, false)]
    local procedure ECMOnAfterPrintMailSendReportSub(ReportSelectionPar: Record "Report Selections" temporary; SourceDocPar: Variant; ActionTypePar: Option Print,Mail,SendToDisk,SendToZip; WithGuiPar: Boolean)
    begin
        ArchiveOrQueueDoc(ReportSelectionPar, SourceDocPar, ActionTypePar);
    end;

    [IntegrationEvent(false, false)]
    local procedure ECMOnBeforeSaveAsPDF(var FilePathVar: Text; var ReportSelectionsVar: Record "Report Selections"; RecordPar: Variant; ActionTypePar: Option Print,Mail,SendToDisk,SendToZip; var IsHandled: Boolean)
    begin
        // You can use this Event to make own PDF File
        // The Standard Microsoft function SaveAsPDF will be not executed

        // Variables:
        // FilePathVAR = Path of PDF File which will be created.
        // ReportSelectionsVAR = Record of Report Selection which has Report ID
        // RecordRefPdf = Record Reference of Source Document
        // ActionTypePAR = From which Action will the Event called by Table 77
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterPostSalesDoc', '', false, false)]
    local procedure ECMOnAfterSalesPostSub(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
    var
        SalesShipHeaderLoc: Record "Sales Shipment Header";
        SalesInvHeaderLoc: Record "Sales Invoice Header";
        SalesCrMemoHeaderLoc: Record "Sales Cr.Memo Header";
        RetRcptHeaderLoc: Record "Return Receipt Header";
        ReportSelectionLoc: Record "Report Selections";
    begin
        if SalesShipHeaderLoc.Get(SalesShptHdrNo) then begin
            SalesShipHeaderLoc.SetRange("No.", SalesShptHdrNo);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Shipment");
            ArchiveOrQueueDoc(ReportSelectionLoc, SalesShipHeaderLoc, 4);
        end;

        if SalesInvHeaderLoc.Get(SalesInvHdrNo) then begin
            SalesInvHeaderLoc.SetRange("No.", SalesInvHdrNo);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Invoice");
            ArchiveOrQueueDoc(ReportSelectionLoc, SalesInvHeaderLoc, 4);
        end;

        if SalesCrMemoHeaderLoc.Get(SalesCrMemoHdrNo) then begin
            SalesCrMemoHeaderLoc.SetRange("No.", SalesCrMemoHdrNo);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Cr.Memo");
            ArchiveOrQueueDoc(ReportSelectionLoc, SalesCrMemoHeaderLoc, 4);
        end;

        if RetRcptHeaderLoc.Get(RetRcpHdrNo) then begin
            RetRcptHeaderLoc.SetRange("No.", RetRcpHdrNo);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"S.Ret.Rcpt.");
            ArchiveOrQueueDoc(ReportSelectionLoc, RetRcptHeaderLoc, 4);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 90, 'OnAfterPostPurchaseDoc', '', true, false)]
    local procedure ECMOnAfterPurchPostSub(var PurchaseHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PurchRcpHdrNo: Code[20]; RetShptHdrNo: Code[20]; PurchInvHdrNo: Code[20]; PurchCrMemoHdrNo: Code[20])
    var
        PurchInvHeaderLoc: Record "Purch. Inv. Header";
        PurchCrMemoHdrLoc: Record "Purch. Cr. Memo Hdr.";
        PurchRcptHeaderLoc: Record "Purch. Rcpt. Header";
        ReturnShipHeaderLoc: Record "Return Shipment Header";
        ReportSelectionLoc: Record "Report Selections";
    begin
        if PurchRcptHeaderLoc.Get(PurchRcpHdrNo) then begin
            PurchRcptHeaderLoc.SetRange("No.", PurchRcpHdrNo);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Receipt");
            ArchiveOrQueueDoc(ReportSelectionLoc, PurchRcptHeaderLoc, 4);
        end;

        if PurchInvHeaderLoc.Get(PurchInvHdrNo) then begin
            PurchInvHeaderLoc.SetRange("No.", PurchInvHdrNo);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Invoice");
            ArchiveOrQueueDoc(ReportSelectionLoc, PurchInvHeaderLoc, 4);
        end;

        if PurchCrMemoHdrLoc.Get(PurchCrMemoHdrNo) then begin
            PurchCrMemoHdrLoc.SetRange("No.", PurchCrMemoHdrNo);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Cr.Memo");
            ArchiveOrQueueDoc(ReportSelectionLoc, PurchCrMemoHdrLoc, 4);
        end;

        if ReturnShipHeaderLoc.Get(RetShptHdrNo) then begin
            ReturnShipHeaderLoc.SetRange("No.", RetShptHdrNo);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"P.Ret.Shpt.");
            ArchiveOrQueueDoc(ReportSelectionLoc, ReturnShipHeaderLoc, 4);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 5988, 'ECMOnAfterPostServiceDocument', '', true, false)]
    local procedure ECMOnAfterServicePostSub(ServiceHeaderPar: Record "Service Header"; InvoiceNoPar: Code[20]; CreditMemoNoPar: Code[20]; ShipmenNoPar: Code[20])
    var
        ReportSelectionLoc: Record "Report Selections";
        ServInvHeaderLoc: Record "Service Invoice Header";
        ServCrMeHeaderLoc: Record "Service Cr.Memo Header";
        ServShipHeaderLoc: Record "Service Shipment Header";
    begin
        if ServShipHeaderLoc.Get(ShipmenNoPar) then begin
            ServShipHeaderLoc.SetRange("No.", ShipmenNoPar);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"SM.Shipment");
            ArchiveOrQueueDoc(ReportSelectionLoc, ServShipHeaderLoc, 4);
        end;

        if ServInvHeaderLoc.Get(InvoiceNoPar) then begin
            ServInvHeaderLoc.SetRange("No.", InvoiceNoPar);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"SM.Invoice");
            ArchiveOrQueueDoc(ReportSelectionLoc, ServInvHeaderLoc, 4);
        end;

        if ServCrMeHeaderLoc.Get(CreditMemoNoPar) then begin
            ServCrMeHeaderLoc.SetRange("No.", CreditMemoNoPar);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::"SM.Credit Memo");
            ArchiveOrQueueDoc(ReportSelectionLoc, ServCrMeHeaderLoc, 4);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 393, 'OnAfterIssueReminder', '', true, false)]
    local procedure ECMOnAfterIssueReminderSub(var ReminderHeader: Record "Reminder Header"; IssuedReminderNo: Code[20])
    var
        IssuedReminderloc: Record "Issued Reminder Header";
        ReportSelectionLoc: Record "Report Selections";
    begin
        if IssuedReminderloc.Get(IssuedReminderNo) then begin
            IssuedReminderloc.SetRange("No.", IssuedReminderNo);
            ReportSelectionLoc.SetRange(Usage, ReportSelectionLoc.Usage::Reminder);
            ArchiveOrQueueDoc(ReportSelectionLoc, IssuedReminderloc, 4);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 229, 'ECMOnAfterPrintReport', '', true, true)]
    local procedure ECMOnAfterPrintReportSub(CustomSelectionPar: Record "Custom Report Selection" temporary; SourceDocPar: Variant)
    var
        TempReportSelectLoc: Record "Report Selections" temporary;
        SourceDocRecRefLoc: RecordRef;
    begin
        TempReportSelectLoc.Init;
        TempReportSelectLoc.Usage := CustomSelectionPar.Usage;
        TempReportSelectLoc."Report ID" := CustomSelectionPar."Report ID";
        TempReportSelectLoc."Custom Report Layout Code" := CustomSelectionPar."Custom Report Layout Code";
        TempReportSelectLoc.Insert;
        SourceDocRecRefLoc.GetTable(SourceDocPar);
        SourceDocRecRefLoc.SetRecFilter;
        ArchiveOrQueueDoc(TempReportSelectLoc, SourceDocRecRefLoc, 0);
    end;
}

