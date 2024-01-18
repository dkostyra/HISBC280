page 5408934 HISDocumentViewer
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for FilePlan
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2014-01-13  HAG/kh              Create page for Documentviewer
    // 001       2016-02-08  HAG/kh              Bug in Show()
    // 002       2016-10-13  HAG/kh              Implement Client Session

    Caption = 'Documentviewer';
    Editable = false;
    PageType = CardPart;
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            usercontrol(DocAddIn; "EcmBridge4Nav.AddIn.ViewerClient")
            {

                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                    //002.HAG/kh start
                    CurrPage.DocAddIn.ClientSession := SessionManager.CreateSession();
                    //002.HAG/kh end

                    if RecPosition <> '' then
                        Show;
                end;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        ECMBridge.SendCompany;
    end;

    var
        TableNames: Text[250];
        RecPosition: Text[1024];
        ReturnValue: Text;
        ECMBridge: Codeunit ECMBridge;
        Text50001: Label 'No Default - Mapping for this table available! Please define a Default - Mapping.';
        FieldMapNoQuery: Integer;
        EcmBridgeAddinInitialized: Boolean;
        SessionManager: Codeunit "ECMBridge Session Management";

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer)
    begin
        TableNames := TableNamePar;
        RecPosition := RecPositionPar;
        FieldMapNoQuery := FieldMapNoPar;
    end;

    [Scope('Internal')]
    procedure Show()
    var
        RecRefLoc: RecordRef;
    begin
        RecRefLoc.Open(ECMBridge.GetTableID(TableNames));
        RecRefLoc.SetPosition(RecPosition);
        //001,HAG/kh,Start
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            if FieldMapNoQuery = 0 then
                ReturnValue := ECMBridge.PerformDefaultMapping(2, RecRefLoc.Name, RecRefLoc.GetPosition(false))
            else
                ReturnValue := ECMBridge.PerformMapping(2, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNoQuery);

            if EcmBridgeAddinInitialized then
                CurrPage.DocAddIn.Show(ECMBridge.GetFileUrl(ReturnValue));
        end;
        //001,HAG/kh,End
    end;

    [Scope('Internal')]
    procedure CheckDefaultMapping(): Boolean
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
        CategoryLoc: Text[1024];
    begin
        TableIDLoc := ECMBridge.GetTableID(TableNames);
        FldMapHeadLoc.SetRange("Default Mapping", true);
        FldMapHeadLoc.SetRange(Hide, false);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
        if not FldMapHeadLoc.FindFirst then
            Error(Text50001, TableIDLoc, FldMapHeadLoc."Action Type"::Archive)
        else
            exit(true);
    end;
}

