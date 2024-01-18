page 5408944 "HISEdit Document"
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
    // 000       2015-08-27  HAG/kh              Create page
    // 001       2016-10-13  HAG/kh              Implement Client Session

    Caption = 'Edit Document';
    PageType = NavigatePage;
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
                    //001.HAG/kh start
                    CurrPage.NavBridgeAddin.ClientSession := SessionManager.CreateSession();
                    //001.HAG/kh end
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
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if CurrPage.NavBridgeAddin.Save then
                        CurrPage.Close;
                end;
            }
        }
    }

    trigger OnClosePage()
    begin
        if EcmBridgeAddinInitialized then
            CurrPage.NavBridgeAddin.CleanUp;
    end;

    trigger OnOpenPage()
    begin
        ECMBridge.SendCompany;
    end;

    var
        BridgeAddIn: Boolean;
        DocumentId: Text;
        ReturnValue: Text;
        ECMBridge: Codeunit ECMBridge;
        EcmBridgeAddinInitialized: Boolean;
        SessionManager: Codeunit "ECMBridge Session Management";

    [Scope('Internal')]
    procedure InitECMBridge(DocumentIdPar: Text)
    begin
        DocumentId := DocumentIdPar;
    end;

    [Scope('Internal')]
    procedure ArchiveAction()
    begin
        if EcmBridgeAddinInitialized then begin
            CurrPage.NavBridgeAddin.LoadDocument(DocumentId);
            CurrPage.NavBridgeAddin.ShowPreview := true;
        end;
    end;
}

