codeunit 59999 "HISDC Register Step1"
{
    /* TODO ECM : Reintegration with new ECM AND DMS App

    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     66           Archiving Document Capture Document in Saperion
    //                         129          Change TIFF to PDF
    //                         66           Set category
    //                         246          Use PurchaseHeader for PerformFieldMapping instead of Document.
    //                                       setting documenttype is not necessary because it is an ECMBridge-standard-feature
    //     2022-05-23  PSC     HOER46-5     Code changed
    // 001 2023-02-16  KHA     HOER46-61    add archiving invoice as Leistungsnachweis
    // 

    TableNo = "CDC Document";

    trigger OnRun()
    var
        CDCDocumentLoc: Record "CDC Document";
    begin
        CDCDocumentLoc.Copy(Rec);
        ArchiveDocument(CDCDocumentLoc);
        Rec := CDCDocumentLoc;
    end;

    var
        DocCantBeArchivedErr: Label 'The Document %1 cannot be archived.\';
        ArchiveNotActiveErr: Label 'The archiving is not active.';
        ECMBridgeNotInitializableErr: Label 'The ECM-Bridge could not be initialized.';
        NoMappingRetrievedErr: Label 'No Field Mapping could be retrieved.';
        NoConnectionCouldBeEstablishedErr: Label 'No Connection to the ECM-Bridge could be established.';
        ECMBridgeSetup: Record "ECMBridge Setup";
        AdvancePlanningEntryPosition: Text[1024];

  internal procedure ArchiveDocument(var DocumentVar: Record "CDC Document")
    var
        PurchHeaderLoc: Record "Purchase Header";
        FieldmappingHeaderLoc: Record "Fieldmapping Header";
        PurchInvHeaderLoc: Record "Purch. Inv. Header";
        PurchCrMemoHeaderLoc: Record "Purch. Cr. Memo Hdr.";
        CDCDocumentCategoryLoc: Record "CDC Document Category";
        EcmBridgeLoc: Codeunit HISECMBridge;
        ReturnParamLoc: Text;
        [RunOnClient]
        ArchiveLoc: DotNet IndexArchivingSilent;
        C_NoPurchDocFoundErrLoc: Label 'Neither a posted nor an unposted Purchase Document with the No. %2 could be found for the DC-Document %1.';
        EMailFileNameLoc: Text;
    begin
        PurchHeaderLoc.SetRange("No.", DocumentVar."Created Doc. No.");
        if DocumentVar."Created Doc. Table No." <> DATABASE::"Purchase Header" then
            exit;

        PurchHeaderLoc.SetRange("Document Type", DocumentVar."Created Doc. Subtype");

        if not PurchHeaderLoc.FindFirst then begin
            if DocumentVar."Created Doc. Subtype" = PurchHeaderLoc."Document Type"::Invoice then begin
                PurchInvHeaderLoc.SetRange("Pre-Assigned No.", DocumentVar."Created Doc. No.");
                if not PurchInvHeaderLoc.FindFirst then
                    Error(C_NoPurchDocFoundErrLoc, DocumentVar."No.", DocumentVar."Created Doc. No.");
            end else begin
                PurchCrMemoHeaderLoc.SetRange("Pre-Assigned No.", DocumentVar."Created Doc. No.");
                if not PurchCrMemoHeaderLoc.FindFirst then
                    Error(C_NoPurchDocFoundErrLoc, DocumentVar."No.", DocumentVar."Created Doc. No.");
            end;
        end;

        //Archive Document
        if not EcmBridgeLoc.ArchivingActive then begin
            Error(DocCantBeArchivedErr + ArchiveNotActiveErr, DocumentVar."No.");
        end;
        if EcmBridgeLoc.InitECMBridge = '' then begin
            Error(DocCantBeArchivedErr + ECMBridgeNotInitializableErr, DocumentVar."No.");
        end;

        case true of
            PurchInvHeaderLoc."No." <> '':
                begin
                    ReturnParamLoc := EcmBridgeLoc.PerformDefaultMapping(0, PurchInvHeaderLoc.TableName, PurchInvHeaderLoc.GetPosition(false));
                end;
            PurchCrMemoHeaderLoc."No." <> '':
                begin
                    ReturnParamLoc := EcmBridgeLoc.PerformDefaultMapping(0, PurchCrMemoHeaderLoc.TableName, PurchCrMemoHeaderLoc.GetPosition(false));
                end;
            else begin
                    CDCDocumentCategoryLoc.Get(DocumentVar."Document Category Code");
                    if CDCDocumentCategoryLoc."Fieldmapping for ECM" <> 0 then begin
                        ReturnParamLoc := EcmBridgeLoc.PerformMapping(0, PurchHeaderLoc.TableName, PurchHeaderLoc.GetPosition(false), CDCDocumentCategoryLoc."Fieldmapping for ECM");
                    end else
                        ReturnParamLoc := EcmBridgeLoc.PerformDefaultMapping(0, PurchHeaderLoc.TableName, PurchHeaderLoc.GetPosition(false));
                end;
        end;

        if ReturnParamLoc = '' then
            Error(DocCantBeArchivedErr + NoMappingRetrievedErr, DocumentVar."No.");

        ArchiveLoc := ArchiveLoc.IndexArchivingSilent(EcmBridgeLoc.GetClientSession);
        if not ArchiveLoc.IsConnected then begin
            Error(DocCantBeArchivedErr + NoConnectionCouldBeEstablishedErr, DocumentVar."No.");
        end;

        ArchiveLoc.SetFieldValues(ReturnParamLoc);
        ArchiveLoc.AddFile(DocumentVar.GetPdfFileName);

        // Archive E-Mail to same DMS-File as the related pdf
        if DocumentVar.HasEmailFile then begin
            EMailFileNameLoc := DocumentVar.GetEMailFileName;
            if EMailFileNameLoc <> '' then begin
                ArchiveLoc.AddFile(EMailFileNameLoc);
            end;
        end;
        ArchiveLoc.Save;

        // start KVS001.kha
        if MustCreateDuplicate(PurchHeaderLoc) then begin
            CreateDuplicate(PurchHeaderLoc, DocumentVar.GetPdfFileName, EMailFileNameLoc);
        end;
        // stop KVS001.kha
    end;

    local procedure MustCreateDuplicate(PurchaseHeaderLoc: Record "Purchase Header"): Boolean
    var
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        DocNoLoc: Code[20];
        PurchaseLineLoc: Record "Purchase Line";
        AdvancePlanningEntryLoc: Record "KVSADVAdvance Planning Entry";
    begin
        ECMBridgeSetup.Get;
        if ECMBridgeSetup.FieldMapAdvPlanInvoice = 0 then
            exit(false);
        DocNoLoc := PurchaseHeaderLoc."No.";
        PurchaseLineLoc.SetRange("Document No.", DocNoLoc);
        if PurchaseLineLoc.FindSet(false) then
            repeat
            begin
                if (PurchaseLineLoc."Job No." <> '') and (PurchaseLineLoc."Work Package Code" <> '') then begin
                    AdvancePlanningEntryLoc.SetRange("Source No.", PurchaseLineLoc."Job No.");
                    AdvancePlanningEntryLoc.SetRange("Work Package Code", PurchaseLineLoc."Work Package Code");
                    if AdvancePlanningEntryLoc.FindFirst() then begin
                        AdvancePlanningEntryPosition := AdvancePlanningEntryLoc.GetPosition();
                        exit(true);
                    end;
                end;
            end;
            until PurchaseLineLoc.Next = 0;

        exit(false);
    end;

    local procedure CreateDuplicate(PurchaseHeaderLoc: Record "Purchase Header"; PdfFileName: Text[256]; EmailFileName: Text[256])
    var
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        DocNoLoc: Code[20];
        PurchaseLineLoc: Record "Purch. Inv. Line";
        AdvancePlanningEntryLoc: Record "KVSADVAdvance Planning Entry";
        FieldMapNoLoc: Integer;
        ParametersLoc: Text;
        SessionManagementLoc: Codeunit "ECMBridge Session Management";
        [RunOnClient]
        IndexArchivingLoc: DotNet IndexArchiving;
        FileNameLoc: DotNet String;
        DmsIdLoc: Text;
        ECMBridgeLoc: Codeunit HISECMBridge;
        SessionLoc: Text;
    begin
        //Arbeitspaketcodes ermitteln und global hinterlegen für FM Function
        SessionManagementLoc.ClearWorkNo();
        DocNoLoc := PurchaseHeaderLoc."No.";
        PurchaseLineLoc.SetRange("Document No.", DocNoLoc);
        if PurchaseLineLoc.FindSet(false) then begin
            repeat
                if (PurchaseLineLoc."Job No." <> '') and (PurchaseLineLoc."Work Package Code" <> '') then begin
                    AdvancePlanningEntryLoc.SetRange("Source No.", PurchaseLineLoc."Job No.");
                    AdvancePlanningEntryLoc.SetRange("Work Package Code", PurchaseLineLoc."Work Package Code");
                    if AdvancePlanningEntryLoc.FindSet() then
                        repeat
                        begin
                            SessionManagementLoc.AddWorkNo(Format(AdvancePlanningEntryLoc."Entry No."));
                        end;
                        until AdvancePlanningEntryLoc.Next = 0;
                end;
            until PurchaseLineLoc.Next = 0;
        end;

        //Kopie erstellen und ablegen
        SessionLoc := ECMBridgeLoc.InitECMBridge();
        ECMBridgeSetup.Get;
        FieldMapNoLoc := ECMBridgeSetup.FieldMapAdvPlanInvoice;
        ParametersLoc := ECMBridgeLoc.PerformMapping(1, 'Advance Planning Entry', AdvancePlanningEntryPosition, FieldMapNoLoc);
        IndexArchivingLoc := IndexArchivingLoc.IndexArchiving(SessionLoc);
        IndexArchivingLoc.SetFieldValues(ParametersLoc);
        IndexArchivingLoc.AddFile(PdfFileName);
        if EmailFileName <> '' then
            IndexArchivingLoc.AddFile(EmailFileName);
        DmsIdLoc := IndexArchivingLoc.SaveAndGetId;

    end;
    */
}

