page 5408927 HISArchivingManually
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ArchivingManually
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page for ArchivingManually
    // 001       2015-08-07  HAG/kh              AddIn changed to ArchivingWF
    // 002       2015-10-01  HAG/mf              Reorganized PageActions
    // 003       2016-10-13  HAG/kh              Implement Client Session
    // 004       2017-03-14  KV/kh               Set Disassemble EMail switch

    Caption = 'Archiving Manually';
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
                    //003.HAG/kh start
                    CurrPage.NavBridgeAddin.ClientSession := SessionManager.CreateSession();
                    //003.HAG/kh end
                    CurrPage.NavBridgeAddin.ShowPreview := false;
                    ArchiveActionManually;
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
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if CurrPage.NavBridgeAddin.Save then begin
                        CheckArchive := 'TRUE';
                        isArchiving := true;
                        CurrPage.Close;
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if isDropzone then
            CurrPage.NavBridgeAddin.ShowPreview := true;
    end;

    trigger OnClosePage()
    begin
        if not isArchiving then
            CheckArchive := 'CLOSE';
    end;

    trigger OnInit()
    begin
        isArchiving := false;
    end;

    trigger OnOpenPage()
    begin
        EcmBridgeSetup.Get;
        ECMBridge.SendCompany;
    end;

    var
        TableID: Integer;
        RecPosition: Text[1024];
        BridgeAddin: Boolean;
        BigData: Text;
        CheckArchive: Code[10];
        isDropzone: Boolean;
        ReturnValue: Text;
        ECMBridge: Codeunit ECMBridge;
        Text50001: Label 'Archiving Dropzone';
        Text50002: Label 'Manually Archiving';
        isArchiving: Boolean;
        FldMapNo: Integer;
        EcmBridgeAddinInitialized: Boolean;
        SessionManager: Codeunit "ECMBridge Session Management";
        EcmBridgeSetup: Record "ECMBridge Setup";

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; DataPar: Text; IsDropzonePar: Boolean; FldMapNoPar: Integer)
    begin
        TableID := ECMBridge.GetTableID(TableNamePar);
        RecPosition := RecPositionPar;
        BigData := DataPar;
        isDropzone := IsDropzonePar;
        FldMapNo := FldMapNoPar;
    end;

    [Scope('Internal')]
    procedure ArchiveActionManually()
    var
        RecRefLoc: RecordRef;
    begin
        RecRefLoc.Open(TableID);
        RecRefLoc.SetPosition(RecPosition);
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            if isDropzone then
                ReturnValue := ECMBridge.PerformDefaultMapping(0, RecRefLoc.Name, RecRefLoc.GetPosition(false))
            else
                ReturnValue := ECMBridge.PerformMapping(0, RecRefLoc.Name, RecRefLoc.GetPosition(false), FldMapNo);
            //004.KV/kh start
            CurrPage.NavBridgeAddin.DisassembleEMail := EcmBridgeSetup.DisassembleEMail;
            //004.KV/kh end
            CurrPage.NavBridgeAddin.SetFieldValues(ReturnValue);
            CurrPage.NavBridgeAddin.AddFiles(BigData);
        end;
    end;

    [Scope('Internal')]
    procedure CheckArchiving(): Code[10]
    begin
        exit(CheckArchive);
    end;
}

