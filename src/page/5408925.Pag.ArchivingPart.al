page 5408925 HISArchivingPart
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ArchivingPart
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // KVS/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page for Archiving
    // 001       2016-10-13  HAG/kh              Implement Client Session
    // 002       2017-03-14  KVS/kh              Set Disassemble EMail switch
    // 003       2017-04-11  KVS/kh              Add Scan Features
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2017-08-25  kha  J887         Check Setup-Flag "Archiving Active"

    Caption = 'Store in DMS';
    PageType = CardPart;
    ShowFilter = false;
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            usercontrol(ECMBridgeAddin; "EcmBridge4Nav.AddIn.Indexing")
            {

                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                    //001.HAG/kh start
                    CurrPage.ECMBridgeAddin.ClientSession := SessionManager.CreateSession();
                    //001.HAG/kh end

                    if RecordLoaded then
                        ArchiveAction;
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

                trigger OnAction()
                begin
                    CurrPage.ECMBridgeAddin.Save;
                end;
            }
            action("Update")
            {
                Caption = 'Update';
                Image = Refresh;

                trigger OnAction()
                begin
                    CurrPage.ECMBridgeAddin.ClearFieldValues;
                    ArchiveAction;
                end;
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Preview")
                {
                    Caption = 'Preview';
                    Image = PreviewChecks;
                    Visible = PreviewVisible;

                    trigger OnAction()
                    begin
                        CurrPage.ECMBridgeAddin.ShowPreview := true;
                        PreviewVisible := false;
                        PreviewVisible2 := true;
                        CurrPage.Update;
                    end;
                }
                action("Hide Preview")
                {
                    Caption = 'Hide Preview';
                    Image = Cancel;
                    Visible = PreviewVisible2;

                    trigger OnAction()
                    begin
                        CurrPage.ECMBridgeAddin.ShowPreview := false;
                        PreviewVisible := true;
                        PreviewVisible2 := false;
                        CurrPage.Update;
                    end;
                }
                action("Remove All Documents")
                {
                    Caption = 'Remove All Documents';
                    Image = GetSourceDoc;

                    trigger OnAction()
                    begin
                        ClearFiles;
                    end;
                }
                action("Add Document")
                {
                    Caption = 'Add Document';
                    Image = ExportFile;

                    trigger OnAction()
                    begin
                        CurrPage.ECMBridgeAddin.AddFile;
                    end;
                }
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
                        //002,KVS/KH start
                        EcmBridgeSetup.Get;
                        CurrPage.ECMBridgeAddin.ScanFile(false, EcmBridgeSetup.ScanType, EcmBridgeSetup.ScanResolution, EcmBridgeSetup.ScanEnterFilename)
                        //002,KVS/KH end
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
                        //002,KVS/KH start
                        EcmBridgeSetup.Get;
                        CurrPage.ECMBridgeAddin.ScanFile(true, EcmBridgeSetup.ScanType, EcmBridgeSetup.ScanResolution, EcmBridgeSetup.ScanEnterFilename)
                        //002,KVS/KH end
                    end;
                }
                action("Select scan device")
                {
                    Caption = 'Select scan device';
                    Image = List;

                    trigger OnAction()
                    begin
                        //002,KVS/KH start
                        CurrPage.ECMBridgeAddin.SelectScanDevice;
                        //002,KVS/KH end
                    end;
                }
                action("Scan setup")
                {
                    Caption = 'Scan setup';
                    Image = Setup;

                    trigger OnAction()
                    begin
                        //002,KVS/KH start
                        EcmBridgeSetup.Get;
                        CurrPage.ECMBridgeAddin.SetScanOptions(EcmBridgeSetup.ScanType, EcmBridgeSetup.ScanResolution, EcmBridgeSetup.ScanEnterFilename);
                        //002,KVS/KH end
                    end;
                }
                action("Edit scan profile")
                {
                    Caption = 'Edit scan profile';
                    Image = Setup;

                    trigger OnAction()
                    begin
                        //002,KVS/KH start
                        CurrPage.ECMBridgeAddin.SetScanProfile;
                        //002,KVS/KH end
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        RecordLoaded := true;
        if EcmBridgeAddinInitialized then
            ArchiveAction;
    end;

    trigger OnAfterGetRecord()
    var
        RecRefLoc: RecordRef;
    begin
    end;

    trigger OnInit()
    begin
        //003.KV/kh start
        EcmBridgeSetup.Get;
        IsScanActive := EcmBridgeSetup.ScanActive;
        //KVS001, start
        EcmBridgeActive := EcmBridgeSetup."Archiving Active";
        //KVS001, stop

        //003.KV/kh end
    end;

    trigger OnOpenPage()
    begin
        //003.KV/kh start
        //EcmBridgeSetup.GET;
        //003.KV/kh end
        //KVS001, start
        if not EcmBridgeActive then
            exit;
        //KVS001, stop
        ECMBridge.SendCompany;
        PreviewVisible2 := true;
    end;

    var
        TableID: Integer;
        RecPosition: Text[1024];
        BridgeAddin: Boolean;
        IsStart: Boolean;
        ECMBridge: Codeunit ECMBridge;
        ReturnValue: Text;
        Text50001: Label 'There are still some documents to archive which will be lost! Continue anyway? ';
        PreviewVisible: Boolean;
        PreviewVisible2: Boolean;
        Text50002: Label 'Archiving';
        FieldMapNo: Integer;
        EcmBridgeAddinInitialized: Boolean;
        RecordLoaded: Boolean;
        SessionManager: Codeunit "ECMBridge Session Management";
        EcmBridgeSetup: Record "ECMBridge Setup";
        IsScanActive: Boolean;
        EcmBridgeActive: Boolean;

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer)
    begin
        //KVS001, start
        if not EcmBridgeActive then
            exit;
        //KVS001, stop
        TableID := ECMBridge.GetTableID(TableNamePar);
        RecPosition := RecPositionPar;
        FieldMapNo := FieldMapNoPar;
    end;

    [Scope('Internal')]
    procedure ArchiveAction()
    var
        RecRefLoc: RecordRef;
    begin
        //KVS001, start
        if not EcmBridgeActive then
            exit;
        //KVS001, stop
        RecRefLoc.Open(TableID);
        RecRefLoc.SetPosition(RecPosition);
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            if FieldMapNo = 0 then
                ReturnValue := ECMBridge.PerformDefaultMapping(0, RecRefLoc.Name, RecRefLoc.GetPosition(false))
            else
                ReturnValue := ECMBridge.PerformMapping(0, RecRefLoc.Name, RecRefLoc.GetPosition(false), 0);
            if EcmBridgeAddinInitialized then begin
                //002.KV/kh start
                CurrPage.ECMBridgeAddin.DisassembleEMail := EcmBridgeSetup.DisassembleEMail;
                //002.KV/kh end
                CurrPage.ECMBridgeAddin.SetFieldValues(ReturnValue);
            end;
        end;
    end;

    [Scope('Internal')]
    procedure HasFiles(): Boolean
    begin
        if EcmBridgeAddinInitialized then
            exit(CurrPage.ECMBridgeAddin.HasFiles)
        else
            exit(false);
    end;

    [Scope('Internal')]
    procedure ClearFiles()
    begin
        if EcmBridgeAddinInitialized then
            CurrPage.ECMBridgeAddin.ClearFiles;
    end;

    [Scope('Internal')]
    procedure ChangeRecord(): Boolean
    begin
        if HasFiles then
            if Confirm(Text50001, false) then
                ClearFiles
            else
                exit(false);
        exit(true);
    end;

    [Scope('Internal')]
    procedure IsActive(): Boolean
    begin
        //KVS001, start
        exit(EcmBridgeActive);
        //KVS001, stop
    end;
}

