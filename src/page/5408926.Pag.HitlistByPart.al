page 5408926 HISHitlistByPart
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for HitlistByPart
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
    // 000       2012-12-17  HAG/sr              Create page for Query
    // 001       2014-05-20  HAG/kh              Implementing Document Filter
    // 002       2015-05-28  HAG/mf              Error handling, if attachment could not be deleted
    // 003       2015-08-27  HAG/kh              Implementing new Hitlist AddIn
    // 004       2016-10-13  HAG/kh              Implement Client Session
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
    // 002 2018-06-29  kha  J987         add Fieldmapping No to GetDynamicFilter call
    // 003 2018-08-29  kha               set ClientSession moved to ArchiveActionFileplan

    Caption = 'DMS-Documents';
    PageType = CardPart;
    ShowFilter = false;
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            usercontrol(EcmBridgeAddin; "EcmBridge4Nav.AddIn.Hitlist")
            {

                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                    //004.HAG/kh start
                    //ECM003.kha start
                    //CurrPage.EcmBridgeAddin.ClientSession  := SessionManager.CreateSession();
                    //ECM003.kha end
                    //004.HAG/kh end
                    if RecordLoaded then
                        QueryAction;
                    CompactViewVisible := not CurrPage.EcmBridgeAddin.ShowFilePanel;
                    CompactViewVisible2 := CurrPage.EcmBridgeAddin.ShowFilePanel;
                    FileListOnLeft := not CurrPage.EcmBridgeAddin.FilePanelDockedLeft;
                    FileListOnRight := CurrPage.EcmBridgeAddin.FilePanelDockedLeft;
                    GroupingViewVisible := not CurrPage.EcmBridgeAddin.ShowGroupPanel;
                    GroupingViewVisible2 := CurrPage.EcmBridgeAddin.ShowGroupPanel;
                end;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Refresh List")
            {
                Caption = 'Refresh List';
                Image = Reuse;

                trigger OnAction()
                begin
                    QueryAction;
                end;
            }
            group("&Document Filter")
            {
                Caption = '&Document Filter';
                Image = "Filter";
                action("Set Document Filter")
                {
                    Caption = 'Set Document Filter';
                    Image = "Filter";

                    trigger OnAction()
                    begin
                        //KVS002.kha start
                        if FieldMapNo = 0 then
                            FieldMapNo := ECMBridge.GetDefaultFieldmapNo(1, TableNames);
                        DocumentFilter := ECMBridge.GetDynamicFilter(DocumentFilter, FieldMapNo);
                        //KVS002.kha stop
                        QueryAction;
                    end;
                }
                action("select document filter")
                {
                    Caption = 'select document filter';
                    Enabled = false;
                    Image = SelectEntries;
                    Visible = false;

                    trigger OnAction()
                    var
                        FilterList: Page "ECMBridge Filter List";
                    begin
                        DocumentFilter := ECMBridge.GetDocumentFilter;
                        QueryAction;
                    end;
                }
                action("Edit Filter")
                {
                    Caption = 'Edit Filter';
                    Enabled = false;
                    Image = EditFilter;
                    Visible = false;

                    trigger OnAction()
                    var
                        FilterListLoc: Page "ECMBridge Filter List";
                    begin
                        FilterListLoc.SetUser;
                        FilterListLoc.RunModal;
                    end;
                }
                action("Feset Document Filter")
                {
                    Caption = 'Feset Document Filter';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        DocumentFilter := '';
                        QueryAction;
                    end;
                }
            }
            action("Edit Document")
            {
                Caption = 'Edit Document';
                Image = EditAttachment;

                trigger OnAction()
                var
                    [RunOnClient]
                    selectedDocsLoc: DotNet Array;
                    EditDocumentLoc: Page "Edit Document";
                    text001: Label 'Please select exactly one document to edit';
                begin
                    selectedDocsLoc := CurrPage.EcmBridgeAddin.SelectedDocuments;
                    if selectedDocsLoc.Length <> 1 then begin
                        Message(text001);
                    end else begin
                        Clear(EditDocumentLoc);
                        EditDocumentLoc.InitECMBridge(selectedDocsLoc.GetValue(0));
                        EditDocumentLoc.RunModal;
                    end;
                end;
            }
            action("Archive Files")
            {
                Caption = 'Archive Files';
                Image = Archive;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Category5;

                trigger OnAction()
                var
                    ArchivingByButtonLoc: Page ArchivingByFileplan;
                    RecRefLoc: RecordRef;
                begin
                    //004.HAG/mf start
                    RecRefLoc.Open(ECMBridge.GetTableID(TableNames));
                    RecRefLoc.SetPosition(RecPosition);

                    Clear(ArchivingByButtonLoc);
                    ArchivingByButtonLoc.InitECMBridge(RecRefLoc.Name, RecRefLoc.GetPosition(false), '', Categories, 0);
                    ArchivingByButtonLoc.RunModal;
                    //004.HAG/mf end
                end;
            }
            group("&Export")
            {
                Caption = '&Export';
                Image = ExportFile;
                action("Create Email")
                {
                    Caption = 'Create Email';
                    Image = Email;

                    trigger OnAction()
                    var
                        EMailLoc: Codeunit "ECMBridge Mail";
                        [RunOnClient]
                        FilesLoc: DotNet Array;
                        i: Integer;
                        AttachFilenamesLoc: array[100] of Text;
                    begin
                        //003.HAG/kh, start
                        //FilesLoc := CurrPage.ECMBridgeAddin.SaveAttachmentsToDisc;
                        FilesLoc := CurrPage.EcmBridgeAddin.SaveAttachmentsToEmail;
                        //003.HAG/kh, end
                        if FilesLoc.Length > 0 then
                            for i := 0 to FilesLoc.Length - 1 do
                                AttachFilenamesLoc[i + 1] := FilesLoc.GetValue(i);
                        EMailLoc.NewMessage('', '', '', '', AttachFilenamesLoc, true);
                        //002.HAG/mf start
                        for i := 0 to FilesLoc.Length - 1 do
                            if Exists(FilesLoc.GetValue(i)) then
                                if Erase(FilesLoc.GetValue(i)) then;
                        //002.HAG/mf end
                    end;
                }
                action("Save Attachments")
                {
                    Caption = 'Save Attachments';
                    Image = Save;

                    trigger OnAction()
                    var
                        EMailLoc: Codeunit "ECMBridge Mail";
                        [RunOnClient]
                        FilesLoc: DotNet Array;
                        i: Integer;
                        AttachFilenamesLoc: array[100] of Text;
                    begin
                        FilesLoc := CurrPage.EcmBridgeAddin.SaveAttachmentsToDisc;
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Show File List")
                {
                    Caption = 'Show File List';
                    Visible = CompactViewVisible;

                    trigger OnAction()
                    begin
                        //003.HAG/kh start
                        CurrPage.EcmBridgeAddin.ShowFilePanel := true;
                        //003.HAG/kh end
                        CompactViewVisible := false;
                        CompactViewVisible2 := true;
                        CurrPage.Update;
                    end;
                }
                action("Hide File List")
                {
                    Caption = 'Hide File List';
                    Visible = CompactViewVisible2;

                    trigger OnAction()
                    begin
                        //003.HAG/kh start
                        CurrPage.EcmBridgeAddin.ShowFilePanel := false;
                        //003.HAG/kh end
                        CompactViewVisible := true;
                        CompactViewVisible2 := false;
                        CurrPage.Update;
                    end;
                }
                action("File List on left Side")
                {
                    Caption = 'File List on left Side';
                    Visible = FileListOnLeft;

                    trigger OnAction()
                    begin
                        CurrPage.EcmBridgeAddin.FilePanelDockedLeft := true;
                        FileListOnLeft := false;
                        FileListOnRight := true;
                        CurrPage.Update;
                    end;
                }
                action("File List on right Side")
                {
                    Caption = 'File List on right Side';
                    Visible = FileListOnRight;

                    trigger OnAction()
                    begin
                        CurrPage.EcmBridgeAddin.FilePanelDockedLeft := false;
                        FileListOnLeft := true;
                        FileListOnRight := false;
                        CurrPage.Update;
                    end;
                }
                action("Grouping Pane")
                {
                    Caption = 'Grouping Pane';
                    Visible = GroupingViewVisible;

                    trigger OnAction()
                    begin
                        CurrPage.EcmBridgeAddin.ShowGroupPanel := true;
                        GroupingViewVisible := false;
                        GroupingViewVisible2 := true;
                        CurrPage.Update;
                    end;
                }
                action("Hide Grouping Pane")
                {
                    Caption = 'Hide Grouping Pane';
                    Visible = GroupingViewVisible2;

                    trigger OnAction()
                    begin
                        CurrPage.EcmBridgeAddin.ShowGroupPanel := false;
                        GroupingViewVisible := true;
                        GroupingViewVisible2 := false;
                        CurrPage.Update;
                    end;
                }
            }
            group("&Settings")
            {
                Caption = '&Settings';
                Image = Setup;
                action("Save current Settings")
                {
                    Caption = 'Save current Settings';

                    trigger OnAction()
                    begin
                        CurrPage.EcmBridgeAddin.SaveSettings;
                        CurrPage.Update;
                    end;
                }
                action("Reset Settings")
                {
                    Caption = 'Reset Settings';

                    trigger OnAction()
                    begin
                        CurrPage.EcmBridgeAddin.ResetSettings;
                        CurrPage.Update;
                    end;
                }
            }
            action("Remove Documents")
            {
                Caption = 'Remove Documents';
                Image = DeleteExpiredComponents;

                trigger OnAction()
                begin
                    if not Confirm(Text0001, true) then
                        exit;
                    CurrPage.EcmBridgeAddin.DeleteSelectedDocuments;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        RecordLoaded := true;
        //003.HAG/kh, start
        //IF EcmBridgeAddinInitialized THEN
        if EcmBridgeAddinInitialized and UpdateHitlist then
            QueryAction;
        //003.HAG/kh, end
    end;

    trigger OnInit()
    begin
        //003.HAG/kh, start
        UpdateHitlist := true;
        //003.HAG/kh, end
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
        CompactViewVisible2 := true;
        GroupingViewVisible2 := true;
        //003.HAG/kh start
        FileListOnRight := true;
        //003.HAG/kh end
    end;

    var
        TableNames: Text[250];
        RecPosition: Text[1024];
        BridgeAddin: Boolean;
        CompactViewVisible: Boolean;
        CompactViewVisible2: Boolean;
        GroupingViewVisible: Boolean;
        GroupingViewVisible2: Boolean;
        ECMBridge: Codeunit ECMBridge;
        FieldMapNo: Integer;
        ContextId: Text;
        DocumentFilter: Text;
        Text0001: Label 'Please confirm all marked documents to be deleted';
        EcmBridgeAddinInitialized: Boolean;
        RecordLoaded: Boolean;
        FileListOnLeft: Boolean;
        FileListOnRight: Boolean;
        UpdateHitlist: Boolean;
        Categories: Text[1024];
        SessionManager: Codeunit "ECMBridge Session Management";
        EcmBridgeActive: Boolean;
        EcmBridgeSetup: Record "ECMBridge Setup";

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer; ContextIdPar: Text)
    begin
        //KVS001, start
        if not EcmBridgeActive then
            exit;
        //KVS001, stop
        TableNames := TableNamePar;
        RecPosition := RecPositionPar;
        FieldMapNo := FieldMapNoPar;
        ContextId := ContextIdPar;
    end;

    [Scope('Internal')]
    procedure QueryAction()
    var
        RecRefLoc: RecordRef;
        ReturnValueLoc: Text;
        [RunOnClient]
        ParamBuilderLoc: DotNet ParameterBuilder;
    begin
        //KVS001, start
        if not EcmBridgeActive then
            exit;
        //KVS001, stop
        if RecPosition <> '' then begin
            RecRefLoc.Open(ECMBridge.GetTableID(TableNames));
            RecRefLoc.SetPosition(RecPosition);
            if RecRefLoc.Get(RecRefLoc.RecordId) then begin
                if FieldMapNo = 0 then
                    ReturnValueLoc := ECMBridge.PerformDefaultMapping(1, RecRefLoc.Name, RecRefLoc.GetPosition(false))
                else
                    ReturnValueLoc := ECMBridge.PerformMapping(1, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNo);
                if DocumentFilter <> '' then begin
                    ParamBuilderLoc := ParamBuilderLoc.ParameterBuilder;
                    ReturnValueLoc := ParamBuilderLoc.Merge(ReturnValueLoc, DocumentFilter, false);
                end;
                if EcmBridgeAddinInitialized then begin
                    //ECM003.kha start
                    CurrPage.EcmBridgeAddin.ClientSession := SessionManager.CreateSession();
                    //ECM003.kha end
                    CurrPage.EcmBridgeAddin.ContextId := ECMBridge.GetContextId(ContextId);
                    CurrPage.EcmBridgeAddin.Search(ReturnValueLoc);
                end;
            end;
        end;
        //003.HAG/kh, Start
        UpdateHitlist := false;
        //003.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure IsActive(): Boolean
    begin
        //KVS001, start
        exit(EcmBridgeActive);
        //KVS001, stop
    end;
}

