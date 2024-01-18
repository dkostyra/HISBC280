page 5408931 HISArchivingByFileplan
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ArchivingByFileplan
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page for ArchivingByFileplan
    // 001       2015-05-28  HAG/kh              OnClosePage: cleanup AddIn
    // 002       2015-10-01  HAG/mf              Reorganized PageActions
    // 003       2016-02-08  HAG/mf              Add Button "AddFile"
    // 004       2016-10-13  HAG/kh              Implement Client Session
    // 005       2017-03-14  KVS/kh              Set Disassemble EMail switch
    // 006       2017-04-11  KVS/kh              Add Scan Features
    // 
    // ---------------------------------------------------------------
    // KUMAVISION Hörmann
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2022-11-04  mfe     HOER46-38    Get fieldmapping FieldMapAdvPlanContract from ECMBridgeSetup, if table is "Advance Planning Entry"
    // 002 2023-02-08  HHX60   HOER46-61    create document duplicate
    // 003 2023-03-21  HHX24   HOER46-61    delete temporary file after file is archived
    // 004 2023-05-10  HHX24   HOER46-61_03 create document duplicate in table 38 (unposted invoice) too

    Caption = 'Store DMS Fileplan';
    PageType = NavigatePage;
    PromotedActionCategories = 'New,Process,Job,DMS';
    ShowFilter = false;
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            usercontrol(NavBridgeAddin; "EcmBridge4Nav.AddIn.Indexing")
            {

                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                    //004.HAG/kh start
                    CurrPage.NavBridgeAddin.ClientSession := SessionManager.CreateSession();
                    //004.HAG/kh end
                    ArchiveActionFileplan;
                end;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Archive)
            {
                Caption = 'Archive';
                Image = Archive;
                InFooterBar = true;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = false;

                trigger OnAction()
                var
                    RecRefLoc: RecordRef;
                    FieldRefLoc: FieldRef;
                begin
                    // Start kvs002.kha
                    //IF CurrPage.NavBridgeAddin.Save THEN
                    //  CurrPage.CLOSE;
                    if CurrPage.NavBridgeAddin.Save then begin
                        if MustCreateDuplicate() then begin
                            CreateDuplicate();
                        end;
                        CurrPage.Close;
                    end;
                    // Stop kvs002.kha
                end;
            }
            action("Add File")
            {
                Caption = 'Add File';
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    FileDialogLoc: Codeunit "File Management";
                begin
                    // 001-HAG/mf start
                    CurrPage.NavBridgeAddin.AddFiles(FileDialogLoc.OpenFileDialog('Bitte Datei auswählen', '', 'Alle Dateien|*.*'));
                    // 001-HAG/mf end
                end;
            }
            action(GetIndex)
            {
                Caption = 'GetIndex';
                Image = Apply;
                InFooterBar = true;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = false;
                Visible = false;

                trigger OnAction()
                var
                    [RunOnClient]
                    "fields": DotNet Array;
                    i: Integer;
                    value: Text;
                    [RunOnClient]
                    files: DotNet Array;
                    [RunOnClient]
                    "field": DotNet Field;
                begin
                    //empfohlen: Mehrfachwerte werden in der Liste in mehreren Zeilen übergeben
                    fields := CurrPage.NavBridgeAddin.GetIndexFields(true);
                    for i := 0 to fields.Length - 1 do begin
                        field := fields.GetValue(i);
                        Message(Format(i) + ' - ' + Format(field.Name) + ' - ' + Format(field.Value));
                    end;

                    //alternativ: Mehrfachwerte werden in einer Zeile mit ; getrennt übergeben
                    /*
                    fields := CurrPage.NavBridgeAddin.GetIndexFieldNames(FALSE);
                    FOR i := 0 TO fields.Length-1 DO BEGIN
                      value := CurrPage.NavBridgeAddin.GetIndexValue(fields.GetValue(i));
                      MESSAGE(FORMAT(i) + ' - ' + FORMAT(fields.GetValue(i)) + ' - ' + value);
                    END;
                    */

                    //Dateinamen (vollständiger Pfad) abrufen
                    files := CurrPage.NavBridgeAddin.GetFiles();
                    for i := 0 to files.Length - 1 do begin
                        Message(Format(i) + ' - ' + Format(files.GetValue(i)));
                    end;

                end;
            }
            group("&Scan functions")
            {
                Caption = '&Scan functions';
                Visible = IsScanActive;
                action("Scan document")
                {
                    Caption = 'Scan document';
                    Image = UserInterface;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = IsScanActive;

                    trigger OnAction()
                    begin
                        //006,KVS/KH start
                        EcmBridgeSetup.Get;
                        CurrPage.NavBridgeAddin.ScanFile(false, EcmBridgeSetup.ScanType, EcmBridgeSetup.ScanResolution, EcmBridgeSetup.ScanEnterFilename)
                        //006,KVS/KH end
                    end;
                }
                action("Scan with Dialog")
                {
                    Caption = 'Scan with Dialog';
                    Image = UserInterface;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = IsScanActive;

                    trigger OnAction()
                    begin
                        //006,KVS/KH start
                        EcmBridgeSetup.Get;
                        CurrPage.NavBridgeAddin.ScanFile(true, EcmBridgeSetup.ScanType, EcmBridgeSetup.ScanResolution, EcmBridgeSetup.ScanEnterFilename)
                        //006,KVS/KH end
                    end;
                }
                action("Select scan device")
                {
                    Caption = 'Select scan device';
                    Image = List;

                    trigger OnAction()
                    begin
                        //006,KVS/KH start
                        CurrPage.NavBridgeAddin.SelectScanDevice;
                        //006,KVS/KH end
                    end;
                }
                action("Scan setup")
                {
                    Caption = 'Scan setup';
                    Image = Setup;

                    trigger OnAction()
                    begin
                        //006,KVS/KH start
                        EcmBridgeSetup.Get;
                        CurrPage.NavBridgeAddin.SetScanOptions(EcmBridgeSetup.ScanType, EcmBridgeSetup.ScanResolution, EcmBridgeSetup.ScanEnterFilename);
                        //006,KVS/KH end
                    end;
                }
                action("Edit scan profile")
                {
                    Caption = 'Edit scan profile';
                    Image = Setup;

                    trigger OnAction()
                    begin
                        //006,KVS/KH start
                        CurrPage.NavBridgeAddin.SetScanProfile;
                        //006,KVS/KH end
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if isFirst then begin
            ArchiveActionFileplan;
            CurrPage.NavBridgeAddin.ShowPreview := true;
            isFirst := false;
        end;
    end;

    trigger OnClosePage()
    begin
        //001.HAG/kh start
        if EcmBridgeAddinInitialized then
            CurrPage.NavBridgeAddin.CleanUp;
        //001.HAG/kh end
    end;

    trigger OnInit()
    begin
        isFirst := true;
        //006.KV/kh start
        EcmBridgeSetup.Get;
        IsScanActive := EcmBridgeSetup.ScanActive;
        //006.KV/kh end
    end;

    trigger OnOpenPage()
    begin
        //006.KV/kh start
        //EcmBridgeSetup.GET;
        //006.KV/kh end
        ECMBridge.SendCompany;
    end;

    var
        TableID: Integer;
        RecPosition: Text[1024];
        BridgeAddin: Boolean;
        BigData: Variant;
        CheckArchive: Boolean;
        isFirst: Boolean;
        Categories: Text[1024];
        ReturnValue: Text;
        ECMBridge: Codeunit ECMBridge;
        FieldMapNo: Integer;
        EcmBridgeAddinInitialized: Boolean;
        SessionManager: Codeunit "ECMBridge Session Management";
        EcmBridgeSetup: Record "ECMBridge Setup";
        IsScanActive: Boolean;
        AdvancePlanningEntryPosition: Text[1024];

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; DataPar: Text; CategoryPar: Text[1024]; FieldMapNoPar: Integer)
    begin
        TableID := ECMBridge.GetTableID(TableNamePar);
        RecPosition := RecPositionPar;
        BigData := DataPar;
        Categories := CategoryPar;
        FieldMapNo := FieldMapNoPar;
    end;

    [Scope('Internal')]
    procedure ArchiveActionFileplan()
    var
        RecRefLoc: RecordRef;
    begin
        RecRefLoc.Open(TableID);
        RecRefLoc.SetPosition(RecPosition);
        // Start KVS001.mfe
        if TableID = 67420 then begin
            if Categories = 'PSA/Verkauf/Vertrag' then begin
                FieldMapNo := EcmBridgeSetup.FieldMapAdvPlanContract;
            end;
        end;
        // Stop KVS001.mfe
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            if FieldMapNo = 0 then
                ReturnValue := ECMBridge.PerformDefaultMappingAktenplan(0, RecRefLoc.Name, RecRefLoc.GetPosition(false), Categories)
            else
                ReturnValue := ECMBridge.PerformMappingAktenplan(0, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNo, Categories);
            if EcmBridgeAddinInitialized then begin
                //005.KV/kh start
                CurrPage.NavBridgeAddin.DisassembleEMail := EcmBridgeSetup.DisassembleEMail;
                //005.KV/kh end
                CurrPage.NavBridgeAddin.SetFieldValues(ReturnValue);
                CurrPage.NavBridgeAddin.AddFiles(BigData);
            end;
        end;
    end;

    local procedure ___KVS___()
    begin
    end;

    local procedure MustCreateDuplicate(): Boolean
    var
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        DocNoLoc: Code[20];
        PurchInvLineLoc: Record "Purch. Inv. Line";
        AdvancePlanningEntryLoc: Record "Advance Planning Entry";
        PurchaseLineLoc: Record "Purchase Line";
        DocTypeLoc: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
    begin
        // Start KVS004.hhx24
        // IF TableID <> 122 THEN
        //  EXIT(FALSE);
        if (TableID <> 122) and (TableID <> 38) then
            exit(false);
        // Stop KVS004.hhx24
        if CurrPage.NavBridgeAddin.GetCategory() <> 'PSA/Einkauf/Einkaufsrechnungen' then
            exit(false);
        EcmBridgeSetup.Get;
        if EcmBridgeSetup.FieldMapAdvPlanInvoice = 0 then
            exit(false);
        RecRefLoc.Open(TableID);
        RecRefLoc.SetPosition(RecPosition);
        // Start KVS004.hhx24
        if TableID = 122 then begin
            // Stop KVS004.hhx24
            FieldRefLoc := RecRefLoc.Field(3);
            DocNoLoc := FieldRefLoc.Value;
            PurchInvLineLoc.SetRange("Document No.", DocNoLoc);
            if PurchInvLineLoc.FindSet(false) then
                repeat
                begin
                    if (PurchInvLineLoc."Job No." <> '') and (PurchInvLineLoc."Work Package Code" <> '') then begin
                        AdvancePlanningEntryLoc.SetRange("Source No.", PurchInvLineLoc."Job No.");
                        AdvancePlanningEntryLoc.SetRange("Work Package Code", PurchInvLineLoc."Work Package Code");
                        if AdvancePlanningEntryLoc.FindFirst() then begin
                            AdvancePlanningEntryPosition := AdvancePlanningEntryLoc.GetPosition();
                            exit(true);
                        end;
                    end;
                end;
                until PurchInvLineLoc.Next = 0;
            // Start KVS004.hhx24
        end;
        if TableID = 38 then begin
            FieldRefLoc := RecRefLoc.Field(1);
            DocTypeLoc := FieldRefLoc.Value;
            if DocTypeLoc <> DocTypeLoc::Invoice then
                exit(false);
            FieldRefLoc := RecRefLoc.Field(3);
            DocNoLoc := FieldRefLoc.Value;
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
        end;
        // Stop KVS004.hhx24
        exit(false);
    end;

    local procedure CreateDuplicate()
    var
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        DocNoLoc: Code[20];
        PurchInvLineLoc: Record "Purch. Inv. Line";
        AdvancePlanningEntryLoc: Record "Advance Planning Entry";
        FieldMapNoLoc: Integer;
        ParametersLoc: Text;
        SessionManagementLoc: Codeunit "ECMBridge Session Management";
        [RunOnClient]
        IndexArchivingLoc: DotNet IndexArchiving;
        [RunOnClient]
        FileNamesLoc: DotNet String;
        [RunOnClient]
        FileNamesArrayLoc: DotNet Array;
        [RunOnClient]
        SeparatorLoc: DotNet String;
        FileNameLoc: DotNet String;
        DmsIdLoc: Text;
        FileManagementLoc: Codeunit "File Management";
        PurchaseLineLoc: Record "Purchase Line";
        DocTypeLoc: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
    begin
        //Arbeitspaketcodes ermitteln und global hinterlegen für FM Function
        SessionManagementLoc.ClearWorkNo();
        RecRefLoc.Open(TableID);
        RecRefLoc.SetPosition(RecPosition);
        // Start KVS004.hhx24
        if TableID = 122 then begin
            // Stop KVS004.hhx24
            FieldRefLoc := RecRefLoc.Field(3);
            DocNoLoc := FieldRefLoc.Value;
            PurchInvLineLoc.SetRange("Document No.", DocNoLoc);
            if PurchInvLineLoc.FindSet(false) then begin
                repeat
                    if (PurchInvLineLoc."Job No." <> '') and (PurchInvLineLoc."Work Package Code" <> '') then begin
                        AdvancePlanningEntryLoc.SetRange("Source No.", PurchInvLineLoc."Job No.");
                        AdvancePlanningEntryLoc.SetRange("Work Package Code", PurchInvLineLoc."Work Package Code");
                        if AdvancePlanningEntryLoc.FindSet() then
                            repeat
                            begin
                                SessionManagementLoc.AddWorkNo(Format(AdvancePlanningEntryLoc."Entry No."));
                            end;
                            until AdvancePlanningEntryLoc.Next = 0;
                    end;
                until PurchInvLineLoc.Next = 0;
            end;
            // Start KVS004.hhx24
        end;
        if TableID = 38 then begin
            FieldRefLoc := RecRefLoc.Field(3);
            DocNoLoc := FieldRefLoc.Value;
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

        end;
        // Stop KVS004.hhx24

        //Kopie erstellen und ablegen
        EcmBridgeSetup.Get;
        FieldMapNoLoc := EcmBridgeSetup.FieldMapAdvPlanInvoice;
        ParametersLoc := ECMBridge.PerformMapping(1, 'Advance Planning Entry', AdvancePlanningEntryPosition, FieldMapNoLoc);
        IndexArchivingLoc := IndexArchivingLoc.IndexArchiving(ECMBridge.GetClientSession());
        IndexArchivingLoc.SetFieldValues(ParametersLoc);
        SeparatorLoc := '|';
        FileNamesLoc := BigData;
        FileNamesArrayLoc := FileNamesLoc.Split(SeparatorLoc.ToCharArray());
        foreach FileNameLoc in FileNamesArrayLoc do begin
            IndexArchivingLoc.AddFile(FileNameLoc);
        end;
        DmsIdLoc := IndexArchivingLoc.SaveAndGetId;
        // start KVS003.hhx24
        foreach FileNameLoc in FileNamesArrayLoc do begin
            FileManagementLoc.DeleteClientDirectory(FileManagementLoc.GetDirectoryName(FileNameLoc));
        end;
        // stop kvs003.hhx24
    end;
}

