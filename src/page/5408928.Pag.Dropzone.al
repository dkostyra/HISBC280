page 5408928 HISDropzone
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for Dropzone
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page for Dropzone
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

    Caption = 'Dropzone';
    PageType = CardPart;
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            usercontrol(DropAddin; "EcmBridge4Nav.AddIn.DropZone")
            {

                trigger FilesReceived(sender: Variant; fileNames: Text)
                begin
                end;

                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                end;
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        //KVS001, start
        EcmBridgeSetup.Get;
        EcmBridgeActive := EcmBridgeSetup."Archiving Active";
        //KVS001, stop
    end;

    trigger OnOpenPage()
    begin
        //KVS001, start
        if not EcmBridgeActive then
            exit;
        //KVS001, stop
        ECMBridge.SendCompany;
    end;

    var
        isDropAddin: Integer;
        TableNames: Text[250];
        RecPosition: Text[1024];
        ECMBridge: Codeunit ECMBridge;
        FieldMapNo: Integer;
        EcmBridgeAddinInitialized: Boolean;
        EcmBridgeSetup: Record "ECMBridge Setup";
        EcmBridgeActive: Boolean;

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer)
    begin
        //KVS001, start
        if not EcmBridgeActive then
            exit;
        //KVS001, stop
        TableNames := TableNamePar;
        RecPosition := RecPositionPar;
        FieldMapNo := FieldMapNoPar;
    end;
}

