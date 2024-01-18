page 5408933 HISArchivingByButton
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ArchivingByButton
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // HAG/mf    Michael Feise
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page for ArchivingByButton
    // 001       2015-05-29  HAG/mf              Change AddIn to ArchivingWF
    // 002       2015-06-10  HAG/kh              ArchiveAction: use special FieldNo
    // 003       2015-10-01  HAG/mf              Rename ActionButton "Felder leeren"
    // 004       2016-02-08  HAG/kh              Show Archive Action in Footer
    // 005       2016-10-13  HAG/kh              Implement Client Session
    // 006       2017-03-14  KVS/kh              Set Disassemble EMail switch
    // 007       2017-04-11  KVS/kh              Add Scan Features

    Caption = 'Store in DMS';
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
                    //005.HAG/kh start
                    CurrPage.NavBridgeAddin.ClientSession := SessionManager.CreateSession();
                    //005.HAG/kh end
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
                InFooterBar = true;

                trigger OnAction()
                begin
                    if CurrPage.NavBridgeAddin.Save then
                        //001.HAG/mf start
                        CurrPage.Close;
                    //001.HAG/mf end
                end;
            }
            action("Clear Fields")
            {
                Caption = 'Clear Fields';
                Image = RemoveContacts;
                Visible = false;

                trigger OnAction()
                begin
                    CurrPage.NavBridgeAddin.ClearFieldValues;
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
                        //CurrPage.NavBridgeAddin.ShowPreview := NOT CurrPage.NavBridgeAddin.ShowPreview;
                        CurrPage.NavBridgeAddin.ShowPreview := true;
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
                        CurrPage.NavBridgeAddin.ShowPreview := false;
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
                    Visible = false;

                    trigger OnAction()
                    begin
                        //001.HAG/mf start
                        // CurrPage.NavBridgeAddin.AddFile;
                        //001.HAG/mf end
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
                        //007,KVS/KH start
                        EcmBridgeSetup.Get;
                        CurrPage.NavBridgeAddin.ScanFile(false, EcmBridgeSetup.ScanType, EcmBridgeSetup.ScanResolution, EcmBridgeSetup.ScanEnterFilename)
                        //007,KVS/KH end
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
                        //007,KVS/KH start
                        EcmBridgeSetup.Get;
                        CurrPage.NavBridgeAddin.ScanFile(true, EcmBridgeSetup.ScanType, EcmBridgeSetup.ScanResolution, EcmBridgeSetup.ScanEnterFilename)
                        //007,KVS/KH end
                    end;
                }
                action("Select scan device")
                {
                    Caption = 'Select scan device';
                    Image = List;

                    trigger OnAction()
                    begin
                        //007,KVS/KH start
                        CurrPage.NavBridgeAddin.SelectScanDevice;
                        //007,KVS/KH end
                    end;
                }
                action("Scan setup")
                {
                    Caption = 'Scan setup';
                    Image = Setup;

                    trigger OnAction()
                    begin
                        //007,KVS/KH start
                        EcmBridgeSetup.Get;
                        CurrPage.NavBridgeAddin.SetScanOptions(EcmBridgeSetup.ScanType, EcmBridgeSetup.ScanResolution, EcmBridgeSetup.ScanEnterFilename);
                        //007,KVS/KH end
                    end;
                }
                action("Edit scan profile")
                {
                    Caption = 'Edit scan profile';
                    Image = Setup;

                    trigger OnAction()
                    begin
                        //007,KVS/KH start
                        CurrPage.NavBridgeAddin.SetScanProfile;
                        //007,KVS/KH end
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //001.HAG/mf start
        //ArchiveAction();
        if isFirst then begin
            CurrPage.NavBridgeAddin.ShowPreview := true;
            isFirst := false;
        end;
        //001.HAG/mf end
    end;

    trigger OnClosePage()
    begin
        //001.HAG/mf start
        if EcmBridgeAddinInitialized then
            CurrPage.NavBridgeAddin.CleanUp;
        //001.HAG/mf end
    end;

    trigger OnInit()
    begin
        //001.HAG/mf start
        isFirst := true;
        //001.HAG/mf end
        //007.KV/kh start
        EcmBridgeSetup.Get;
        IsScanActive := EcmBridgeSetup.ScanActive;
        //007.KV/kh end
    end;

    trigger OnOpenPage()
    begin
        //007.KV/kh start
        //EcmBridgeSetup.GET;
        //007.KV/kh start
        ECMBridge.SendCompany;
        //001.HAG/mf start
        //PreviewVisible2 := TRUE;
        //001.HAG/mf end
    end;

    var
        TableID: Integer;
        RecPosition: Text[1024];
        BridgeAddin: Boolean;
        isFirst: Boolean;
        ECMBridge: Codeunit ECMBridge;
        ReturnValue: Text;
        Text50001: Label 'There are some documents to archive that will be lost when continue! Would you change anyway?';
        PreviewVisible: Boolean;
        PreviewVisible2: Boolean;
        Text50002: Label 'Archiving';
        FieldMapNo: Integer;
        EcmBridgeAddinInitialized: Boolean;
        SessionManager: Codeunit "ECMBridge Session Management";
        EcmBridgeSetup: Record "ECMBridge Setup";
        IsScanActive: Boolean;

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer)
    begin
        TableID := ECMBridge.GetTableID(TableNamePar);
        RecPosition := RecPositionPar;
        FieldMapNo := FieldMapNoPar;
    end;

    [Scope('Internal')]
    procedure ArchiveAction()
    var
        RecRefLoc: RecordRef;
    begin
        RecRefLoc.Open(TableID);
        RecRefLoc.SetPosition(RecPosition);
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            //002.HAG/kh start
            if FieldMapNo = 0 then
                ReturnValue := ECMBridge.PerformDefaultMapping(0, RecRefLoc.Name, RecRefLoc.GetPosition(false))
            else
                ReturnValue := ECMBridge.PerformMapping(0, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNo);
            //ReturnValue := ECMBridge.PerformMapping(0,RecRefLoc.NAME,RecRefLoc.GETPOSITION(FALSE),0);
            //002.HAG/kh end
            if EcmBridgeAddinInitialized then begin
                //006.KV/kh start
                CurrPage.NavBridgeAddin.DisassembleEMail := EcmBridgeSetup.DisassembleEMail;
                //006.KV/kh end
                CurrPage.NavBridgeAddin.SetFieldValues(ReturnValue);
            end;
        end;
    end;

    [Scope('Internal')]
    procedure HasFiles(): Boolean
    begin
        //001.HAG/mf start
        // EXIT(CurrPage.NavBridgeAddin.HasFiles);
        //001.HAG/mf end
    end;

    [Scope('Internal')]
    procedure ClearFiles()
    begin
        CurrPage.NavBridgeAddin.ClearFiles;
    end;

    [Scope('Internal')]
    procedure ChangeRecord(): Boolean
    begin
        //001.HAG/mf start
        /*
        IF HasFiles THEN
          IF CONFIRM(Text50001,FALSE) THEN
            ClearFiles
          ELSE
            EXIT(FALSE);
        EXIT(TRUE);
        */
        //001.HAG/mf end

    end;
}

